#!/usr/bin/env python3
"""Reuse only a verified, unchanged LocalSend release; otherwise build from source."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import tempfile

from packages import metadata
from release_package import identity, release_state, VERSION


def expected_identity():
    gradle = Path('localsend/wave-build.gradle').read_text()
    version = re.findall(r"(?m)^\s*versionName\s+'(" + VERSION + r")'\s*$", gradle)
    code = re.findall(r'(?m)^\s*versionCode\s+([1-9]\d*)\s*$', gradle)
    if len(version) != 1 or len(code) != 1:
        raise ValueError('Cannot read the LocalSend release version from wave-build.gradle')
    return metadata('localsend')['id'], version[0], int(code[0])


def sha256(path):
    with path.open('rb') as file:
        return hashlib.file_digest(file, 'sha256').hexdigest()


def verify(path):
    if identity(path, 'aapt2') != expected_identity():
        raise ValueError('LocalSend APK does not match the requested package and version')
    certificate = subprocess.check_output(['keytool', '-exportcert', '-alias', 'androiddebugkey',
                                            '-keystore', 'signing/debug.keystore', '-storepass', 'android'])
    signer = hashlib.sha256(certificate).hexdigest()
    output = subprocess.check_output(['apksigner', 'verify', '--min-sdk-version', '27',
                                      '--print-certs', str(path)], text=True)
    if re.findall(r'(?m)^Signer #\d+ certificate SHA-256 digest: ([a-f0-9]+)$', output) != [signer]:
        raise ValueError('LocalSend APK does not have the expected signer')


def reuse(output):
    output.unlink(missing_ok=True)
    _, version, _ = expected_identity()
    tag = f'localsend-{version}'
    if release_state('localsend', tag, version) != 'existing':
        return False
    # Use only the original versioned asset in this repository, never the moving `latest` asset.
    info = json.loads(subprocess.check_output(['gh', 'release', 'view', tag, '--json', 'assets,isDraft']))
    name = f'{tag}.apk'
    assets = [asset for asset in info['assets'] if asset['name'] == name]
    if info['isDraft'] or len(assets) != 1:
        return False
    asset = assets[0]
    digest = asset.get('digest') or ''
    if not re.fullmatch(r'sha256:[a-f0-9]{64}', digest):
        return False
    output.parent.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(dir=output.parent) as tmp:
        path = Path(tmp, name)
        subprocess.run(['gh', 'release', 'download', tag, '--pattern', name, '--dir', tmp], check=True)
        if path.stat().st_size != asset['size'] or 'sha256:' + sha256(path) != digest:
            raise ValueError('Hosted LocalSend APK does not match the release asset digest')
        verify(path)
        path.replace(output)
    print(f'Reused verified {name} from its immutable release.')
    return True


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('apk', type=Path)
    parser.add_argument('--verify', action='store_true', help='verify an APK built locally instead of fetching')
    args = parser.parse_args()
    if args.verify:
        verify(args.apk)
    else:
        try:
            if reuse(args.apk):
                return
        except (OSError, ValueError, KeyError, subprocess.CalledProcessError, SystemExit) as e:
            print(f'No reusable LocalSend build: {e}', file=sys.stderr)
        print('Building LocalSend from source.')


if __name__ == '__main__':
    main()
