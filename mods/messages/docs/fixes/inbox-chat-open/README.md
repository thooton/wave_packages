# Opening a chat from the inbox

Compared 1.9.11 (`79754c5d`) with 1.9.5 (`5f27dd96`), the last release
before inbox loves. The 1.9.6 row hook started a reaction DB join/sort and
SMS/MMS provider lookups on the first bind of every new cursor, including
read-state changes and going back from a chat. It kept doing that work even
after the inbox stopped being visible. This can compete with the startup,
conversation-history query and row warmup, particularly when opening right
after returning to the inbox. 1.9.9 only stopped redundant redraws. 1.9.10
only skipped the separate notification cleanup task when nothing was pending;
that guard and tapback notification behavior are unchanged. The 1.9.11 SD
card hooks in Compose run on attachment save/download, not on open or bind.

Now the first frame uses the previous preview snapshot. Only a focused inbox
can start a lookup, after 450 ms without a new preview request. A cursor burst
becomes one lookup, with no backlog. The chat launch drops scheduled work
before `startActivity`, and an in-flight worker checks that it is still
current between DB/provider reads and ignores obsolete results. It does not
interrupt a provider call that is already inside Binder. The iMessage data
revision, not the inbox cursor, controls the DB scan; a known revision with
no loves skips work altogether. With loves, a quiet new cursor still validates
targets in the stock provider so deleting an older message clears its preview.
Only changed previews rebind the rows. No changes to history loading, inbox
ordering, read state, badges, notifications or saves.

## Verification

`tools/testing/inbox_love_test.py` runs the actual Java scheduler on a host
JVM with fake Android handlers and synthetic cursors. It covers focus loss
with queued and in-flight work, cursor bursts, cached returns, deleted
targets, reaction replacement/removal and idle cursors with no hearts.

From `wave_packages`, repeat the host workload comparison with:

```sh
ref=$(mktemp -d)
git show 79754c5d:mods/messages/apps/BMms/java/com/android/mms/ui/WaveInboxReactions.java > "$ref/WaveInboxReactions.java"
python3 mods/messages/tools/testing/inbox_love_test.py --reference-source "$ref/WaveInboxReactions.java"
python3 mods/messages/tools/testing/inbox_love_test.py --benchmark
rm -r "$ref"
```

For 12 open/back cycles before the quiet delay elapsed, 1.9.11 ran 12
reaction scans and 24 provider queries; 1.9.12 ran none during those opens.
1.9.5 had no inbox reaction queries by inspection. A separate burst of 20
cursor replacements while staying in the inbox yielded one scan and two
provider queries on the fixed code. These are query counts, not phone or
emulator latency measurements.

On the reserved XP3800, compare repeated d-pad opens of the same chat right
after the inbox first populates and after it settles, both warm and after a
Messages force-stop. Use the `WaveLaunch` first populated conversation
viewport (`history_revealed`) from the compose ActivityManager START;
`Displayed` alone does not mean the history is on screen. Direct thread URI
opens via `tools/testing/conversation_open.sh` are a separate control. Keep
the message history and other installed mods the same across versions.
