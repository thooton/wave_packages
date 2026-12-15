# Messages Improved behavior

This supplements the stock Messages behavior and the features listed in [README.md](README.md).

## Saving attachments

- Save attachment, Save all and Download file write to `SD card/Download` only. The first save to a card asks for the whole-card Android grant, then continues when the grant is kept. A missing card, a refused grant or a failed write never saves to the phone's own shared storage.
- iMessage exports the original when available; carrier MMS and an offline iMessage preview are copied from their local parts. Successful saves are media-scanned. Duplicate names are numbered and incomplete documents are removed if the write fails.
- The optional stock locale template mirrors write to `SD card/Templates` only when card access has already been granted. Message storage and app-private state are unchanged; legacy phone template copies can still be read.

## Exceptionally long messages

- A message is shown whole in its bubble in the conversation however long it is, like any other message: no preview, truncation, separate reader or pages. The bubble keeps its normal color and rounded shape from the first line to the last.
- Opening, scrolling and moving the selection through a conversation with such a message stay as smooth as with ordinary messages; a new message arriving in it does not stall the conversation.
- Links in it work as in other messages (OK lists them). The first time the conversation shows such a message after the app starts, its links may appear a moment after its text.
- Copy text copies the whole message. Forward opens the ordinary composer, with its existing compose-length limit.

## MMS and iMessage network routing

- Stock MMS continues to use the carrier MMS network during a transaction and can keep the network available briefly for the next transaction.
- When an MMS request finishes or loses its network, it must not leave the Messages process bound to that MMS network. New iMessage connections, including the manual Reconnect action, can then use the system's Internet connection without restarting the app.
- Releasing one MMS request or receiving a delayed loss for an old network must not remove a different request's current binding.

## Blocked numbers

- Messages, reactions, edits, unsends, and group notices from numbers on the Phone app’s Blocked numbers list are ignored. A blocked group member does not prevent messages from unblocked members from arriving.
- Changes to the blocked list apply without restarting Messages and do not alter existing messages or restore discarded ones. Email-based iMessage senders and sent messages synced from the user’s own Apple devices are unchanged.

## Inbox search

- Menu > Search lists the same conversations, in the same order and with the same dates and snippets, as stock Messages for the typed text: conversations with a contact whose name contains it, and conversations whose SMS, MMS text, subject or address contains it, newest first.
- The list follows each typed letter within about a second, also when the letter matches many contacts and messages. Opening a result opens that conversation as before.

## Incoming messages

- The inbox and the open conversation reflect incoming messages without rebuilding the list for each overlapping notification from the message database. Returning to either screen refreshes changes made while it was stopped.
- The existing delivery, unread and seen state, notification sound, and popup behavior are unchanged, including when the receiving conversation is already open.

## Composer

- Contact suggestions in the To field start updating after a short typing pause. Clearing the field does not wait for that pause.

## Send feedback

- An ordinary successful SMS or MMS send is reflected in the conversation without a separate success toast.
- Send failures, retry warnings, and user-enabled delivery reports are unchanged.

## Inbox love previews

- When the latest inbox activity is an active iMessage love, the summary says `Loved "The message"` in a one-to-one chat, `Contact loved "The message"` in a group chat, and `You loved "The message"` for your own reaction.
- The preview quotes the message that was loved, even when it isn't the newest message. A new message, a later active non-love reaction, or removing or replacing the only love restores the usual summary. Inbox order, drafts and unread state stay unchanged.
- Returning to the inbox shows previously loaded love previews right away, without flashing the usual summary. A cold inbox shows the usual summary until its first preview load; preview refreshes wait for the inbox to settle and do not hold up opening a conversation.

## Reaction notifications

- When someone else reacts to one of your iMessages (for example a love), the reaction notifies like an incoming text message from that person in that conversation: the stock Messages notification with its usual icon, title, sound, popup alert and reply action, reading `Loved “The message”` (`Loved your message` when the message has no text). Messages never posts a separate reaction notification with its own (smiley) status bar icon.
- Several unseen messages and reactions are combined like several unseen texts. Opening the conversation, opening the inbox, or dismissing the notification clears the reaction as it does a text; reading the conversation when the reaction arrives only plays the in-conversation sound. Taking the reaction back removes it from the notification without a sound.
- Reactions to other people's messages, your own reactions, and reactions from blocked numbers do not notify. The stock Notifications setting applies.

## Sending attachments

- In an iMessage conversation, attaching an existing photo, video, or audio file uses the phone's 30 MiB total iMessage attachment budget, not the carrier MMS limit or its image resizing. Photos chosen from the picker or returned by the camera keep the composer’s route when the attachment is added in the background. Unsupported formats still show an error. Above the iMessage budget, Messages explains the limit instead of switching to MMS.
- A media attachment selected for iMessage stays iMessage-only, including after saving a draft, changing recipients, a connection loss or restarting Messages. If it cannot be sent via iMessage, the composer keeps it or the conversation shows a failed send. Neither automatic retry nor retrying the failed message sends it by carrier. Delete the attachment or start a new MMS to choose the carrier instead.
- Ordinary carrier attachments still use the stock carrier size limit, resizing and send flow. Text-only fallback is unchanged.

## Modern messaging settings and setup

- Settings and the connection notification show `iMessage: <state>; RCS: <state>`. States are `Not configured`, `Disabled`, `Offline`, `Connected` and `Error`. A connected service adds `(keepalive 4m)` when its current interval is known. Services using the bridge share its interval; Direct iMessage can report its APNs interval. Direct RCS sleep polling is not reported as a keepalive.
- Both mode pickers offer `Off`, `Direct (no bridge)` and `Via bridge server`. Picking a mode changes the setting without opening setup. `Set up RCS` and `Set up iMessage` are disabled when their mode is Off or when bridge mode is selected but no bridge is paired. Direct iMessage requires a validation relay; its `Validation relay` dialog has a server and an optional code.
- If iMessage or RCS setup fails, `View full logs` opens a scrollable, selectable trail with the device/app header, setup steps, connection status, full error details and cleanup result. Back returns to the same failure screen. Logs omit tokens, phone numbers and SIM identifiers, and are bounded.
- Setup screens keep the display bright and prevent the screen timeout until they close, so an idle setup keeps progressing in view.
- The only way to pair is through the `Bridge server` section (`Pair with bridge server`, or `Pair again` when already paired). The single page has `Server` (`mm.example.com`), `Pairing code` (`6-digit code (mm-server pair)`), `Pair` and `Cancel`. A failure leaves the form open with an error. Success returns to the same settings list without changing modes or starting initial iMessage registration.
- `Set up iMessage` appears only until iMessage is configured, then starts registration separately and shows `Setting up iMessage` with an Apple icon and a connection, registration and verification checklist. `iMessage is ready` shows only `Done`. Existing registrations continue renewing without opening setup.
- `Set up RCS` is the only entry point to RCS setup. RCS status only opens details; it does not open setup. A successful setup shows `RCS is ready`, the phone number if known and `Done`.
- The bridge server is mm-server (Modern Messages, formerly imsg-server). Updates from before the rename keep the server pairing, Direct mode setup, cached attachments and messages still waiting to be stored: their files move to the new names the first time they are used.

## Sending with iMessage and RCS

- Send with iMessage and Send with RCS are separate switches; turning one off stops sending over that service only, and incoming messages from both still arrive. With both off every message goes by SMS/MMS. Before the switches were split, a single switch covered both, so an RCS setting that was never changed follows it.
- A contact on both services gets iMessage. RCS is used when the contact isn't on iMessage, when Send with iMessage is off, when an iMessage send is turned down because the contact isn't on iMessage, or when iMessage isn't connected or fails while the contact is known on RCS. A contact not yet known on either is tried over iMessage first, then RCS, then SMS/MMS (Send as SMS); once known, the next message goes straight to the service that takes it.
- What the phone knows about a contact's iMessage and RCS is kept separately, so learning one never changes the other. An RCS message from a contact marks them as on RCS; any other bridge message, as on iMessage.
- Groups keep their own service: a group that is on RCS sends only while Send with RCS is on, an iMessage group only while Send with iMessage is on; otherwise it goes by MMS.
- Looking up whether a contact is on iMessage or RCS asks only the services a send could use (switch on and set up), each where it runs: the bridge server for a service in Server mode, the on-device core for one in Direct mode. With Send with iMessage off, contacts' numbers aren't sent to Apple. A bridge server too old to say it supports this (it sends `SERVER_FEATURES` on connect) gets the old lookup, which asks every service it has; sending is unaffected.
- Message details show the service a message went by, as `Service: iMessage`, `RCS`, `SMS` or `MMS` under its type. A message still in the outbox, or one that failed, shows none.

## RCS setup

- The privacy notice and progress screens follow `sonim-rcs/mockups/rcs_privacy_notice.html` and `rcs_setup_progress.html`: no app bar, a centered icon and heading, Cancel and Continue in a bottom button bar on the notice, and the six setup steps as a list with a tick for each done step and a turning icon for the current one.
- Back while setup runs asks whether to stop it. Stopping, or a failure, marks the current step as stopped and shows Uninstall Google Play Services as running while Google Play Services is removed; the result then says whether removal succeeded and offers Try again.
- The setup packages (`gsf.apk`, `gms.apk`, `bugle_bootstrap.apk`) come from the first of: files staged on the phone, the paired bridge server, the HTTPS mirror set as RCS bootstrap URL, then the public `rcs-bootstrap` release of thooton/modern-messages on GitHub. Each must match its pinned SHA-256, whichever source served it.

## MMS group replies

- When someone replies to one message of an MMS group from a phone that sends the reply as a header slide ("Replied to a message:", "Alex replied to a message:", `Replied to “The message”`) followed by the reply, the conversation shows the reply text directly in the bubble, without opening the slideshow.
- When the header quotes the replied-to message, the quote appears above the reply like an inline reply. Otherwise a small `↩ Replied to a message` marker appears above it. The marker and the edge of the quote card line up with the body or caption inset, with no extra gap before the reply text. A text-only reply is an ordinary text bubble; a photo reply keeps its photo and shows the reply text as its caption.
- The inbox line and the new-message notification show `↩ ` and the reply text instead of "SlideShow" or the header (`↩ Picture` for a reply that is only a photo). The notification doesn't label a reply "Slideshow"; a photo reply with text is labelled as a picture.
- Ordinary slideshows, photo messages and text MMS, including ones whose text merely mentions replying, are unchanged. A message that is only the header stays as it is.

## SMS spam

- Menu > Spam shows a separate inbox for carrier SMS from numbers in the user's
  Spam settings. The filter defaults to on, but no numbers are bundled. Enter
  one number per line as received, including a leading `+` when present. Digits
  must match the whole number, not just its suffix.
- With filtering on, listed SMS goes to Spam without the regular inbox, unread
  badge, popup, sound, or notification. Normal SMS keeps the existing receive
  path. Turning the filter off resumes regular receipt for those senders and
  stops new arrivals in Spam; existing spam remains readable and deletable.
- The whole assembled SMS is readable from Spam. Normal inbox search, receive
  batching, and inline long messages are unchanged. MMS and iMessage do not
  use this filter, and Phone's Blocked numbers list is separate.
