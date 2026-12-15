"""Offline release checks: python3 -m unittest discover -s .github -p test_release.py."""
import json
import os
from pathlib import Path
import subprocess
import tempfile
import unittest
from unittest.mock import patch
import zipfile

from packages import RETIRED, check_apk_inventory, check_bundled, matrix
from plan_builds import master_base, plan
from reuse_localsend import reuse, sha256
from release_package import identity, release_state


class ReleaseCheck(unittest.TestCase):
    def setUp(self):
        self.repo = tempfile.TemporaryDirectory()
        self.addCleanup(self.repo.cleanup)
        cwd = Path.cwd()
        self.addCleanup(os.chdir, cwd)
        os.chdir(self.repo.name)
        self.git('init', '-q')
        self.git('config', 'user.name', 'release-check')
        self.git('config', 'user.email', 'release-check@example.invalid')

    def git(self, *args):
        subprocess.run(['git', *args], check=True)

    def commit(self, name, data):
        path = Path(name)
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(data)
        self.git('add', name)
        self.git('commit', '-qm', name)

    def test_version_lifecycle(self):
        self.commit('books/Main.java', 'original')
        self.assertEqual(release_state('books', 'books-1.0.0', '1.0.0'), 'new')
        self.git('tag', 'books-1.0.0')
        self.assertEqual(release_state('books', 'books-1.0.0', '1.0.0'), 'existing')
        self.commit('books/README.md', 'docs')
        self.assertEqual(release_state('books', 'books-1.0.0', '1.0.0'), 'existing')
        self.commit('gradle/retired-apps.txt', 'video\n')
        self.assertEqual(release_state('books', 'books-1.0.0', '1.0.0'), 'existing')
        self.commit('books/wave/package.json', '{"section":"reading-study"}')
        self.assertEqual(release_state('books', 'books-1.0.0', '1.0.0'), 'existing')
        self.commit('books/wave/icon.png', 'catalog icon')
        self.assertEqual(release_state('books', 'books-1.0.0', '1.0.0'), 'existing')
        self.commit('common/core.java', 'shared change')
        with self.assertRaisesRegex(ValueError, 'require a versionName and versionCode bump'):
            release_state('books', 'books-1.0.0', '1.0.0')
        self.assertEqual(release_state('books', 'books-1.0.1', '1.0.1'), 'new')
        self.git('tag', 'books-1.0.1')
        with self.assertRaisesRegex(ValueError, 'older'):
            release_state('books', 'books-1.0.0', '1.0.0')

    def test_mod_specific_stock_input_does_not_invalidate_other_mods(self):
        self.commit('mods/music/module/module.prop', 'version=1.0.0')
        self.commit('mods/gallery/module/module.prop', 'version=1.0.0')
        self.git('tag', 'music-improved-1.0.0')
        self.git('tag', 'gallery-improved-1.0.0')
        self.commit('mods/firmware/gallery/stock.apk', 'new pinned input')
        self.assertEqual(release_state('mods/music', 'music-improved-1.0.0', '1.0.0'), 'existing')
        with self.assertRaisesRegex(ValueError, 'require a versionName and versionCode bump'):
            release_state('mods/gallery', 'gallery-improved-1.0.0', '1.0.0')
        self.commit('mods/firmware/system/build.prop', 'changed shared input')
        with self.assertRaisesRegex(ValueError, 'require a versionName and versionCode bump'):
            release_state('mods/music', 'music-improved-1.0.0', '1.0.0')

    def test_retired_packages_never_selected(self):
        repo = Path(__file__).resolve().parents[1]
        os.chdir(repo)
        removed = {'hbsa', 'installer', 'launcher', 'musica', 'source', 'tablet', 'updater', 'video'}
        self.assertTrue(removed <= RETIRED)
        self.assertEqual([], [name for name in sorted(removed) if (repo / name).exists()])
        self.assertEqual({'mods/gallery', 'mods/keyboard', 'mods/launcher', 'mods/messages', 'mods/music'},
                         {m['path'] for m in matrix('mod')})
        self.assertTrue((repo / 'mods/sqlite/wave/package.json').is_file())
        self.assertTrue({'books'} <= {m['path'] for m in matrix('apk')})
        self.assertFalse(RETIRED & {m['path'] for m in matrix('apk')})

    def revision(self):
        return subprocess.check_output(['git', 'rev-parse', 'HEAD'], text=True).strip()

    def test_mod_only_and_cumulative_changes(self):
        self.commit('README.md', 'baseline')
        base = self.revision()
        apks = ['books', 'localsend']
        mods = ['mods/messages', 'mods/music']
        self.commit('mods/messages/patch.java', 'first push; not yet built')
        self.commit('mods/messages/SPEC.md', 'second push')
        self.assertEqual(plan(base, apks, mods), (False, False, ['mods/messages']))
        self.commit('books/Main.java', 'unrelated app change')
        self.assertEqual(plan(base, apks, mods), (True, False, ['mods/messages']))
        self.commit('localsend/xp3800.patch', 'LocalSend changes independently')
        self.assertEqual(plan(base, apks, mods), (True, True, ['mods/messages']))

    def test_local_send_only_and_shared_inputs(self):
        self.commit('README.md', 'baseline')
        base = self.revision()
        apks = ['books', 'localsend']
        mods = ['mods/messages', 'mods/music']
        self.commit('localsend/toolchain.sh', 'LocalSend toolchain change')
        self.assertEqual(plan(base, apks, mods), (False, True, []))
        base = self.revision()
        self.commit('common/core/src/main/java/Json.java', 'shared Java library')
        self.assertEqual(plan(base, apks, mods), (True, False, []))
        self.commit('common/ui/src/main/java/com/xp3/common/ui/Card.java', 'shared storage code')
        self.assertEqual(plan(base, apks, mods), (True, True, ['mods/messages']))
        self.commit('mods/tools/package.sh', 'shared packaging tool')
        self.assertEqual(plan(base, apks, mods), (True, True, mods))

    def test_inventory_changes_and_uncertain_baseline(self):
        self.commit('README.md', 'baseline')
        base = self.revision()
        apks = ['books', 'localsend']
        mods = ['mods/music']
        self.commit('gradle/retired-apps.txt', 'video\n')
        self.assertEqual(plan(base, apks, mods), (True, False, []))
        self.assertEqual(plan('', apks, mods), (True, True, mods))
        base = self.revision()
        self.commit('.github/workflows/build-localsend.yml', 'new CI')
        self.assertEqual(plan(base, apks, mods), (True, True, mods))

    def test_master_baseline_ignores_same_sha_and_nonancestor(self):
        self.commit('README.md', 'baseline')
        base = self.revision()
        self.commit('README.md', 'push')
        runs = [{'head_sha': sha, 'event': event} for sha, event in
                [(self.revision(), 'workflow_dispatch'), ('0' * 40, 'push'),
                 (base, 'pull_request'), (base, 'push')]]
        checks = [json.dumps({'workflow_runs': runs}), self.revision()]
        with patch('plan_builds.subprocess.check_output', side_effect=checks):
            self.assertEqual(master_base('test/wave_packages'), base)
        with patch('plan_builds.subprocess.check_output', side_effect=OSError):
            self.assertEqual(master_base('test/wave_packages'), '')

    def test_legacy_archive_must_have_exact_inventory(self):
        directory = Path('apks')
        directory.mkdir()
        inventory = [{'path': 'books'}, {'path': 'localsend'}]
        with patch('packages.matrix', return_value=inventory):
            (directory / 'books.apk').touch()
            with self.assertRaisesRegex(ValueError, 'missing.*localsend.apk'):
                check_apk_inventory(directory)
            (directory / 'localsend.apk').touch()
            check_apk_inventory(directory)
            (directory / 'video.apk').touch()
            with self.assertRaisesRegex(ValueError, 'unexpected.*video.apk'):
                check_apk_inventory(directory)

    def test_reject_corrupt_localsend_asset_before_reuse(self):
        out = Path('apks/localsend.apk')
        original = Path('original.apk')
        original.write_bytes(b'original bytes')
        info = {'isDraft': False, 'assets': [{'name': 'localsend-1.2.3.apk',
                'size': original.stat().st_size, 'digest': 'sha256:' + sha256(original)}]}

        def download(args, **kwargs):
            Path(args[-1], args[-3]).write_bytes(b'corrupted APK!')

        with patch('reuse_localsend.expected_identity', return_value=('test.id', '1.2.3', 4)), \
             patch('reuse_localsend.release_state', return_value='existing'), \
             patch('reuse_localsend.subprocess.check_output', return_value=json.dumps(info)), \
             patch('reuse_localsend.subprocess.run', side_effect=download), \
             patch('reuse_localsend.verify') as verify:
            with self.assertRaisesRegex(ValueError, 'release asset digest'):
                reuse(out)
        self.assertFalse(out.exists())
        verify.assert_not_called()

    def test_generated_credentials(self):
        file = Path('book/build/generated/bundled/pkg/Bundled.java')
        file.parent.mkdir(parents=True)
        file.write_text('public static final String TOKEN = "";\npublic static final long EXPIRY = 0L;\n')
        check_bundled('.')
        file.write_text('public static final String TOKEN = "example-not-real";\n')
        with self.assertRaisesRegex(ValueError, 'nonempty bundled constant'):
            check_bundled('.')

    def test_module_binary_identity(self):
        asset = Path('test.zip')
        with zipfile.ZipFile(asset, 'w') as z:
            z.writestr('module.prop', 'id=music_improved\nversion=1.2.3\nversionCode=99\n')
        self.assertEqual(identity(asset, None), ('music_improved', '1.2.3', 99))


if __name__ == '__main__':
    unittest.main()
