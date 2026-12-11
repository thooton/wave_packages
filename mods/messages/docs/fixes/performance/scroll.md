# Scrolling a long conversation (keypad): measurements and fixes

## Symptom
Holding the keypad UP key in a long conversation moves the selection row by row; every row that
comes into view is built on the main thread inside the key event (`ListView.arrowScroll`), so a
slow row bind shows as late key handling and janky frames.

## How it was measured
Everything on the XP3800, screen on, nothing else running, same boot for both arms.

* Fixture: `tools/testing/scroll_fixture.sh create` (`ScrollFixture.java`): 400 messages with
  +15558886006, SMS both ways, a text MMS every 9th, a photo MMS every 40th, bodies 1-4 lines or a
  paragraph, a fifth with an extra (times, amounts, a link, a number). Every body starts with a tag
  `sf0000`... so order can be checked; `delete` only removes the thread when every message in it
  is ours.
* `tools/testing/scroll_bench.py --thread T --mode hold|press [--cold] --arms new,stock
  --check-order +15558886006`: open the thread like the inbox does, reset `gfxinfo`, inject 100 x
  DPAD_UP (held key: a repeat every 50 ms or as soon as the previous key was handled, like
  InputDispatcher) then 100 x DPAD_DOWN; `press` = 40 separate presses every 250 ms; `--cold`
  force-stops Messages first. Per key: inject -> handled (`KeyScroll`, WAIT_FOR_FINISH); frames
  from `gfxinfo framestats`; gfxinfo's janky share. Arms alternate ABBA in one boot through
  `debug.wave.scroll.stock` (`1` = the stock code). Checks: visible tags consecutive in database
  order, the same selected row after the down pass, the same layout (every Messages view's id,
  class and bounds, so bubble grouping) in both arms, no FATAL/ANR.
* `tools/testing/scroll_trace.sh`: ART sampling trace of a held key (profile below).
* `tools/testing/link_check.sh`: links compared with stock Linkify on the phone (below).

Metrics: `scroll_key_handle_ms` (median of run medians, up pass = rows being built; lower is
better), `scroll_frame_ms_p90`, `scroll_janky_pct`.

## Findings (sampling trace, 100 held keys up, released 1.9.24)
Most of a key's time is building the new row. Within the row bind:
* Linkify's phone-number pass, for bodies the existing `WaveComposePerf.linkMask` lets through
  (5+ digits or any non-ASCII), about half: `TelephonyManager.getSimCountryIso()` first resolves
  the default subscription and its phone slot over binder (two ISub calls), then
  `PhoneNumberUtil.findNumbers` runs.
* Bubble grouping (`MessageItem.canClusterWithMessage`), about 16%: `isSameSub` calls
  `SubscriptionManager.getDefaultSubscriptionId()` (binder) for messages stored with sub_id -1,
  twice per new row, before the cheap box and date checks.
* Text measuring and layout: inherent.

## Fixes (`apps/BMms/java/com/android/mms/ui/WaveScroll.java`, hooks marked `PERF(scroll)`)
1. **Phone pass without telephony** (`WaveComposePerf.RowTextView.setText`): before Linkify runs,
   `WaveScroll.mayLinkPhone(text)` runs Linkify's own finder (`findNumbers(text, region,
   POSSIBLE, Long.MAX_VALUE)`) for every country Linkify could be using, read fresh from
   `gsm.sim.operator.iso-country` (each comma-separated slot entry, upper-cased with Locale.US),
   plus `""`, which is what `getTelephonyProperty` returns for no SIM, an invalid or unknown
   default subscription or a slot past the entries; `""` is only searched when the text has a plus
   sign, since with an invalid region libphonenumber parses nothing else (`checkRegionForParsing`).
   Only when every one finds nothing is `PHONE_NUMBERS` dropped from that text's mask: the pass
   would have added nothing, so the links, `addLinks`' result and with it TextView's
   LinkMovementMethod are the same. Texts that already carry URLSpans keep the pass (Linkify
   removes them). Nothing about subscriptions is cached, so there is nothing to invalidate.
2. **Grouping order** (`MessageItem.smali`, `canClusterWithMessage`): the same three
   side-effect-free checks with `isSameSub` last (date, box, then subscription), so its binder call
   only happens when the others pass. `isSameSub` itself is stock.

An earlier version cached the default subscription and its slot, invalidated by subscription/SIM
broadcasts and `OnSubscriptionsChangedListener`. It was dropped: broadcasts arrive asynchronously
(a stale value between the change and the main thread handling it), a default changed through
Settings has no broadcast, and no SIM or an unknown subscription can't be produced on the shared
test phone to verify it.

## Correctness
* **Links** (`tools/testing/link_check.sh 3000 us gb in de jp br - us,gb zz`, dev build installed,
  2026-12-11): 3479 texts (78 hand-written international, national, short-code, digit-run and
  Unicode cases: Arabic-Indic, Persian, Devanagari, fullwidth and mathematical digits, fullwidth
  plus, Unicode dashes and spaces, CJK/Arabic/Cyrillic text, URLs and e-mails with digits; the 400
  fixture bodies; 3000 random fuzz texts) x masks WEB|EMAIL|PHONE and PHONE, for the phone's own
  state (no SIM: country property empty, default subscription 2147483643, no active
  subscriptions) and the property set to us, gb, in, de, jp, br, empty, `us,gb` and zz:
  **0 differences** in `addLinks`' result or any URLSpan (start, end, URL) in 69,580 comparisons.
  In every case Linkify's phone pass linked a number exactly when `findNumbers` with
  `getSimCountryIso()` found one, and region `""` found nothing in a text without a plus sign.
  The phone pass was skipped for 1235-3455 of the 3479 texts depending on the country.
* **Grouping**: the smali only changes the order of three pure checks (`isSameSub` is
  untouched). On the phone, the layout of every Messages view (ids, classes, bounds) was the same
  in both arms after the up and the down pass of the press bench, and four UI dumps after 100 held
  UP keys (new, new, stock, stock) were byte-identical. The hold bench's layout check differed
  only on its first run, the fixture thread's first open (new arm), which stopped on a different
  row than every later open; `scroll_bench.py` now does one untimed warm-up run first. On this
  phone 3320 of 12,254 SMS and 17 of 1861 MMS are stored with sub_id -1 (the rest 1), so the
  binder call skipped in grouping also happens on real threads.
* Visible rows stayed consecutive in database order; no FATAL or ANR in logcat (bench, cleanup
  and launching the restored release); host tests pass (`tools/testing/scroll_links_test.py` and
  the rest of `tools/test.sh`).

## Results
Same boot, same fixture (thread of 400), dev build with `debug.wave.scroll.stock` alternating
ABBA; 2026-12-11 15:27-15:46 UTC, XP3800 build 3A.0.1-02-8.1.0-11.20.00, no SIM. The 1.9.24
baseline in the ledger (11.0 / 19.2 / 12.4%) predates the composer change; the claims below use
the paired stock arm.

| Metric (up pass, rows being built) | Unit, better | Stock | New | Change |
|---|---|---|---|---|
| `scroll_key_handle_ms` held key, warm (6 runs x 100 keys per arm) | ms, lower | 11.0 (run medians 10-11) | 9.0 (9-12) | -18% |
| held key p90 (median of runs) | ms, lower | 21.0 | 13.0 | -38% |
| `scroll_frame_ms_p90` held key | ms, lower | 17.4 | 14.4 | -17% |
| `scroll_janky_pct` held key | %, lower | 10.7 | 4.8 | -55% |
| `scroll_key_handle_ms` single presses (5 runs x 40 keys) | ms, lower | 11.5 (11-12.5) | 10.0 (9-11) | -13% |
| single presses p90 / janky | ms / %, lower | 22.1 / 12.5 | 17.1 / 7.7 | |
| `scroll_key_handle_ms` held key, cold (4 runs per arm*) | ms, lower | 14.0 (13-14.5) | 12.0 (11-12) | -14% |
| held key cold p90 / janky | ms / %, lower | 26.1 / 17.4 | 18.5 / 9.7 | |

Down pass (rows already built, recycled): median unchanged (9.0 vs 9.0 held), p90 20.1 -> 13.0
and janky 9.2% -> 3.8%. Keys/s stayed at the injection rate (19.9 held, 4.1 presses) in both arms.
The only new-arm run above the stock range is the first one (12 ms), the thread's first open.
\* The cold bench was cut at 8 of 10 runs by the 30-minute lock cap; its numbers are from the
log (no JSON).
