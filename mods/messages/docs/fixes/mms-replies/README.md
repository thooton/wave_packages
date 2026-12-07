# MMS group replies shown inline

## Problem

When someone on a smartphone replies to one particular message of an MMS group
chat, the XP3800 showed only "Replied to a message" (or "Alex replied to a
message:") in the conversation. The reply itself was on a later slide, so the
user had to open the MMS and page through the slideshow. The inbox showed
"SlideShow" and the notification showed the header.

## How these replies are encoded

MMS (OMA MMS 1.2) has no header for "this answers message X", and none of the
reports we found describe a machine-readable target. Phones that let you reply
to one message (Google Messages, and iPhones in a group with Android members)
send what the other side would see as text:

- part 1 (slide 1): a readable header such as `Replied to a message:`,
  `Alex replied to a message:`, `Replied to “See you at 6”` or
  `Replied to "See you at 6":`;
- part 2 and later (later slides): the reply. A photo reply has the photo here,
  with or without a caption.

The stock app sets the bubble text from slide 1 only
(`MessageItem$PduLoadedMessageItemCallback.onItemLoaded`), the inbox line from
`Conversation.getAttachmentInfo` ("SlideShow" for more than one slide), and the
notification text from slide 1. So all three showed the header.

The replied-to message can only be identified when the header quotes it. Then
the quote is shown above the reply, like an iMessage inline reply. Otherwise
the bubble shows a small `↩ Replied to a message` marker above the reply. The
replied-to text isn't guessed from older messages.

## Fix

- `ui/WaveMmsReplyText` (pure Java, host tested) recognizes the header in the
  first text part. It accepts an optional sender name, `replied to` / `replying
  to` / `responded to` / `in reply to`, `a/your/the message` (or photo, video,
  ...) or a quoted message text, and an optional colon. The quoted message can
  also be its own part between the header and the reply, or the reply can be on
  the lines under the header in the same part. A sentence like "I replied to
  your message:" or "So she replied to my message" doesn't count: the name must
  look like a contact name (at most five words, no sentence punctuation, not a
  pronoun), and a name on the first line of a longer text needs the colon or a
  quote.
- `ui/WaveMmsReply` applies it:
  - PDU load hook (`# FEAT(mms replies)` at `:cond_7` of `onItemLoaded`): the
    body becomes the reply. A text-only reply is shown as an ordinary text
    bubble (attachment type 0) instead of the slideshow box. A photo reply keeps
    its media and type; the header is dropped from the caption.
  - `WaveTextMms.bind`: the same for a one-part text MMS read from the
    provider's inline text, when the header and reply share that part.
  - `Conversation.getAttachmentInfo` hook: the stored inbox line of a new reply
    is `↩ reply` instead of "SlideShow".
  - `MessagingNotification.addMmsNotificationInfos` hook: the notification text
    is `↩ reply`.
- `WaveMessageUi.onBindRow` draws the quote (the existing `QuoteView`) or the
  reply marker for these rows. For an MMS reply, both use the stock body or
  caption's side insets and let the body's own top padding space the text
  below. The bare marker has no quote-card padding, and a long quote respects
  the stock text bubble's width limit. iMessage quotes keep their own spacing.
- `WaveInboxUi`: rows stored before this version still say "SlideShow" (or the
  header). If the newest MMS of the thread is a reply, the line is replaced with
  `↩ reply` on a worker, keeping the stock unread bold.

Ordinary slideshows, photo messages and text MMS are unchanged: nothing
happens unless the first text part is a reply header. A lone header with
nothing after it is left as stock shows it.

## Tests

`tools/testing/mms_reply_test.py` (run by `tools/test.sh`):

- parser samples: generic, named, quoted (curly and straight, truncated, nested
  quotes), quote in its own part, multi-slide reply, header and reply in one
  part, and photo-only reply;
- ordinary slideshows and sentences that must not be treated as replies;
- the Android glue against fake PDUs and provider rows (text-only reply becomes
  a text bubble, photo reply keeps its media, inbox line, notification text,
  stale rows);
- the three smali hooks are where the code expects them.

## Not verified

- No test handset or captured reply MMS: the header wording comes from user
  reports (Reddit, Apple Community) of what the other side sees. Senders that
  localize the header (for example Spanish) aren't recognized; their replies
  still show as before.
- The XP3800 build, bubbles, inbox and notifications weren't run on the phone.
  The stock app can't run in the AOSP emulator, so the smali hooks were checked
  by the build's dex and link checks and the host tests only. On 2026-12-07 the
  published 1.9.14 zip was installed on the shared lab XP3800 (no SIM) and
  booted, but the phone dropped off `oak adb` before any reply was received.
  The lab phone has no SIM, so a real reply from another phone can't reach it;
  only synthetic messages through the fake MMSC can.

Synthetic check on the lab phone (no SIM, through `oak adb`): run
`fake_mmsc.py` on the host and `tools/testing/phone_mmsc.sh on`, then inject
with `PHONE_MMSC=1 tools/testing/mms_inject.sh` and `"slides"`, for example
`[{"text": "Replied to a message:"}, {"text": "On my way"}]`, the same with
`{"image": true, "text": "Look"}` or a quoted header, and an ordinary
three-slide slideshow. This exercises the real WAP push, download, PDU
storage, bubble, inbox and notification code, but the PDU layout is our guess
at what senders do, not a capture.

On an authorized phone: from a Google Messages phone with RCS off (or in a
group that includes an SMS-only member), reply to a message of an MMS group
with text, then with a photo. Check the bubble, the inbox line and the
notification. Compare a short and a wrapping reply to a plain text message:
the marker should start at the same inset as the reply and leave only the
body's usual padding before it. A quoted reply should keep its quote card
and a photo reply's marker should line up with the caption. Scroll away and
back to check that recycled rows keep the right spacing and don't leave a
blank marker gap on ordinary messages. Send an ordinary multi-slide slideshow
and check it's unchanged.
