#!/usr/bin/env python3
"""Host test of swap_bmms.sh's safety against a fake phone (a fake adb over a temp directory;
the module's BMms dir doubles as the /system bind mount, the phone-side helper runs under sh).
Checks that a normal swap writes the same inode, and that failed or partial staging, a write
that fails, a swap killed half way (--recover, or the next swap) and a restore running while
another swap is in flight never leave BMms.apk empty or wrong, and leave no temp files."""
import hashlib, os, shutil, signal, subprocess, sys, tempfile, time

HERE = os.path.dirname(os.path.abspath(__file__))
SWAP = os.path.join(HERE, "swap_bmms.sh")
FAKE_ADB = r"""#!/bin/bash
R=__ROOT__/phone
rw() { sed -e "s#/data/#$R/data/#g" -e "s# /system/priv-app# $R/sys#g"; }
case $1 in
push) [ -n "${FAIL_PUSH:-}" ] && exit 1; sleep ${PUSH_DELAY:-0}
      if [[ $2 == *.sh ]]; then
          rw < "$2" | if [ -n "${CORRUPT_WRITE:-}" ]; then sed 's#^cat "\$S" > #head -c 10 "$S" > #'; else cat; fi > "$R$3"
      elif [ -n "${PARTIAL:-}" ]; then head -c 1000 "$2" > "$R$3"
      else cp "$2" "$R$3"; fi;;
pull) cp "$R$2" "$3";;
shell) shift; c=$(printf '%s' " $*" | rw)
  su() { shift; bash -c "$1"; }; sh() { command sh "$@"; }
  am() { :; }; cmd() { :; }; dumpsys() { echo 'status=ok, compilation_filter=speed'; }
  eval "$c";;
esac
"""


def sha(p):
    return hashlib.sha1(open(p, "rb").read()).hexdigest()


def main():
    root = tempfile.mkdtemp(prefix="swapbmms")
    try:
        bindir = os.path.join(root, "bin"); os.makedirs(bindir)
        with open(os.path.join(bindir, "adb"), "w") as f:
            f.write(FAKE_ADB.replace("__ROOT__", root))
        os.chmod(os.path.join(bindir, "adb"), 0o755)
        phone = os.path.join(root, "phone")
        priv = os.path.join(phone, "data/adb/modules/messages_improved/system/priv-app")
        os.makedirs(os.path.join(priv, "BMms"))
        tmp = os.path.join(phone, "data/local/tmp"); os.makedirs(tmp)
        os.makedirs(os.path.join(phone, "data/dalvik-cache/arm"))
        os.symlink(priv, os.path.join(phone, "sys"))
        M = os.path.join(priv, "BMms/BMms.apk")
        A, C = os.path.join(root, "A.apk"), os.path.join(root, "C.apk")
        for p in (A, C):
            with open(p, "wb") as f:
                f.write(os.urandom(400000))
        shutil.copy(A, M)
        env = dict(os.environ, PATH=bindir + ":" + os.environ["PATH"],
                   ANDROID_SERIAL="swaptest%d" % os.getpid())

        def swap(*args, **extra):
            return subprocess.run(["bash", SWAP, *args], env=dict(env, **extra),
                                  capture_output=True, text=True, timeout=60)

        def clean():
            assert os.listdir(tmp) == [], os.listdir(tmp)

        ino = os.stat(M).st_ino
        r = swap(C)
        assert r.returncode == 0, r.stdout + r.stderr
        assert sha(M) == sha(C) and os.stat(M).st_ino == ino, "normal swap"
        clean()
        for name, extra in (("failed staging", {"FAIL_PUSH": "1"}),
                            ("partial staging", {"PARTIAL": "1"}),
                            ("failed write", {"CORRUPT_WRITE": "1"})):
            r = swap(A, **extra)
            assert r.returncode != 0 and sha(M) == sha(C), name + ": " + r.stdout + r.stderr
            clean()
        # killed between the recovery copy and the end of the write
        prev = os.path.join(tmp, "bmms-prev.apk")
        shutil.copy(M, prev); open(M, "r+b").truncate(5000)
        r = swap("--recover")
        assert r.returncode == 0 and sha(M) == sha(C), "--recover: " + r.stdout + r.stderr
        clean()
        shutil.copy(M, prev); open(M, "r+b").truncate(5000)
        r = swap(A)
        assert r.returncode == 0 and sha(M) == sha(A), "swap after interrupted swap"
        clean()
        # killed while staging
        p = subprocess.Popen(["bash", SWAP, C], env=dict(env, PUSH_DELAY="2"),
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        time.sleep(1); p.send_signal(signal.SIGTERM); p.wait(30)
        assert sha(M) in (sha(A), sha(C)), "killed swap left a broken APK"
        clean()
        swap(A)
        # a restore while another swap is still running lands last
        p = subprocess.Popen(["bash", SWAP, C], env=dict(env, PUSH_DELAY="2"),
                             stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        time.sleep(0.5)
        r = swap(A)
        p.wait(30)
        assert r.returncode == 0 and sha(M) == sha(A), "restore during a running swap"
        clean()
        r = swap("--save", os.path.join(root, "saved.apk"))
        assert r.returncode == 0 and sha(os.path.join(root, "saved.apk")) == sha(A), "--save"
        clean()
    finally:
        shutil.rmtree(root, ignore_errors=True)
    print("swap_bmms_test: ok")


if __name__ == "__main__":
    sys.exit(main())
