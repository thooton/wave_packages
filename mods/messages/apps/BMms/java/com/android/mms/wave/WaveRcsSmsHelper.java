package com.android.mms.wave;

import android.content.ComponentName;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.IBinder;

import java.lang.reflect.Method;

/**
 * FEAT(rcs): Tiny root-invoked helper (via `CLASSPATH=<BMms.apk> app_process /system/bin ...`)
 * that updates PackageManager preferred SMS/MMS SENDTO activities cleanly without launching UI.
 * Used only during the brief one-time RCS bootstrap and immediately reverted back to com.android.mms.
 */
public final class WaveRcsSmsHelper {
    public static void main(String[] args) {
        if (args == null || args.length < 2) {
            System.exit(2);
            return;
        }
        try {
            String targetPkg = args[0];
            String targetAct = args[1];
            Class<?> sm = Class.forName("android.os.ServiceManager");
            IBinder b = (IBinder) sm.getMethod("getService", String.class).invoke(null, "package");
            Class<?> stub = Class.forName("android.content.pm.IPackageManager$Stub");
            Object pm = stub.getMethod("asInterface", IBinder.class).invoke(null, b);

            Method clearM = pm.getClass().getMethod("clearPackagePreferredActivities", String.class);
            try { clearM.invoke(pm, "com.android.mms"); } catch (Throwable ignored) {}
            try { clearM.invoke(pm, "com.google.android.apps.messaging"); } catch (Throwable ignored) {}

            String[] schemes = {"sms", "smsto", "mms", "mmsto"};
            Method replaceM = pm.getClass().getMethod(
                    "replacePreferredActivity",
                    IntentFilter.class, int.class, ComponentName[].class, ComponentName.class, int.class
            );
            ComponentName target = new ComponentName(targetPkg, targetAct);
            ComponentName[] set;
            if ("com.android.mms".equals(targetPkg)) {
                set = new ComponentName[]{target};
            } else {
                set = new ComponentName[]{
                        new ComponentName("com.android.mms", "com.android.mms.ui.ComposeMessageActivity"),
                        target
                };
            }
            for (String sc : schemes) {
                IntentFilter f = new IntentFilter(Intent.ACTION_SENDTO);
                f.addCategory(Intent.CATEGORY_DEFAULT);
                f.addDataScheme(sc);
                replaceM.invoke(pm, f, IntentFilter.MATCH_CATEGORY_SCHEME, set, target, 0);
            }
            System.out.println("PREFERRED_SET_OK=" + targetPkg);
            System.exit(0);
        } catch (Throwable t) {
            t.printStackTrace(System.out);
            System.exit(1);
        }
    }
}
