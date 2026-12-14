package com.android.server.pm;

import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageParser;
import android.content.pm.UserInfo;
import android.os.Binder;
import android.os.SystemProperties;
import android.os.UserHandle;

import java.util.Collections;
import java.util.List;

/**
 * FEAT(rcs-gmsp): Privacy-preserving sandboxed GMS compatibility shim for Android 8.1 (XP3800).
 *
 * Security & privacy invariants:
 * - Grants ZERO permanent signature, privileged, or development permissions to GMS/GSF/Bugle.
 * - Scopes all shims strictly to app UIDs (appId >= 10000) whose package name is listed in
 *   the read-only system property {@code ro.gmscompat.sys.packages}
 *   ("com.google.android.gms,com.google.android.gsf,com.android.vending,com.google.android.apps.messaging").
 * - Grants {@code android.permission.READ_PRIVILEGED_PHONE_STATE} dynamically ONLY while BOTH:
 *     (a) {@code persist.gmscompat.allow_icc_auth} is explicitly set to {@code true}/{@code 1}
 *         (toggled by WaveRcsProvisioner strictly during one-time RCS bootstrap and always reset
 *         to {@code 0} in finally and on boot), AND
 *     (b) the caller is one of the packages in {@code ro.gmscompat.sys.packages}.
 * - All other hooks return safe single-user / no-op compatibility values so unprivileged GMS
 *   can complete Check-In, Phenotype, DroidGuard, and Constellation without crashing.
 */
public final class GmsCompatShim {
    private static final int FLAG_MATCH_ANY_USER = 0x00400000;
    private static final int FLAG_SYSTEM_MASK = 0x00000081; // FLAG_SYSTEM | FLAG_UPDATED_SYSTEM_APP
    private static final String GMS_PACKAGE = "com.google.android.gms";
    private static final String PROP_SANDBOXED_PKGS = "ro.gmscompat.sys.packages";

    private static volatile PackageManagerService sPms;

    private GmsCompatShim() {}

    public static void setPms(PackageManagerService pms) {
        sPms = pms;
    }

    public static boolean isSandboxedGmsPackage(String pkg) {
        if (pkg == null || pkg.isEmpty()) {
            return false;
        }
        String list = SystemProperties.get(PROP_SANDBOXED_PKGS, "");
        if (list == null || list.isEmpty()) {
            return false;
        }
        if (list.equals(pkg)) {
            return true;
        }
        return ("," + list + ",").contains("," + pkg + ",");
    }

    public static boolean isSandboxedGmsUid(int uid) {
        if (UserHandle.getAppId(uid) < 10000) {
            return false;
        }
        PackageManagerService pms = sPms;
        if (pms == null) {
            return false;
        }
        long token = Binder.clearCallingIdentity();
        String[] pkgs;
        try {
            pkgs = pms.getPackagesForUid(uid);
        } finally {
            Binder.restoreCallingIdentity(token);
        }
        if (pkgs != null) {
            for (int i = 0; i < pkgs.length; i++) {
                if (isSandboxedGmsPackage(pkgs[i])) {
                    return true;
                }
            }
        }
        return false;
    }

    public static boolean isSandboxedGmsCaller() {
        return isSandboxedGmsUid(Binder.getCallingUid());
    }

    /**
     * Narrow dynamic TS.43 SIM-auth gate checked by PackageManagerService.checkUidPermission.
     * Only allows READ_PRIVILEGED_PHONE_STATE for sandboxed GMS/Bugle packages while
     * persist.gmscompat.allow_icc_auth is explicitly true.
     */
    public static boolean isIccAuthPermAllowed(String perm, int uid) {
        if (!"android.permission.READ_PRIVILEGED_PHONE_STATE".equals(perm)) {
            return false;
        }
        if (!SystemProperties.getBoolean("persist.gmscompat.allow_icc_auth", false)) {
            return false;
        }
        return isSandboxedGmsUid(uid);
    }

    /**
     * Narrow dynamic TS.43 SIM-auth gate checked by PackageManagerService.checkPermission.
     */
    public static boolean isIccAuthPermAllowedForPkg(String perm, String pkg) {
        if (!"android.permission.READ_PRIVILEGED_PHONE_STATE".equals(perm)) {
            return false;
        }
        if (!SystemProperties.getBoolean("persist.gmscompat.allow_icc_auth", false)) {
            return false;
        }
        return isSandboxedGmsPackage(pkg);
    }

    public static int filterPackageFlags(int flags, int callingUid) {
        if ((flags & FLAG_MATCH_ANY_USER) != 0 && isSandboxedGmsUid(callingUid)) {
            flags &= ~FLAG_MATCH_ANY_USER;
        }
        return flags;
    }

    public static void maybeAdjustApplicationInfo(ApplicationInfo info, int callingUid) {
        if (info == null) {
            return;
        }
        if (UserHandle.getAppId(callingUid) < 10000) {
            return;
        }
        if (GMS_PACKAGE.equals(info.packageName) && isSandboxedGmsPackage(info.packageName)) {
            info.flags |= FLAG_SYSTEM_MASK;
        }
    }

    public static void maybeAdjustPackageInfo(PackageInfo info, int callingUid) {
        if (info == null) {
            return;
        }
        maybeAdjustApplicationInfo(info.applicationInfo, callingUid);
    }

    public static UserInfo makeSyntheticUserInfo(int userId) {
        // UserInfo.FLAG_PRIMARY (0x1) | FLAG_ADMIN (0x2) | FLAG_INITIALIZED (0x10) = 0x13
        UserInfo ui = new UserInfo(userId, "Owner", null, 0x13);
        ui.serialNumber = 0;
        return ui;
    }

    public static List<UserInfo> makeSyntheticUserList(int userId) {
        return Collections.singletonList(makeSyntheticUserInfo(userId));
    }

    public static int[] makeSyntheticProfileIds(int userId) {
        return new int[]{userId};
    }

    public static void stripSingleUserFlags(PackageParser.Package pkg) {
        if (pkg == null) {
            return;
        }
        if (!isSandboxedGmsPackage(pkg.packageName)) {
            return;
        }
        final int mask = ~0x40000000; // ~ComponentInfo.FLAG_SINGLE_USER
        if (pkg.activities != null) {
            for (int i = 0; i < pkg.activities.size(); i++) {
                PackageParser.Activity a = pkg.activities.get(i);
                if (a.info != null) {
                    a.info.flags &= mask;
                }
            }
        }
        if (pkg.receivers != null) {
            for (int i = 0; i < pkg.receivers.size(); i++) {
                PackageParser.Activity r = pkg.receivers.get(i);
                if (r.info != null) {
                    r.info.flags &= mask;
                }
            }
        }
        if (pkg.services != null) {
            for (int i = 0; i < pkg.services.size(); i++) {
                PackageParser.Service s = pkg.services.get(i);
                if (s.info != null) {
                    s.info.flags &= mask;
                }
            }
        }
        if (pkg.providers != null) {
            for (int i = 0; i < pkg.providers.size(); i++) {
                PackageParser.Provider p = pkg.providers.get(i);
                if (p.info != null) {
                    p.info.flags &= mask;
                }
            }
        }
    }
}
