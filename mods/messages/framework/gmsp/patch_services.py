#!/usr/bin/env python3
"""Apply the privacy-preserving GmsCompatShim hooks to disassembled Android 8.1 services.jar smali.

Every anchor is scoped to its enclosing method and must match exactly once, failing loudly
on any firmware drift.
"""
import pathlib
import re
import sys


def patch_in_method(path: pathlib.Path, method_header: str, old: str, new: str, label: str) -> None:
    text = path.read_text(encoding="utf-8")
    m_start = text.find(method_header)
    if m_start < 0:
        raise RuntimeError(f"{path.name}: method header not found: {method_header} ({label})")
    if text.find(method_header, m_start + 1) >= 0:
        raise RuntimeError(f"{path.name}: method header matched multiple times: {method_header} ({label})")
    m_end = text.find("\n.end method", m_start)
    if m_end < 0:
        raise RuntimeError(f"{path.name}: .end method not found for {method_header}")
    m_end += len("\n.end method")

    body = text[m_start:m_end]
    count = body.count(old)
    if count != 1:
        raise RuntimeError(
            f"{path.name} [{label}]: expected anchor to match 1 time in {method_header}, got {count}\n"
            f"--- anchor ---\n{old}\n--------------"
        )
    new_body = body.replace(old, new, 1)
    path.write_text(text[:m_start] + new_body + text[m_end:], encoding="utf-8", newline="\n")


def patch_ams(smali_root: pathlib.Path) -> None:
    p = smali_root / "com/android/server/am/ActivityManagerService.smali"

    # 1. getCurrentUser(): return synthetic owner UserInfo for sandboxed GMS
    patch_in_method(
        p,
        ".method public getCurrentUser()Landroid/content/pm/UserInfo;",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): synthetic single-user UserInfo for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gcu\n"
        "    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I\n"
        "    move-result v0\n"
        "    invoke-static {v0}, Lcom/android/server/pm/GmsCompatShim;->makeSyntheticUserInfo(I)Landroid/content/pm/UserInfo;\n"
        "    move-result-object v0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gcu\n",
        "AMS.getCurrentUser",
    )

    # 2. getUidProcessState(): return PROCESS_STATE_FOREGROUND_SERVICE (2) without PACKAGE_USAGE_STATS
    patch_in_method(
        p,
        ".method public getUidProcessState(ILjava/lang/String;)I",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): avoid PACKAGE_USAGE_STATS SecurityException for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gups\n"
        "    const/4 v0, 0x2\n"
        "    return v0\n"
        "    :cond_gmsp_gups\n",
        "AMS.getUidProcessState",
    )

    # 3. isSingleton(): return false instead of throwing SecurityException for sandboxed GMS components
    patch_in_method(
        p,
        ".method isSingleton(Ljava/lang/String;Landroid/content/pm/ApplicationInfo;Ljava/lang/String;I)Z",
        "    if-eqz v1, :cond_1\n",
        "    if-eqz v1, :cond_1\n\n"
        "    # FEAT(rcs-gmsp): return false instead of throwing for sandboxed GMS singleUser components\n"
        "    iget-object v1, p2, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;\n"
        "    invoke-static {v1}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsPackage(Ljava/lang/String;)Z\n"
        "    move-result v1\n"
        "    if-eqz v1, :cond_gmsp_single_throw\n"
        "    const/4 v0, 0x0\n"
        "    return v0\n"
        "    :cond_gmsp_single_throw\n",
        "AMS.isSingleton",
    )

    # 4. isUserRunning(): report only caller's own user as running for sandboxed GMS
    patch_in_method(
        p,
        ".method public isUserRunning(II)Z",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): single-user visibility for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_iur\n"
        "    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I\n"
        "    move-result v0\n"
        "    if-ne p1, v0, :cond_gmsp_iur_false\n"
        "    const/4 v0, 0x1\n"
        "    return v0\n"
        "    :cond_gmsp_iur_false\n"
        "    const/4 v0, 0x0\n"
        "    return v0\n"
        "    :cond_gmsp_iur\n",
        "AMS.isUserRunning",
    )

    # 5. registerUidObserver(): no-op for sandboxed GMS (no PACKAGE_USAGE_STATS granted)
    patch_in_method(
        p,
        ".method public registerUidObserver(Landroid/app/IUidObserver;IILjava/lang/String;)V",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): no-op registerUidObserver for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_ruo\n"
        "    return-void\n"
        "    :cond_gmsp_ruo\n",
        "AMS.registerUidObserver",
    )


def patch_pms(smali_root: pathlib.Path) -> None:
    p = smali_root / "com/android/server/pm/PackageManagerService.smali"

    # 1. Register PMS instance in GmsCompatShim for UID -> package resolution
    patch_in_method(
        p,
        ".method public constructor <init>(Landroid/content/Context;Lcom/android/server/pm/Installer;ZZ)V",
        "    invoke-direct/range {p0 .. p0}, Landroid/content/pm/IPackageManager$Stub;-><init>()V\n",
        "    invoke-direct/range {p0 .. p0}, Landroid/content/pm/IPackageManager$Stub;-><init>()V\n\n"
        "    # FEAT(rcs-gmsp): expose PMS reference to GmsCompatShim\n"
        "    invoke-static/range {p0 .. p0}, Lcom/android/server/pm/GmsCompatShim;->setPms(Lcom/android/server/pm/PackageManagerService;)V\n",
        "PMS.<init>",
    )

    # 2. grantSignaturePermission(): ensure development perms are NOT auto-granted to sandboxed GMS
    patch_in_method(
        p,
        ".method private grantSignaturePermission(Ljava/lang/String;Landroid/content/pm/PackageParser$Package;Lcom/android/server/pm/BasePermission;Lcom/android/server/pm/PermissionsState;)Z",
        "    if-eqz v2, :cond_b\n\n    .line 13622\n    invoke-virtual {p4, p1}, Lcom/android/server/pm/PermissionsState;->hasInstallPermission(Ljava/lang/String;)Z",
        "    if-eqz v2, :cond_b\n\n"
        "    # FEAT(rcs-gmsp): never grant development/signature permissions to sandboxed GMS\n"
        "    if-eqz p2, :cond_gmsp_dev_ok\n"
        "    iget-object v2, p2, Landroid/content/pm/PackageParser$Package;->packageName:Ljava/lang/String;\n"
        "    invoke-static {v2}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsPackage(Ljava/lang/String;)Z\n"
        "    move-result v2\n"
        "    if-nez v2, :cond_b\n"
        "    :cond_gmsp_dev_ok\n"
        "    .line 13622\n"
        "    invoke-virtual {p4, p1}, Lcom/android/server/pm/PermissionsState;->hasInstallPermission(Ljava/lang/String;)Z",
        "PMS.grantSignaturePermission",
    )

    # 3. scanPackageDirtyLI(): strip FLAG_SINGLE_USER on sandboxed GMS packages
    patch_in_method(
        p,
        ".method private scanPackageDirtyLI(Landroid/content/pm/PackageParser$Package;IIJLandroid/os/UserHandle;)Landroid/content/pm/PackageParser$Package;",
        "    invoke-direct/range {p0 .. p2}, Lcom/android/server/pm/PackageManagerService;->applyPolicy(Landroid/content/pm/PackageParser$Package;I)V",
        "    # FEAT(rcs-gmsp): strip FLAG_SINGLE_USER from sandboxed GMS components\n"
        "    invoke-static/range {p1 .. p1}, Lcom/android/server/pm/GmsCompatShim;->stripSingleUserFlags(Landroid/content/pm/PackageParser$Package;)V\n\n"
        "    invoke-direct/range {p0 .. p2}, Lcom/android/server/pm/PackageManagerService;->applyPolicy(Landroid/content/pm/PackageParser$Package;I)V",
        "PMS.scanPackageDirtyLI",
    )

    # 4. addOnPermissionsChangeListener(): no-op for sandboxed GMS (no OBSERVE_GRANT_REVOKE_PERMISSIONS)
    patch_in_method(
        p,
        ".method public addOnPermissionsChangeListener(Landroid/content/pm/IOnPermissionsChangeListener;)V",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): no-op addOnPermissionsChangeListener for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_add_perm\n"
        "    return-void\n"
        "    :cond_gmsp_add_perm\n",
        "PMS.addOnPermissionsChangeListener",
    )

    # 5. checkPermission(): narrow dynamic TS.43 ICC auth gate
    patch_in_method(
        p,
        ".method public checkPermission(Ljava/lang/String;Ljava/lang/String;I)I",
        "    const/4 v4, -0x1\n",
        "    const/4 v4, -0x1\n\n"
        "    # FEAT(rcs-gmsp): allow READ_PRIVILEGED_PHONE_STATE only while persist.gmscompat.allow_icc_auth=1\n"
        "    invoke-static {p1, p2}, Lcom/android/server/pm/GmsCompatShim;->isIccAuthPermAllowedForPkg(Ljava/lang/String;Ljava/lang/String;)Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_chkperm\n"
        "    return v5\n"
        "    :cond_gmsp_chkperm\n",
        "PMS.checkPermission",
    )

    # 6. checkUidPermission(): narrow dynamic TS.43 ICC auth gate
    patch_in_method(
        p,
        ".method public checkUidPermission(Ljava/lang/String;I)I",
        "    const/4 v3, 0x0\n",
        "    const/4 v3, 0x0\n\n"
        "    # FEAT(rcs-gmsp): allow READ_PRIVILEGED_PHONE_STATE only while persist.gmscompat.allow_icc_auth=1\n"
        "    invoke-static {p1, p2}, Lcom/android/server/pm/GmsCompatShim;->isIccAuthPermAllowed(Ljava/lang/String;I)Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_chkuperm\n"
        "    return v3\n"
        "    :cond_gmsp_chkuperm\n",
        "PMS.checkUidPermission",
    )

    # 7. getApplicationInfo(): filter MATCH_ANY_USER + set FLAG_SYSTEM on GMS for app callers
    patch_in_method(
        p,
        ".method public getApplicationInfo(Ljava/lang/String;II)Landroid/content/pm/ApplicationInfo;",
        "    .locals 1\n\n"
        "    .prologue\n"
        "    .line 4540\n"
        "    invoke-static {}, Landroid/os/Binder;->getCallingUid()I\n\n"
        "    move-result v0\n\n"
        "    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/pm/PackageManagerService;->getApplicationInfoInternal(Ljava/lang/String;III)Landroid/content/pm/ApplicationInfo;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0",
        "    .locals 2\n\n"
        "    .prologue\n"
        "    .line 4540\n"
        "    invoke-static {}, Landroid/os/Binder;->getCallingUid()I\n\n"
        "    move-result v0\n\n"
        "    # FEAT(rcs-gmsp): strip MATCH_ANY_USER and expose FLAG_SYSTEM on sandboxed GMS\n"
        "    invoke-static {p2, v0}, Lcom/android/server/pm/GmsCompatShim;->filterPackageFlags(II)I\n"
        "    move-result p2\n\n"
        "    invoke-direct {p0, p1, p2, v0, p3}, Lcom/android/server/pm/PackageManagerService;->getApplicationInfoInternal(Ljava/lang/String;III)Landroid/content/pm/ApplicationInfo;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-static {v1, v0}, Lcom/android/server/pm/GmsCompatShim;->maybeAdjustApplicationInfo(Landroid/content/pm/ApplicationInfo;I)V\n\n"
        "    return-object v1",
        "PMS.getApplicationInfo",
    )

    # 8. getInstalledPackages(): strip MATCH_ANY_USER for sandboxed GMS
    patch_in_method(
        p,
        ".method public getInstalledPackages(II)Landroid/content/pm/ParceledListSlice;",
        "    invoke-static {}, Landroid/os/Binder;->getCallingUid()I\n\n    move-result v1\n",
        "    invoke-static {}, Landroid/os/Binder;->getCallingUid()I\n\n"
        "    move-result v1\n\n"
        "    # FEAT(rcs-gmsp): strip MATCH_ANY_USER for sandboxed GMS\n"
        "    invoke-static {p1, v1}, Lcom/android/server/pm/GmsCompatShim;->filterPackageFlags(II)I\n"
        "    move-result p1\n",
        "PMS.getInstalledPackages",
    )

    # 9. getPackageInfo(): strip MATCH_ANY_USER + adjust ApplicationInfo flags on GMS
    patch_in_method(
        p,
        ".method public getPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;",
        "    move-result v4\n\n    .line 4029\n    const/4 v2, -0x1\n",
        "    move-result v4\n\n"
        "    # FEAT(rcs-gmsp): strip MATCH_ANY_USER for sandboxed GMS\n"
        "    invoke-static {p2, v4}, Lcom/android/server/pm/GmsCompatShim;->filterPackageFlags(II)I\n"
        "    move-result p2\n\n"
        "    .line 4029\n"
        "    const/4 v2, -0x1\n",
        "PMS.getPackageInfo.flags",
    )
    patch_in_method(
        p,
        ".method public getPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;",
        "    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageManagerService;->getPackageInfoInternal(Ljava/lang/String;IIII)Landroid/content/pm/PackageInfo;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0",
        "    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageManagerService;->getPackageInfoInternal(Ljava/lang/String;IIII)Landroid/content/pm/PackageInfo;\n\n"
        "    move-result-object v0\n\n"
        "    # FEAT(rcs-gmsp): expose FLAG_SYSTEM on sandboxed GMS PackageInfo\n"
        "    invoke-static {v0, v4}, Lcom/android/server/pm/GmsCompatShim;->maybeAdjustPackageInfo(Landroid/content/pm/PackageInfo;I)V\n\n"
        "    return-object v0",
        "PMS.getPackageInfo.adjust",
    )

    # 10. getPackageInfoVersioned(): strip MATCH_ANY_USER + adjust ApplicationInfo flags on GMS
    patch_in_method(
        p,
        ".method public getPackageInfoVersioned(Landroid/content/pm/VersionedPackage;II)Landroid/content/pm/PackageInfo;",
        "    move-result v4\n\n    move-object v0, p0\n",
        "    move-result v4\n\n"
        "    # FEAT(rcs-gmsp): strip MATCH_ANY_USER for sandboxed GMS\n"
        "    invoke-static {p2, v4}, Lcom/android/server/pm/GmsCompatShim;->filterPackageFlags(II)I\n"
        "    move-result p2\n\n"
        "    move-object v0, p0\n",
        "PMS.getPackageInfoVersioned.flags",
    )
    patch_in_method(
        p,
        ".method public getPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;",
        "    move-result p2\n\n    .line 4029\n    const/4 v2, -0x1\n\n    move-object v0, p0\n",
        "    move-result p2\n\n"
        "    # FEAT(rcs-gmsp): synthesize Play Store presence for sandboxed setup callers\n"
        "    invoke-static {p1, p2, v4}, Lcom/android/server/pm/GmsCompatShim;->spoofPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;\n"
        "    move-result-object v0\n"
        "    if-eqz v0, :cond_gmsp_gpi_spoof\n"
        "    return-object v0\n"
        "    :cond_gmsp_gpi_spoof\n\n"
        "    .line 4029\n"
        "    const/4 v2, -0x1\n\n"
        "    move-object v0, p0\n",
        "PMS.getPackageInfo.playstore",
    )
    patch_in_method(
        p,
        ".method public getPackageInfoVersioned(Landroid/content/pm/VersionedPackage;II)Landroid/content/pm/PackageInfo;",
        "    move-result p2\n\n    move-object v0, p0\n",
        "    move-result p2\n\n"
        "    # FEAT(rcs-gmsp): synthesize Play Store presence for sandboxed setup callers\n"
        "    invoke-static {v1, p2, v4}, Lcom/android/server/pm/GmsCompatShim;->spoofPackageInfo(Ljava/lang/String;II)Landroid/content/pm/PackageInfo;\n"
        "    move-result-object v0\n"
        "    if-eqz v0, :cond_gmsp_gpiv_spoof\n"
        "    return-object v0\n"
        "    :cond_gmsp_gpiv_spoof\n\n"
        "    move-object v0, p0\n",
        "PMS.getPackageInfoVersioned.playstore",
    )
    patch_in_method(
        p,
        ".method public getPackageInfoVersioned(Landroid/content/pm/VersionedPackage;II)Landroid/content/pm/PackageInfo;",
        "    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageManagerService;->getPackageInfoInternal(Ljava/lang/String;IIII)Landroid/content/pm/PackageInfo;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0",
        "    invoke-direct/range {v0 .. v5}, Lcom/android/server/pm/PackageManagerService;->getPackageInfoInternal(Ljava/lang/String;IIII)Landroid/content/pm/PackageInfo;\n\n"
        "    move-result-object v0\n\n"
        "    # FEAT(rcs-gmsp): expose FLAG_SYSTEM on sandboxed GMS PackageInfo\n"
        "    invoke-static {v0, v4}, Lcom/android/server/pm/GmsCompatShim;->maybeAdjustPackageInfo(Landroid/content/pm/PackageInfo;I)V\n\n"
        "    return-object v0",
        "PMS.getPackageInfoVersioned.adjust",
    )

    # 11. setApplicationEnabledSetting(): swallow SecurityException only for sandboxed GMS
    patch_in_method(
        p,
        ".method public setApplicationEnabledSetting(Ljava/lang/String;IIILjava/lang/String;)V",
        "    .line 22141\n"
        "    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/PackageManagerService;->setEnabledSetting(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V\n\n"
        "    .line 22142\n"
        "    return-void\n",
        "    .line 22141\n"
        "    # FEAT(rcs-gmsp): swallow CHANGE_COMPONENT_ENABLED_STATE SecurityException for sandboxed GMS\n"
        "    :try_start_gmsp_sae\n"
        "    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/PackageManagerService;->setEnabledSetting(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V\n"
        "    :try_end_gmsp_sae\n"
        "    .catch Ljava/lang/SecurityException; {:try_start_gmsp_sae .. :try_end_gmsp_sae} :catch_gmsp_sae\n\n"
        "    .line 22142\n"
        "    return-void\n\n"
        "    :catch_gmsp_sae\n"
        "    move-exception v0\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v1\n"
        "    if-eqz v1, :cond_gmsp_sae_rethrow\n"
        "    return-void\n"
        "    :cond_gmsp_sae_rethrow\n"
        "    throw v0\n",
        "PMS.setApplicationEnabledSetting",
    )

    # 12. setComponentEnabledSetting(): swallow SecurityException only for sandboxed GMS
    patch_in_method(
        p,
        ".method public setComponentEnabledSetting(Landroid/content/ComponentName;III)V",
        "    .line 22159\n"
        "    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/PackageManagerService;->setEnabledSetting(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V\n\n"
        "    .line 22161\n"
        "    return-void\n",
        "    .line 22159\n"
        "    # FEAT(rcs-gmsp): swallow CHANGE_COMPONENT_ENABLED_STATE SecurityException for sandboxed GMS\n"
        "    :try_start_gmsp_sce\n"
        "    invoke-direct/range {v0 .. v6}, Lcom/android/server/pm/PackageManagerService;->setEnabledSetting(Ljava/lang/String;Ljava/lang/String;IIILjava/lang/String;)V\n"
        "    :try_end_gmsp_sce\n"
        "    .catch Ljava/lang/SecurityException; {:try_start_gmsp_sce .. :try_end_gmsp_sce} :catch_gmsp_sce\n\n"
        "    .line 22161\n"
        "    return-void\n\n"
        "    :catch_gmsp_sce\n"
        "    move-exception v0\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v1\n"
        "    if-eqz v1, :cond_gmsp_sce_rethrow\n"
        "    return-void\n"
        "    :cond_gmsp_sce_rethrow\n"
        "    throw v0\n",
        "PMS.setComponentEnabledSetting",
    )


def patch_user_controller(smali_root: pathlib.Path) -> None:
    p = smali_root / "com/android/server/am/UserController.smali"
    patch_in_method(
        p,
        ".method handleIncomingUser(IIIZILjava/lang/String;Ljava/lang/String;)I",
        "    :cond_0\n    invoke-virtual {p0, p3}, Lcom/android/server/am/UserController;->unsafeConvertIncomingUserLocked(I)I",
        "    :cond_0\n"
        "    # FEAT(rcs-gmsp): clamp negative special userIds (USER_ALL/CURRENT) to caller userId for sandboxed GMS\n"
        "    if-gez p3, :cond_gmsp_hiu\n"
        "    invoke-static {p2}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsUid(I)Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_hiu\n"
        "    return v6\n"
        "    :cond_gmsp_hiu\n"
        "    invoke-virtual {p0, p3}, Lcom/android/server/am/UserController;->unsafeConvertIncomingUserLocked(I)I",
        "UserController.handleIncomingUser",
    )


def patch_user_manager(smali_root: pathlib.Path) -> None:
    p = smali_root / "com/android/server/pm/UserManagerService.smali"

    patch_in_method(
        p,
        ".method public getProfileIds(IZ)[I",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): synthetic single-user profile IDs for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gpid\n"
        "    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I\n"
        "    move-result v0\n"
        "    invoke-static {v0}, Lcom/android/server/pm/GmsCompatShim;->makeSyntheticProfileIds(I)[I\n"
        "    move-result-object v0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gpid\n",
        "UMS.getProfileIds",
    )

    patch_in_method(
        p,
        ".method public getProfileParent(I)Landroid/content/pm/UserInfo;",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): no managed profile parent for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gpp\n"
        "    const/4 v0, 0x0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gpp\n",
        "UMS.getProfileParent",
    )

    patch_in_method(
        p,
        ".method public getProfiles(IZ)Ljava/util/List;",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): synthetic single-user profile list for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gprof\n"
        "    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I\n"
        "    move-result v0\n"
        "    invoke-static {v0}, Lcom/android/server/pm/GmsCompatShim;->makeSyntheticUserList(I)Ljava/util/List;\n"
        "    move-result-object v0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gprof\n",
        "UMS.getProfiles",
    )

    patch_in_method(
        p,
        ".method public getUserInfo(I)Landroid/content/pm/UserInfo;",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): synthetic single-user UserInfo for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gui\n"
        "    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I\n"
        "    move-result v0\n"
        "    if-ne p1, v0, :cond_gmsp_gui_null\n"
        "    invoke-static {v0}, Lcom/android/server/pm/GmsCompatShim;->makeSyntheticUserInfo(I)Landroid/content/pm/UserInfo;\n"
        "    move-result-object v0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gui_null\n"
        "    const/4 v0, 0x0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gui\n",
        "UMS.getUserInfo",
    )

    patch_in_method(
        p,
        ".method public getUserRestrictionSources(Ljava/lang/String;I)Ljava/util/List;",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): empty restriction sources for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gurs\n"
        "    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;\n"
        "    move-result-object v0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gurs\n",
        "UMS.getUserRestrictionSources",
    )

    patch_in_method(
        p,
        ".method public getUsers(Z)Ljava/util/List;",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): synthetic single-user list for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_gusers\n"
        "    invoke-static {}, Landroid/os/UserHandle;->getCallingUserId()I\n"
        "    move-result v0\n"
        "    invoke-static {v0}, Lcom/android/server/pm/GmsCompatShim;->makeSyntheticUserList(I)Ljava/util/List;\n"
        "    move-result-object v0\n"
        "    return-object v0\n"
        "    :cond_gmsp_gusers\n",
        "UMS.getUsers",
    )

    patch_in_method(
        p,
        ".method public isDemoUser(I)Z",
        "    .prologue\n",
        "    .prologue\n"
        "    # FEAT(rcs-gmsp): non-demo user for sandboxed GMS\n"
        "    invoke-static {}, Lcom/android/server/pm/GmsCompatShim;->isSandboxedGmsCaller()Z\n"
        "    move-result v0\n"
        "    if-eqz v0, :cond_gmsp_demo\n"
        "    const/4 v0, 0x0\n"
        "    return v0\n"
        "    :cond_gmsp_demo\n",
        "UMS.isDemoUser",
    )


def main() -> int:
    if len(sys.argv) != 2:
        print(f"usage: {sys.argv[0]} <disassembled-smali-dir>", file=sys.stderr)
        return 2
    smali_root = pathlib.Path(sys.argv[1])
    patch_ams(smali_root)
    patch_pms(smali_root)
    patch_user_controller(smali_root)
    patch_user_manager(smali_root)
    print("GmsCompatShim: patched 4 framework classes (25 hooks) cleanly")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
