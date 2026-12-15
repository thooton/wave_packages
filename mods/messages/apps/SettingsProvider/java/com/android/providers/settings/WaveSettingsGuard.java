package com.android.providers.settings;

import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Binder;

import java.lang.reflect.Method;

/**
 * FEAT(rcs-gmsp): Drop temporary sandboxed-GMS settings writes without granting a permission.
 *
 * GMS modules write Settings.Secure/Global during check-in and initialization. Sandboxed GMS
 * deliberately lacks WRITE_SECURE_SETTINGS, so SettingsProvider would throw and kill the GMS
 * process. While persist.gmscompat.rcs_setup_active is set by WaveRcsProvisioner and
 * the caller is a package in ro.gmscompat.sys.packages, mutating calls return success without
 * changing any setting. Reads still pass through normally.
 */
public final class WaveSettingsGuard {
    private static final String PROP_GATE = "persist.gmscompat.rcs_setup_active";
    private static final String PROP_PACKAGES = "ro.gmscompat.sys.packages";

    private static volatile Method sGetBoolean;
    private static volatile Method sGet;

    private WaveSettingsGuard() {}

    public static boolean shouldDropWrite(Context context, String method) {
        if (!isGateActive() || !isSandboxedGmsCaller(context)) {
            return false;
        }
        return method == null || !method.startsWith("GET_");
    }

    public static boolean shouldDropWrite(Context context) {
        return isGateActive() && isSandboxedGmsCaller(context);
    }

    private static boolean isGateActive() {
        try {
            Method getBoolean = sGetBoolean;
            if (getBoolean == null) {
                Class<?> systemProperties = Class.forName("android.os.SystemProperties");
                getBoolean = systemProperties.getMethod("getBoolean", String.class, boolean.class);
                sGet = systemProperties.getMethod("get", String.class, String.class);
                sGetBoolean = getBoolean;
            }
            return ((Boolean) getBoolean.invoke(null, PROP_GATE, false)).booleanValue();
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static String packagesProperty() {
        try {
            Method get = sGet;
            if (get == null) {
                Class<?> systemProperties = Class.forName("android.os.SystemProperties");
                sGetBoolean = systemProperties.getMethod("getBoolean", String.class, boolean.class);
                get = systemProperties.getMethod("get", String.class, String.class);
                sGet = get;
            }
            Object value = get.invoke(null, PROP_PACKAGES, "");
            return value instanceof String ? (String) value : "";
        } catch (Throwable ignored) {
            return "";
        }
    }

    private static boolean isSandboxedGmsCaller(Context context) {
        try {
            int uid = Binder.getCallingUid();
            if (uid % 100000 < 10000) {
                return false;
            }
            String list = packagesProperty();
            if (list == null || list.isEmpty()) {
                return false;
            }
            PackageManager pm = context.getPackageManager();
            String[] packages = pm.getPackagesForUid(uid);
            if (packages == null) {
                return false;
            }
            String wrapped = "," + list + ",";
            for (String pkg : packages) {
                if (pkg == null || pkg.isEmpty()) {
                    continue;
                }
                if (list.equals(pkg) || wrapped.contains("," + pkg + ",")) {
                    return true;
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }
}
