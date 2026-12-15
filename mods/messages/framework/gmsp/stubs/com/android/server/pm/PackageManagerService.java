package com.android.server.pm;

import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;

public class PackageManagerService {
    public String[] getPackagesForUid(int uid) { throw new UnsupportedOperationException(); }
    public PackageInfo getPackageInfo(String packageName, int flags, int userId)
            throws PackageManager.NameNotFoundException { throw new UnsupportedOperationException(); }
}
