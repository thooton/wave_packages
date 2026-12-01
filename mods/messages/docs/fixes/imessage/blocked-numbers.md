# Blocked numbers

Incoming iMessages bypass the SMS receiver's blocked-number check because the
Wave inbox stores them directly. Before downloading media or dispatching an
inbox event to storage, `WaveIMessageInbox` checks its sender through Android's
`BlockedNumberContract`. The Phone app manages that list, and Android matches
the original number and its E.164 form. No list is uploaded or cached, and no
permissions have changed.

Blocked events are consumed by the inbox without writing message rows, fetching
attachments, or triggering message notifications. A person being on the list
only suppresses their own events, not those from unblocked senders in the same
group. Email handles and the user's outgoing Apple device sync are unaffected.
If Android denies access to the provider or it is unavailable, delivery continues.

## Device check

1. In Phone, block a test sender's number in national format. From the matching
   phone-number iMessage handle, send text and a photo. Neither should appear in
   Messages or create a notification.
2. In a group, send once from the blocked number and once from an unblocked
   participant. Only the unblocked sender's message should appear.
3. Unblock the number and send again without restarting Messages. The new
   message should arrive normally; dropped messages should not appear.
