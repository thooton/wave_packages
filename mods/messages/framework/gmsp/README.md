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
   - `services.jar` is compiled on the phone during Magisk module installation via `dex2oat`
     against the device's own `/system/framework/boot.art` (gated on `Sonim/*/XP3800:8.1.0/*`
     and SDK 27, with a single-file whiteout for stock `services.art` so sibling framework
     `.odex` files are preserved, falling back safely if mismatched or if `dex2oat` fails).
