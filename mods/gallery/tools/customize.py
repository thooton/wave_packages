#!/usr/bin/env python3
"""Generate the Magisk install guard from the Wave compatibility metadata."""
import json
import shlex
import sys
from pathlib import Path

metadata = json.loads(Path(sys.argv[1]).read_text())
(fingerprint,) = metadata['requires']['firmware']
print(f'''[ "$(getprop ro.build.fingerprint)" = {shlex.quote(fingerprint)} ] || \\
    abort "! Gallery Improved requires the supported XP3800 firmware"
set_perm_recursive "$MODPATH/system" 0 0 0755 0644 u:object_r:system_file:s0
set_perm "$MODPATH/service.sh" 0 0 0755''')
