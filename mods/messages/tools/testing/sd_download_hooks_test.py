#!/usr/bin/env python3
"""Guard all stock export entry points against reverting to their old File-based saves."""
from pathlib import Path
import re

root = Path(__file__).resolve().parents[2] / 'apps' / 'BMms'
ui = root / 'apktool/smali/com/android/mms/ui'


def method(filename, signature):
    return re.search(r'^\.method [^\n]* ' + re.escape(signature) + r'\n(.*?)^\.end method',
                     (ui / f'{filename}.smali').read_text(), re.M | re.S).group(1)


for activity, signature, hook in [
    ('ComposeMessageActivity', 'saveAttachment()V', 'saveMessageId'),
    ('BaseAttachmentViewActivity', 'saveAllAttachment()V', 'saveSlides'),
    ('BaseAttachmentViewActivity', 'saveAttachment()V', 'saveSlide'),
    ('SlideListItemView$ViewAttachmentListener', 'save()V', 'saveFromViewer'),
    ('PlayVideoOrPicActivity', 'onOptionsItemSelected(Landroid/view/MenuItem;)Z', 'saveFromViewer'),
]:
    impl = method(activity, signature)
    assert f'WaveIMessageSave;->{hook}(' in impl, activity
    assert 'FileOutputStream' not in impl and 'SaveAttachmentTask' not in impl, activity

assert not (ui / 'PlayVideoOrPicActivity$SaveAttachmentTask.smali').exists()
print('PASS: stock Messages attachment exports route to the SD card writer')
