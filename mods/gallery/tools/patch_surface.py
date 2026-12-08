#!/usr/bin/env python3
"""Keep the GLES 1 renderer and stencil policy, but use a 32-bit window."""
import sys
from pathlib import Path

UI = Path('smali/com/android/gallery3d/ui')
CONFIG = Path('GalleryEGLConfigChooser.smali')
ROOT = Path('GLRootView.smali')
RGB565 = '''        0x3024
        0x5
        0x3023
        0x6
        0x3022
        0x5
        0x3021
        0x0
        0x3038'''
RGBA8888 = '''        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3038'''

# eglChooseConfig treats the color entries as minima. The OEM chooser
# skipped 8-bit red while finding a stencil config. Instead prefer the
# requested 8-bit red and keep the existing stencil search and fallback.
SKIP_EIGHT_BIT = '''    aget v6, v4, v3

    const/16 v7, 0x8

    if-ne v6, v7, :cond_1'''
HOLDER = '''    const/4 v1, 0x4

    invoke-interface {v0, v1}, Landroid/view/SurfaceHolder;->setFormat(I)V'''


def replace_once(text, old, new):
    if text.count(old) != 1:
        raise ValueError('expected exactly one stock rendering instruction block')
    return text.replace(old, new, 1)


def patch(decoded):
    chooser, root = (decoded / UI / name for name in (CONFIG, ROOT))
    config = replace_once(chooser.read_text(), RGB565, RGBA8888)
    config = replace_once(config, SKIP_EIGHT_BIT, SKIP_EIGHT_BIT.replace('if-ne', 'if-eq'))
    # PixelFormat.RGBA_8888, matching the EGL config above, before rendering.
    view = replace_once(root.read_text(), HOLDER, HOLDER.replace('0x4', '0x1'))
    chooser.write_text(config)
    root.write_text(view)


if __name__ == '__main__':
    try:
        patch(Path(sys.argv[1]))
    except (OSError, ValueError) as error:
        sys.exit(f'Cannot patch the pinned Gallery: {error}')
