#!/usr/bin/env python3
"""Embed the pinned stock APK checksum in the Magisk install guard."""
import re
import sys
from pathlib import Path

pin = Path(sys.argv[1]).read_text()
match = re.fullmatch(r'([0-9a-f]{64})  BorqsGallery\.apk\n?', pin)
if not match:
    sys.exit('Invalid stock Gallery checksum file')
template = Path(__file__).resolve().parents[1] / 'module/customize.sh'
print(template.read_text().replace('@STOCK_SHA256@', match[1]), end='')
