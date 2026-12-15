# Sourced after the shared admit.sh. admit_extras adds the Messages-only system files to
# out/system once admit has staged the APKs: the GmsCompatShim services.jar and the native
# Modern Messages core. Kept here so these inputs don't count as changes to the other mods.
admit_extras() {
    if [ -f "$ROOT/build/framework/services.jar" ]; then
        python3 -c 'import sys, zipfile; z=zipfile.ZipFile(sys.argv[1]); assert "classes.dex" in z.namelist()' \
            "$ROOT/build/framework/services.jar" || return 1
        mkdir -p "$ROOT/out/system/framework"
        cp "$ROOT/build/framework/services.jar" "$ROOT/out/system/framework/services.jar"
    fi
    if [ -f "$ROOT/build/native/arm/libmm_core.so" ]; then
        mkdir -p "$ROOT/out/system/priv-app/BMms/lib/arm"
        cp "$ROOT/build/native/arm/libmm_core.so" "$ROOT/out/system/priv-app/BMms/lib/arm/libmm_core.so"
    elif [ -f "$ROOT/native/arm/libmm_core.so" ]; then
        mkdir -p "$ROOT/out/system/priv-app/BMms/lib/arm"
        cp "$ROOT/native/arm/libmm_core.so" "$ROOT/out/system/priv-app/BMms/lib/arm/libmm_core.so"
    fi
}
