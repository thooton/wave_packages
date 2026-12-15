#!/usr/bin/env python3
"""Plan release lanes from a prior successful master run (or the PR base)."""
import json
import os
import re
import subprocess
import sys

from packages import EXTERNAL_APKS, matrix
from release_package import inputs_changed

# When the pipeline changes, exercise all lanes; when legacy inventory changes,
# regenerate every APK in the rolling bundle, including removal of old assets.
CI_INPUTS = ['.github/build-apks.sh', '.github/build-mods.sh', '.github/plan_builds.py',
             '.github/reuse_localsend.py', '.github/packages.py', '.github/manifest.py',
             '.github/publish_all.sh', '.github/release_all.py', '.github/release_package.py',
             '.github/test_release.py', '.github/workflows/build-apks.yml',
             '.github/workflows/release-packages.yml', '.github/workflows/build-localsend.yml']


def ancestor(sha):
    return bool(re.fullmatch(r'[a-f0-9]{40}', sha)) and subprocess.run(
        ['git', 'merge-base', '--is-ancestor', sha, 'HEAD'], stderr=subprocess.DEVNULL).returncode == 0


def master_base(repo):
    try:
        response = subprocess.check_output(['gh', 'api', '-X', 'GET',
            f'repos/{repo}/actions/workflows/build-apks.yml/runs', '-f', 'branch=master',
            '-f', 'status=success', '-f', 'per_page=100'], text=True)
        runs = json.loads(response)['workflow_runs']
        head = subprocess.check_output(['git', 'rev-parse', 'HEAD'], text=True).strip()
        return next((run['head_sha'] for run in runs
                     if run['head_sha'] != head and run['event'] in ('push', 'workflow_dispatch')
                     and ancestor(run['head_sha'])), '')
    except (OSError, ValueError, KeyError, subprocess.CalledProcessError):
        print('Could not read successful master run; building all lanes.', file=sys.stderr)
        return ''


def differs(base, *paths):
    result = subprocess.run(['git', 'diff', '--quiet', base, 'HEAD', '--', *paths])
    if result.returncode not in (0, 1):
        result.check_returncode()
    return result.returncode == 1


def plan(base, apks, mods):
    full = not ancestor(base) or differs(base, *CI_INPUTS)

    def affected(path):
        return (full or inputs_changed(path, base)
                or differs(base, f'{path}/wave/package.json', f'{path}/wave/icon.png'))

    selected_mods = [path for path in mods if affected(path)]
    # An inventory entry may have disappeared, so don't only look at current apps.
    inventory_changed = not full and differs(base, 'gradle/retired-apps.txt', ':(glob)*/wave/package.json')
    gradle = full or inventory_changed or any(affected(path) for path in apks if path not in EXTERNAL_APKS)
    localsend = any(affected(path) for path in apks if path in EXTERNAL_APKS)
    return gradle, localsend, selected_mods


def main():
    event = os.environ['GITHUB_EVENT_NAME']
    base = (os.environ.get('PR_BASE', '') if event == 'pull_request'
            else master_base(os.environ['GITHUB_REPOSITORY']) if event == 'push' else '')
    apks = [p['path'] for p in matrix('apk')]
    mods = [p['path'] for p in matrix('mod')]
    gradle_changed, localsend_changed, mod_paths = plan(base, apks, mods)
    print(f'Baseline: {base or "none (full build)"}; standard APKs: {gradle_changed}; '
          f'LocalSend: {localsend_changed}; mods: {mod_paths}')
    with open(os.environ['GITHUB_OUTPUT'], 'a') as output:
        print(f'apks={str(gradle_changed or localsend_changed).lower()}', file=output)
        print(f'gradle-changed={str(gradle_changed).lower()}', file=output)
        print(f'localsend-changed={str(localsend_changed).lower()}', file=output)
        print(f'mods={" ".join(mod_paths)}', file=output)
        print(f'gradle={" ".join(path for path in apks if path not in EXTERNAL_APKS)}', file=output)


if __name__ == '__main__':
    main()
