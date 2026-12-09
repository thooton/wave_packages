# Gallery Improved

Follow [the shared mod rules](../AGENTS.md). This mod decodes the single pinned
BorqsGallery APK in `../firmware/gallery/` at build time; do not commit its
regenerated smali tree. `tools/patch_surface.py` checks and changes only the
shared Gallery surface setup. Leave the stock renderer, resources, manifest,
signer and photo picker intent handling alone.

Run `tools/setup.sh`, then `tools/test.sh`, `tools/build.sh` and
`tools/package.sh`. The Magisk guard checks the device, API, package path and
SHA-256 against `../firmware/gallery/stock.sha256`. Wave's separate firmware
list records builds tested on hardware, not an install allowlist. When making
a change, bump both versions in `module/module.prop` and follow the parent
repository's release instructions.

The physical test plan is in [the investigation notes](../docs/gallery-rendering.md).
Do not claim an emulator verifies the XP3800 driver. Reserve the lab handset
first, use synthetic media, and remove the test module and fixtures afterward.
