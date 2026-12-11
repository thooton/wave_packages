# Inbox search: letter-by-letter results

## Symptom

In the inbox, Menu > Search (`SearchConversationActivity`) took seconds per typed letter
before the result list changed: a common first letter took over 15 s on the shared XP3800
(about 160 contacts, 245 threads, 11.6k SMS, 1.9k MMS), and even a letter matching no contact
took about 0.7 s.

## What each letter did (stock)

For every text change the screen runs, off the main thread:

1. `MessageUtils.getAddressByName`: a Contacts `Data` query for names containing the text,
   then **one `Phone` query per matching contact**. ContactsProvider's general Data query
   costs ~0.15 s each on the phone (view joins and usage-stat aggregation), so a letter
   matching 100 contacts spent ~16 s here.
2. `content://mms-sms/search-message` (`MmsSmsProvider.getSearchMessages`), with the matched
   numbers when there are any (`search_mode=1`):
   * `getThreadIdByAddress`: per number, a `canonical_addresses` scan with
     `PHONE_NUMBERS_EQUAL`, then per address id a `threads` scan with four `LIKE`s
     (seconds for 100 numbers).
   * `getConversationQueryString`: a `LIKE` search over SMS (threads, then
     `threadIdDateIndex`) and over MMS joined as every "To" address times every text part,
     so each MMS text and subject is matched once per recipient. ~0.5 s per letter, about two
     thirds in the MMS half. **Not changed** (see "Not shipped").

## Changes (same results, same order)

* `ui/WaveSearch.addressByName` (hook `PERF(search)` in `SearchConversationActivity$QueryAddressTask$1`):
  the same name query, then one `Phone` query for all matching raw contacts
  (`raw_contact_id IN (...)`, 500 per query), and the stock string rebuilt contact by contact
  (each contact's nonempty numbers joined by `,`; contacts joined by `,` once the string is
  nonempty, so empty entries fall where stock puts them). The provider only uses the set of
  comma-separated entries, so the order of numbers inside a contact doesn't matter.
* `WaveSearchQuery` / `WaveSearchIds` (hook `PERF(search)` at the `search-message` case of
  `MmsSmsProvider.query`, bridges `ws_*`): the contact lookup reads `canonical_addresses` once
  per 100 numbers (the lowest matching `_id` per number, which is the first row of stock's
  rowid-order scan; e-mails lower-cased and matched exactly, as in stock) and `threads` once,
  applying stock's four `recipient_ids` tests in Java. It builds the same thread id string and
  then runs stock's own `getConversationQueryString` SQL with stock's escaped pattern, so the
  rows are stock's.
* Any exception in the new lookup falls back to stock's `getSearchMessages` (which then fails
  or answers as stock). `debug.wave.search.stock=1` switches both the app and the provider back
  to stock (A/B on one build); it resets on reboot.
* `log.tag.WaveSearch=DEBUG` (read when the process starts) logs `typed`, `contacts ms`,
  `provider ms` and `results ms` (text change to the result list's next pre-draw) with counts
  only, never the text, names or numbers.

No schema, index, layout, resource or manifest changes.

## How it was measured

On the shared XP3800 (firmware 11.20.00, its own contacts and messages), screen on:

* `tools/testing/search_typing.py [--rounds 6] WORD...`: opens Search, types each word a
  letter at a time and records `results ms` per letter, alternating stock and new code
  (`debug.wave.search.stock`) each round on the same build and data.
* `SearchBench [b]<runs> <text>...` (root `app_process`, `smsinject.dex` from
  `tools/testing/push.sh`): replays the screen's contact lookup (stock, or `b` batched) and the
  provider query through the live providers; prints medians and a SHA-1 digest of every result
  row and column, and whether the batched lookup gives the same set of numbers. Run on the
  installed release (baseline) and on the new build with `debug.wave.search.stock` 1 and 0.
* `tools/testing/search_ids_test.py` (host, in `tools/test.sh`): the batched canonical-id and
  thread-id lookup against stock's per-number SQL on random and adversarial tables.

## Results

Same phone and data, 1.9.22 plus this change, freshly booted and speed-compiled, screen on,
`debug.wave.search.stock` alternated each round (`search_typing.py --rounds 6 a hello 555 zq`,
lower is better; median (min..max), n runs; rows were the same in both modes for every letter):

| letter typed (contacts matching) | stock ms | new ms |
|---|---|---|
| `a` (101 contacts) | 16559 (16504..16893) n=6 | 1013 (917..1063) n=6 |
| `h` of hello | 4722 (4693..4767) n=5 | 981 (944..1021) n=5 |
| `5` of 555 | 4347 (4316..4443) n=4 | 974 (888..1203) n=6 |
| `z` of zq | 6275 (1522..6413) n=3 | 795 (771..814) n=3 |
| later letters (few or no contacts) | 739-1483 | 737-933 (same within noise for no contacts) |
| all letters: median / p90 / max | 1102 / 16521 / 16893, n=49 | 888 / 1004 / 1203, n=55 |

New code, `a` (WaveSearch markers): contacts 345 ms, provider 475 ms, result list drawn at 985 ms.

`SearchBench` (3 runs per text, replayed from a root process, so its absolute stock numbers
differ from the app's; use it for the split and the digests): batched contacts 0.16-0.37 s for
every text (stock 0.16-16 s); provider for `a` with 101 numbers 11.9 s stock vs 0.84 s new, for
`jo` 1.08 vs 0.76 s, unchanged (0.6 s) when no contact matches. Every result digest (all rows,
all columns, in order) was identical between the installed 1.9.22, this build with
`debug.wave.search.stock=1` and this build's new code, for `a jo hello 555 the zqxj`, and the
batched lookup gave the same set of numbers for all 8 texts (also `%` and `_`, 159 contacts).
Opening a result opened the conversation; no FATAL, ANR or crash-buffer entries.

## Not shipped: rewriting the search SQL

A rewrite of `getConversationQueryString` that matched each MMS text once per message (instead
of once per recipient) and named the row SQLite picks for each thread's bare columns ran ~0.1-0.17 s
faster per letter (0.50 -> 0.38 s on a copy of the phone's database, with its SQLite 3.19.4). It
returned the same number of rows and was identical on newer host SQLite, but on the phone 30 of
36 digests differed: SQLite 3.19.4 fills the bare `date`/snippet columns from a different row of
each group than the rewrite named. The stock row choice there depends on SQLite's internals, so
it was dropped; the stock SQL is kept as is.
