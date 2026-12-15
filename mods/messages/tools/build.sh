#!/bin/bash
# Compile dex, check symbol references, and build the stock-signed APK by splicing
# the dex into the stock APK (tools/splice_apk.py; system APKs are verified by v1
# on the manifest only).
source "$(dirname "$0")/lib/env.sh"
apps=("$@"); [ ${#apps[@]} -gt 0 ] || mapfile -t apps < <(all_apps)
for app in "${apps[@]}"; do
    A="$ROOT/apps/$app"; B="$ROOT/build/$app"
    rm -rf "$B"; mkdir -p "$B/dex"
    apktool b -q "$A/apktool" -o "$B/smali.apk"
    unzip -q -o "$B/smali.apk" 'classes*.dex' -d "$B/dex"
    n=$(ls "$B/dex" | wc -l)
    if [ -d "$A/java" ]; then
        mkdir -p "$B/stubs" "$B/classes" "$B/d8"
        if [ -d "$A/stubs" ]; then
            javac -nowarn -source 8 -target 8 -cp "$ANDROID_JAR" -d "$B/stubs" \
                $(find "$A/stubs" -name '*.java')
        fi
        shared=()
        java_filter=()
        if [[ $app == BMms ]]; then
            shared=("$ROOT/../../common/ui/src/main/java/com/xp3/common/ui/"{Card,CardGrant}.java)
            mock=false
            if [[ ${WAVE_RCS_MOCK_BUILD:-0} == 1 ]]; then
                mock=true
                java_filter=(! -name WaveRcsTestBuild.java)
                printf 'package com.android.mms.wave; final class WaveRcsTestBuild { static final boolean ENABLED = true; }\n' > "$B/WaveRcsTestBuild.java"
                shared+=("$B/WaveRcsTestBuild.java")
            fi
            printf '%s\n' "$mock" > "$B/rcs-mock-build"
        fi
        javac -nowarn -source 8 -target 8 -cp "$ANDROID_JAR:$B/stubs" -d "$B/classes" \
            $(find "$A/java" -name '*.java' "${java_filter[@]}") "${shared[@]}"
        [ -n "$(find "$B/classes" -name '*.class')" ] || { echo "$app: javac failed"; exit 1; }
        jar cf "$B/classes.jar" -C "$B/classes" .
        "$BT/d8" --release --min-api $MIN_API --lib "$ANDROID_JAR" --classpath "$B/stubs" \
            --output "$B/d8" "$B/classes.jar"
        n=$((n + 1)); mv "$B/d8/classes.dex" "$B/dex/classes$n.dex"
        python3 "$SHARED/dexcheck.py" "$B/dex" "$B/classes"
    fi
    # Stock resources and META-INF, built dex (tools/splice_apk.py).
    python3 "$SHARED/splice_apk.py" "$(stock_apk "$app")" "$B/dex" "$B/stock-signed.apk"
    "$BT/zipalign" -f -p 4 "$B/stock-signed.apk" "$B/$app.apk"
    python3 "$SHARED/verify_splice.py" "$(stock_apk "$app")" "$B/dex" "$B/$app.apk"
    "$BT/zipalign" -c -p 4 "$B/$app.apk"
    case "$app" in
        BMms) prefixes=(Lcom/android/mms/wave/ Lcom/android/mms/data/Wave
                      Lcom/android/mms/transaction/Wave Lcom/android/mms/ui/Wave Lcom/android/mms/util/Wave) ;;
        ContactsProvider) prefixes=(Lcom/android/providers/contacts/Wave) ;;
        TelephonyProvider) prefixes=(Lcom/android/providers/telephony/Wave Lcom/android/providers/telephony/ThreadIntegrity) ;;
        SettingsProvider) prefixes=(Lcom/android/providers/settings/Wave) ;;
        TeleService) prefixes=(Lcom/android/phone/Wave) ;;
        *) prefixes=() ;;
    esac
    if (( ${#prefixes[@]} )); then
        ANDROID_JAR="$ANDROID_JAR" python3 "$SHARED/linkcheck.py" "$B/$app.apk" "${prefixes[@]}"
    fi
    echo "$app: built stock-signed APK ($B/$app.apk)"
done
if [ "$#" -eq 0 ] && [ -f "$ROOT/framework/gmsp/build.sh" ]; then
    bash "$ROOT/framework/gmsp/build.sh"
fi
if [ "$#" -eq 0 ] && [ -n "${MM_SERVER_DIR:-}" ] && [ -f "$MM_SERVER_DIR/scripts/build-android.sh" ]; then
    bash "$MM_SERVER_DIR/scripts/build-android.sh" "$ROOT/build/native/arm/libmm_core.so"
fi
