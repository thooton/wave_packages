package com.android.phone;

import android.app.Application;
import android.content.Context;
import android.content.pm.PackageManager;
import android.os.Binder;

import java.lang.reflect.Method;

/**
 * FEAT(rcs-gmsp): Present a GSMA-valid 15-digit IMEI to sandboxed Google setup packages.
 *
 * Sonim XP3800 units report a 14-digit IMEI. Google Check-In rejects it with
 * "invalid hardware identifier ... is not a valid IMEI (expect 15 decimal digits)",
 * which prevents GMS from reporting the SIM carrier to Google and leaves Google
 * Messages at DISABLED_VIA_GSERVICES. Append the standard Luhn check digit only for
 * UIDs whose package name is listed in ro.gmscompat.sys.packages (temporary sandboxed
 * GMS/GSF/Messages during RCS setup). All other callers and all 15-digit IMEIs are
 * returned unchanged.
 */
public final class WaveTelephonyGuard {
    private static final String PROP_PACKAGES = "ro.gmscompat.sys.packages";

    private static volatile Method sCurrentApplication;
    private static volatile Method sGetProperty;

    private WaveTelephonyGuard() {}

    public static String padImeiIfNeeded(String imei) {
        if (imei == null) {
            return null;
        }
        String s = imei.trim();
        if (s.length() != 14) {
            return imei;
        }
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') {
                return imei;
            }
        }
        if (!isSandboxedCaller()) {
            return imei;
        }
        int sum = 0;
        for (int i = 0; i < 14; i++) {
            int d = s.charAt(13 - i) - '0';
            if ((i & 1) == 0) {
                d *= 2;
                if (d > 9) {
                    d -= 9;
                }
            }
            sum += d;
        }
        int check = (10 - (sum % 10)) % 10;
        return s + (char) ('0' + check);
    }

    private static boolean isSandboxedCaller() {
        try {
            int uid = Binder.getCallingUid();
            if (uid % 100000 < 10000) {
                return false;
            }
            String list = packagesProperty();
            if (list == null || list.isEmpty()) {
                return false;
            }
            Application app = currentApplication();
            if (app == null) {
                return false;
            }
            PackageManager pm = app.getPackageManager();
            String[] packages = pm.getPackagesForUid(uid);
            if (packages != null) {
                for (int i = 0; i < packages.length; i++) {
                    if (isListed(list, packages[i])) {
                        return true;
                    }
                }
            }
        } catch (Throwable ignored) {
        }
        return false;
    }

    private static boolean isListed(String list, String pkg) {
        return list.equals(pkg) || ("," + list + ",").contains("," + pkg + ",");
    }

    private static String packagesProperty() throws Exception {
        Method get = sGetProperty;
        if (get == null) {
            Class<?> systemProperties = Class.forName("android.os.SystemProperties");
            get = systemProperties.getMethod("get", String.class, String.class);
            sGetProperty = get;
        }
        Object value = get.invoke(null, PROP_PACKAGES, "");
        return value instanceof String ? (String) value : "";
    }

    private static Application currentApplication() throws Exception {
        Method current = sCurrentApplication;
        if (current == null) {
            Class<?> activityThread = Class.forName("android.app.ActivityThread");
            current = activityThread.getMethod("currentApplication");
            sCurrentApplication = current;
        }
        Object value = current.invoke(null);
        return value instanceof Application ? (Application) value : null;
    }
}
