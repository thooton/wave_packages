# Messages Improved

Systemless improvements to the stock Messages app, TelephonyProvider and ContactsProvider
on the Sonim XP3800 (Android 8.1). This build is SMS/MMS-only; the original Argon checkout
retains the custom RCS work.

* How to work in this repo (build, deploy, constraints): [AGENTS.md](AGENTS.md)
* Where things are in the stock code: [docs/code-map.md](docs/code-map.md)
* How to test on the phone (no SIM needed): [docs/testing.md](docs/testing.md)
* Project status and open ends: [docs/HANDOFF.md](docs/HANDOFF.md)

What it changes (the UI stays as it is):

* **Apple (iMessage) bridge support** through [imsg-server](https://github.com/soupskin-b2/imsg-server):
  pair with a one-time code in Settings > Advanced settings > Apple (iMessage) settings, after
  which the phone registers its own number. Low-power dynamic keepalive and a compose box hint
  (`Type SMS message` / `Type MMS message` / `Type iMessage`). Photos, videos and voice messages
  both ways (full size on Save attachment), downloading other files (PDFs, zips, ...) on demand, tapback badges and sending tapbacks, edits, unsends,
  inline-reply quotes and group change notices:
  [imessage](docs/fixes/imessage/README.md)
* **SMS spam inbox**: Menu > Spam silently separates new texts from numbers you add in
  Spam settings. No third-party numbers are bundled. [Details](docs/fixes/spam/README.md)
* **Group MMS appears once, in the right conversation** (no 1:1 "Downloading..." first):
  [mms-receive-placeholder](docs/fixes/mms-receive-placeholder/README.md),
  [self-number](docs/fixes/self-number/README.md)
* **MMS group replies show the reply text** (not "Replied to a message" and a slideshow):
  [mms-replies](docs/fixes/mms-replies/README.md)
* **Exceptionally long messages stay whole and smooth**, shown inline like any other message:
  [long-message](docs/fixes/long-message/README.md)
* **No 10-recipient cap**: [recipient-limit](docs/fixes/recipient-limit/README.md)
* **Receipt policy** (send delivery receipts, never request any, no read receipts):
  [receipts](docs/fixes/receipts/README.md), [mms-ack](docs/fixes/mms-ack/README.md)
* **Inbox search results as you type** instead of seconds per letter, with the same results:
  [search](docs/fixes/performance/search.md)
* **Smoother keypad scrolling in long conversations** (fewer janky frames, same links and
  bubble grouping): [scroll](docs/fixes/performance/scroll.md)
* **Less memory after closing conversations** (closed screens are freed once the inbox is idle):
  [close memory](docs/fixes/performance/close-memory.md)
* **Faster receiving**, MMS notifications especially, and a faster cold inbox:
  [receive latency and inbox launch](docs/fixes/performance/README.md),
  [receive-time UI refreshes](docs/fixes/receive-refresh/README.md)
* Crash fixes: [mms-no-subscription](docs/fixes/mms-no-subscription/README.md),
  [invisible unread SMS / stuck Missed Events (orphaned threads)](docs/fixes/sms-orphaned-threads/README.md)

Build and test with `tools/setup.sh`, `tools/build.sh`, `tools/test.sh`. `tools/deploy.sh`
installs the stock-signed APK ([shared requirements](../AGENTS.md)).
