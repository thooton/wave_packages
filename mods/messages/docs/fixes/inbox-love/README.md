# Inbox love previews

Tapbacks live in `wave_imessage.db`, not the stock SMS/MMS provider. The inbox
joins current reactions to their original iMessages on a worker and resolves
live SMS/MMS row IDs to thread IDs in bounded batches. See [chat openings](../inbox-chat-open/README.md) for the foreground-only
refresh and cache. The inbox draws from the last finished preview load, including
on cursor replacement, so a previously loaded love doesn't flicker. A changed
or deleted love may take one quiet refresh to stop showing.

The newest active reaction on a surviving message in each thread is compared
with the stock thread date. Only a heart can replace the preview. The quote
uses the stored iMessage text (not an inline-reply header or an MMS subject).
No message row, date, sort order, or unread flag is modified to show this.

On an authorized phone, check incoming and outgoing loves on an older message
in a direct chat and a group. Go back to the inbox and check the sender and
quote. Then remove or replace the love, or send a newer message, and check
that the regular preview returns. Check that rapidly scrolling doesn't leak a
love preview into another thread.
