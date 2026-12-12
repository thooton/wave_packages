# SMS spam inbox

**Menu → Spam → Settings** takes one numeric SMS sender per line, as it appears
in Messages. The filter is on by default, but an empty list does nothing.
Spaces and ordinary number punctuation are ignored; `+`, leading zeroes, and
all digits must otherwise match. No suffix, prefix, contact, or country-code
inference is used. Turning the filter off does not move or delete old Spam.
Carrier MMS, iMessage, and Phone's separate Blocked numbers list are unchanged.

## Data provenance: no bundled data

As of 2026-12-12, no source assessed provided a current, sufficiently verified
SMS-sender list with terms granting public redistribution of the data itself.
The application ships no list, never downloads one, and never uploads numbers
or messages. It uses only numbers entered locally by the user. Synthetic
numbers under `tools/testing` are not used by the application or the release.

| Source | Why it is not bundled |
| --- | --- |
| [FCC 23-21, paragraphs 13–16](https://docs.fcc.gov/public/attachments/FCC-23-21A1.pdf) | Defines reasonable do-not-originate lists for carrier SMS/MMS blocking (including numbers whose subscribers say they do not send texts). The public order is not a downloadable, maintained list of such sender numbers. A voice DNO list is not necessarily the same as a text DNO list. |
| [FTC Do Not Call reported calls](https://www.ftc.gov/developer/api/v0/endpoints/do-not-call-dnc-reported-calls-data-api) | Call complaints, not verified SMS originators. A number reported for a voice call could have been spoofed; complaint frequency does not fix attribution. The consumer Do Not Call registry is also not a list of spam senders. |
| [UCI SMS Spam Collection](https://archive.ics.uci.edu/dataset/228/sms+spam+collection), [SpamDam](https://huggingface.co/datasets/ChaseLabs/SpamDam) | Labeled message text, not validated sending numbers. UCI explicitly allows sharing under CC BY 4.0, but a phone number in the body may not be the sender. |
| [PhoneBlock](https://phoneblock.net/phoneblock/usage), [Nomorobo](https://www.nomorobo.com/terms) | PhoneBlock is a call list; its source-code license and website-content license do not establish rights to republish its list. Nomorobo's API terms bar redistribution absent express permission in the statement of work. |

For a future bundle, require a pinned snapshot and dated provenance, license
or written redistribution permission for the **records**, SMS-specific sender
attribution (not bodies, callbacks or voice-only claims), and a review for
stale, reassigned, spoofed or shared sender IDs. Define how to retire outdated
records before shipping. No such third-party data is used as a test fixture.

## Receive path

The hook runs on the existing SMS receive worker after the iMessage registration
SMS hook but before the stock storage decision (phone or SIM), flash SMS popup,
TelephonyProvider, or any stock notification. One rule snapshot is used per
assembled delivery. The disabled/empty-list paths and list misses never open the
quarantine database. Rules load once per process, with a sorted in-memory index
and binary search; no provider lookup or per-message table scan is needed.

Matches write once to an app-private SQLite database before returning early
from stock receive. A failing insert falls back to stock delivery. There is no
change to provider indexes, inbox/search queries, receive refresh batching, or
inline conversation rendering. The Spam dialog loads pages of 25 previews and
fetches the full assembled body on demand, off the UI thread. Reopen Spam to
refresh the newest page. Existing normal threads are not moved or hidden.

## Verification

`tools/test.sh` checks the shipped smali branch ordering and menu entry points,
as well as the existing receive-batch and long-message regressions. The module
build checks stock signing and dex links. From `mods/messages`, run on a
**disposable** Android 8.1/API 27 emulator, not a handset:

```sh
ANDROID_HOME=/path/to/sdk tools/testing/spam_emulator.sh
ANDROID_HOME=/path/to/sdk tools/testing/spam_emulator.sh benchmark
```

The regression installs a separate fixture APK using the production Spam Java,
real decoded 3GPP PDUs, SQLite, and Android's notification service. It tests
empty/on/off, unlisted and mixed senders, multipart body, paging and deletion,
notification counts, separation, and fail-open behavior on an aborted insert.
The fixture's stock-path stand-in is a separate database and one notification,
not the shipping BMms notification pipeline. The smali regression verifies the
shipped early-return branch before the real stock storage/notification paths.
The keypad UI was checked at 240×320 mdpi on the same x86 AVD.

The exact Messages baseline source is `cdb30225` (1.9.34). A stock system APK
cannot be installed as a regular app on the AVD; even an emulator-only
re-sign of the baseline crashes at `ConversationList` construction without the
Sonim Suntek RCS class `GroupChatManagerReceiver`. No XP3800 was enrolled.
Consequently, the benchmark isolates the extra receive-path work on API 27; it
is **not** an end-to-end BMms/XP3800 latency or app startup comparison.

### Warm receive-path A/B

Software-emulated x86 AOSP API 27, 2 guest CPUs and 1 GiB RAM. Seeded 20,000
normal rows across 1,200 synthetic threads, 2,000 Spam rows, and 250 list
entries (reserved fictional numbers). Reused predecoded short SMS PDUs from 70
unlisted senders. Timed the receive gate plus a fixture SQLite insert using
`elapsedRealtimeNanos`, with notifications disabled for timing. Interleaved six
300-message batches per arm in rotating order after warmup. The same fixture
with the gate bypassed represents the baseline's absence of filtering; it is
not a measurement of the baseline APK. The matched arm uses the private Spam
insert instead of the normal fixture insert.

| Path | Samples | Median | p95 |
| --- | ---: | ---: | ---: |
| Baseline control (no hook) | 1,800 | 2.458 ms | 5.729 ms |
| Filtering on, list miss | 1,800 | 2.509 ms | 6.189 ms |
| Filtering off | 1,800 | 2.395 ms | 5.196 ms |
| Filtering on, quarantine write | 300 | 2.899 ms | 6.005 ms |

Enabled misses added 0.051 ms at the median and 0.460 ms at p95 in this run.
The off-arm timing below control is measurement variation, not a speedup.
Cold rule I/O, radio/broadcast time, stock provider/notification work, frame
latency and real XP3800 performance are not measured by this fixture.
