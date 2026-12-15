#!/usr/bin/env python3
"""Exercise the services.jar installer compiler without touching any device files."""
from pathlib import Path
import os
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[2]
HELPER = ROOT / 'tools/lib/compile_services.sh'


def run(framework, case):
    # POSIX sh functions substitute handset commands. Make only the outputs inside the fixture.
    return subprocess.run(['sh', '-c', r'''
        . "$1"
        getprop() {
            case "$1" in
                dalvik.vm.isa.arm.variant) echo cortex-a7 ;;
                dalvik.vm.isa.arm.features) echo default ;;
            esac
        }
        dex2oat() {
            for arg do printf '%s\n' "$arg"; done
            [ "$CASE" != failed ] || return 1
            for arg do
                case "$arg" in --oat-file=*) out=${arg#*=} ;; esac
            done
            printf odex > "$out" || return 1
            [ "$CASE" != no_vdex ] || return 0
            printf vdex > "${out%.odex}.vdex"
        }
        mknod() { printf 'whiteout\n'; }
        rm() {
            case "$2" in
                /data/dalvik-cache/*) printf 'clear old cache\n' ;;
                "$FRAMEWORK"/oat/arm/services.art) command rm "$@" ;;
                *) return 1 ;;
            esac
        }
        compile_services_oat "$FRAMEWORK"
    ''', 'sh', str(HELPER)], env=dict(os.environ, FRAMEWORK=str(framework), CASE=case),
        text=True, capture_output=True, timeout=10)


def main():
    with tempfile.TemporaryDirectory() as temp:
        for case in ('success', 'failed', 'no_vdex'):
            framework = Path(temp) / case
            framework.mkdir()
            (framework / 'services.jar').touch()
            result = run(framework, case)
            args = result.stdout.splitlines()
            assert '--compiler-filter=speed' in args, result
            assert '--compile-pic' in args, result
            assert '--instruction-set-variant=cortex-a7' in args, result
            assert '--dex-location=/system/framework/services.jar' in args, result
            assert '--boot-image=/system/framework/boot.art' in args, result
            assert (result.returncode == 0) == (case == 'success'), result
            assert ('clear old cache' in args) == (case == 'success'), result
    print('services_compile_test: OK')


if __name__ == '__main__':
    main()
