# LocalSend on XP3800

This package is the upstream Flutter/Rust app, built separately from Wave's
shared Java Gradle build. Read [SPEC.md](SPEC.md) for the keypad workflow.
Change `wave-build.gradle`'s `versionName` and `versionCode` for every APK change.
Do not include an APK in Git. Keep the upstream commit and toolchain pinned and
refresh the patches deliberately when upgrading. Use upstream discovery,
TLS, session handling, and SAF send/receive code rather than rewriting the
wire protocol. Do not add a fallback to internal storage.

Build with `.github/build-apks.sh localsend` from the root. Set `ANDROID_HOME`
with Android platform 36, build tools 36.0.0 and 35.0.1, NDK and CMake 3.22.1;
use JDK 21, Flutter and Rust as in `toolchain.sh`. Tests for the patch run as
part of the build. The Gradle-only interactive runner cannot build this Flutter
package; install the release APK on a reserved handset or in a separate API 27
emulator instead.
