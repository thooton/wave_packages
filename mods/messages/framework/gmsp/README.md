# Privacy-Preserving GmsCompatShim (`services.jar`)

This directory builds the minimal Android 8.1 (API 27) OS-side compatibility shim that lets
unprivileged, user-installed Google Play Services run briefly in the background during one-time
RCS setup on the Sonim XP3800 without granting permanent privileged or signature permissions.

## Security & Privacy Audit Summary

1. **Zero permanent privileged/signature permissions:**
   - `PackageManagerService.grantSignaturePermission` explicitly blocks development/signature
     auto-grants for packages listed in `ro.gmscompat.sys.packages`.
   - `GmsCompatShim` never grants `OBSERVE_GRANT_REVOKE_PERMISSIONS`, `MANAGE_USERS`,
     `INTERACT_ACROSS_USERS`, `PACKAGE_USAGE_STATS`, `CHANGE_COMPONENT_ENABLED_STATE`, or any
     other privileged permission.
2. **Narrow dynamic TS.43 SIM-auth gate:**
   - `PackageManagerService.checkPermission` and `checkUidPermission` call
     `GmsCompatShim.isIccAuthPermAllowed*()`.
   - Access to `android.permission.READ_PRIVILEGED_PHONE_STATE` is allowed **only** when **all
     three** conditions hold simultaneously:
     1. Permission name equals `"android.permission.READ_PRIVILEGED_PHONE_STATE"`.
     2. `persist.gmscompat.allow_icc_auth` is explicitly `true` / `1` (set by
        `WaveRcsProvisioner` strictly during the brief registration window, always reset to `0`
        in `finally`, and reset to `0` on every boot by `module/service.sh`).
     3. The calling app UID (`appId >= 10000`) belongs to a package listed in the read-only
        `ro.gmscompat.sys.packages` property (`module/system.prop`:
        `com.google.android.gms,com.google.android.gsf`).
3. **Safe single-user compatibility stubs:**
   - `ActivityManagerService`, `UserController`, `UserManagerService`, and `PackageManagerService`
     return safe single-user/no-op values solely for callers matching `ro.gmscompat.sys.packages`,
     and strip `FLAG_SINGLE_USER` during package scan so user-installed GMS starts cleanly.
4. **On-device AOT compilation (`customize.sh`):**
   - The installer and `tools/deploy.sh` use the same `speed` compiler configuration against
     the phone's `/system/framework/boot.art`. This compiles the whole system server, not just
     the shim. Using `quicken` here (as in 1.11.0/1.11.1) left ordinary ActivityManager and
     WindowManager requests running mostly interpreted, even with Messages itself speed-compiled.
   - The release installer gates the overlay on Sonim XP3800 Android 8.1 / SDK 27 and omits it
     on compilation failure. It attempts a single-file whiteout of the stock `services.art`
     without replacing the directory containing other framework OAT files.
   - On the XP3800 (11.17.00), with the same `services.jar` and BMms APK in both runs, a batch
     of two WindowManager calls (initial/base display density) and one ActivityManager call
     (`getRunningAppProcesses`) took about 5.1 ms median with `quicken` and 3.3 ms with `speed`
     in steady state. This measures Binder round trips, not screen rendering. After reboot,
     `oatdump --oat-file=/system/framework/oat/arm/services.odex --header-only` should show
     `compiler-filter = speed`; `/proc/<system_server-pid>/maps` should map that OAT as executable.
