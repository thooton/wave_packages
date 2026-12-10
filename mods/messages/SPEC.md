# Messages Improved behavior

This supplements the stock Messages behavior and the features listed in [README.md](README.md).

## Saving attachments

- Save attachment, Save all and Download file write to `SD card/Download` only. The first save to a card asks for the whole-card Android grant, then continues when the grant is kept. A missing card, a refused grant or a failed write never saves to the phone's own shared storage.
- iMessage exports the original when available; carrier MMS and an offline iMessage preview are copied from their local parts. Successful saves are media-scanned. Duplicate names are numbered and incomplete documents are removed if the write fails.
- The optional stock locale template mirrors write to `SD card/Templates` only when card access has already been granted. Message storage and app-private state are unchanged; legacy phone template copies can still be read.

## Exceptionally long messages

- A message whose text would fill more than about 60 lines of a bubble (roughly 1,500 characters, or 60 short lines; fewer at a larger Messages text size) shows its first lines in the bubble, ending with `…` and `Read full message`. Shorter messages look and behave as before. The bubble keeps its normal color and shape, and the conversation scrolls as smoothly as with ordinary messages.
- Pressing OK on such a message opens the whole text full screen, a page at a time, with the page number in the title bar (`2 of 9`). Up and down scroll and continue onto the next or previous page; left and right turn pages; OK lists the links on the page and opens the chosen one; Back returns to the conversation. Ordinary links stay together; an exceptionally long unbroken token can continue onto the next page.
- Copy message text, Forward and select-text still use the whole message. A failed outgoing long message still resends when pressed.

## MMS and iMessage network routing

- Stock MMS continues to use the carrier MMS network during a transaction and can keep the network available briefly for the next transaction.
- When an MMS request finishes or loses its network, it must not leave the Messages process bound to that MMS network. New iMessage connections, including the manual Reconnect action, can then use the system's Internet connection without restarting the app.
- Releasing one MMS request or receiving a delayed loss for an old network must not remove a different request's current binding.

## Blocked numbers

- Messages, reactions, edits, unsends, and group notices from numbers on the Phone app’s Blocked numbers list are ignored. A blocked group member does not prevent messages from unblocked members from arriving.
- Changes to the blocked list apply without restarting Messages and do not alter existing messages or restore discarded ones. Email-based iMessage senders and sent messages synced from the user’s own Apple devices are unchanged.

## Incoming messages

- The inbox and the open conversation reflect incoming messages without rebuilding the list for each overlapping notification from the message database. Returning to either screen refreshes changes made while it was stopped.
- The existing delivery, unread and seen state, notification sound, and popup behavior are unchanged, including when the receiving conversation is already open.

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

- In an iMessage conversation, attaching an existing photo, video, or audio file uses the phone's 30 MiB total iMessage attachment budget, not the carrier MMS limit or its image resizing. Unsupported formats still show an error. Above the iMessage budget, Messages explains the limit instead of switching to MMS.
- A media attachment selected for iMessage stays iMessage-only, including after saving a draft, changing recipients, a connection loss or restarting Messages. If it cannot be sent via iMessage, the composer keeps it or the conversation shows a failed send. Neither automatic retry nor retrying the failed message sends it by carrier. Delete the attachment or start a new MMS to choose the carrier instead.
- Ordinary carrier attachments still use the stock carrier size limit, resizing and send flow. Text-only fallback is unchanged.

## MMS group replies

- When someone replies to one message of an MMS group from a phone that sends the reply as a header slide ("Replied to a message:", "Alex replied to a message:", `Replied to “The message”`) followed by the reply, the conversation shows the reply text directly in the bubble, without opening the slideshow.
- When the header quotes the replied-to message, the quote appears above the reply like an inline reply. Otherwise a small `↩ Replied to a message` marker appears above it. The marker and the edge of the quote card line up with the body or caption inset, with no extra gap before the reply text. A text-only reply is an ordinary text bubble; a photo reply keeps its photo and shows the reply text as its caption.
- The inbox line and the new-message notification show `↩ ` and the reply text instead of "SlideShow" or the header (`↩ Picture` for a reply that is only a photo). The notification doesn't label a reply "Slideshow"; a photo reply with text is labelled as a picture.
- Ordinary slideshows, photo messages and text MMS, including ones whose text merely mentions replying, are unchanged. A message that is only the header stays as it is.
