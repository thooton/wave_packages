#!/usr/bin/env python3
"""Release inventory and build validation for XP3800 APKs and mods."""
import json
import re
import sys
from pathlib import Path

RETIRED = {line for line in map(str.strip, (Path(__file__).resolve().parents[1] /
           'gradle/retired-apps.txt').read_text().splitlines()) if line and not line.startswith('#')}
# Preserve Flutter's isolated upstream Gradle build rather than loading it into :app.
EXTERNAL_APKS = {'localsend'}
MODULES = ['mods/gallery', 'mods/keyboard', 'mods/launcher', 'mods/messages', 'mods/music']


def metadata(path):
    data = json.loads(Path(path, 'wave/package.json').read_text())
    icon = Path(path, 'wave/icon.png').read_bytes()
    if (not icon.startswith(b'\x89PNG\r\n\x1a\n') or icon[16:24] != b'\0\0\0`\0\0\0`'
            or len(icon) > 65536):
        raise ValueError(f'{path}: icon must be 96×96 PNG and at most 64 KiB')
    return data


def matrix(kind):
    if kind == 'mod':
        paths = MODULES
    else:
        paths = sorted(str(p.parent.parent) for p in Path('.').glob('*/wave/package.json')
                       if p.parent.parent.name not in RETIRED)
    return [{'path': path, 'name': release_name(path), 'section': metadata(path)['section']} for path in paths]


def check_apk_inventory(directory):
    expected = {p['path'] + '.apk' for p in matrix('apk')}
    actual = {p.name for p in Path(directory).glob('*.apk') if p.is_file()}
    if actual != expected:
        raise ValueError(f'incomplete legacy APK bundle: missing {sorted(expected - actual)}, '
                         f'unexpected {sorted(actual - expected)}')


def release_name(path):
    if path.startswith('mods/'):
        return path.split('/')[-1] + '-improved'
    return path


def check_bundled(root):
    """Treat unknown expressions as nonempty; never put the values in print/logs."""
    for artifact in Path(root).rglob('generated/bundled/**/Bundled.java'):
        for line in artifact.read_text().splitlines():
            if 'static final' in line and not re.fullmatch(
                    r'\s*public static final (?:String \w+ = ""|long \w+ = 0L);', line):
                raise ValueError(f'{artifact}: nonempty bundled constant; refusing publication')


if __name__ == '__main__':
    command = sys.argv[1]
    if command == 'matrix':
        print(json.dumps(matrix(sys.argv[2]), separators=(',', ':')))
    elif command == 'gradle-apps':
        print(' '.join(p['path'] for p in matrix('apk') if p['path'] not in EXTERNAL_APKS))
    elif command == 'external-apks':
        print(' '.join(p['path'] for p in matrix('apk') if p['path'] in EXTERNAL_APKS))
    elif command == 'check-apk-inventory':
        check_apk_inventory(sys.argv[2])
    elif command == 'check-bundled':
        check_bundled(sys.argv[2])
    else:
        raise SystemExit('expected matrix <apk|mod>, gradle-apps, external-apks, check-apk-inventory <dir>, or check-bundled <dir>')
