# Inbox love previews

Tapbacks live in `wave_imessage.db`, not the stock SMS/MMS provider. The inbox
joins current reactions to their original iMessages on a worker and resolves
live SMS/MMS row IDs to thread IDs in bounded batches. A snapshot is shared by
rows bound to the same inbox cursor. The usual SMS/MMS observer starts a new
query after a reaction change, including an optimistic send or rollback.

Every new inbox cursor (for example the requery when returning from a
conversation) starts with the last finished load, so loved rows keep their love
preview instead of briefly showing the stock summary. When its own load
finishes, the inbox rebinds only if the previews changed. A removed love can
therefore stay visible until that load lands, a split second at most.

The newest active reaction on a surviving message in each thread is compared
with the stock thread date. Only a heart can replace the preview. The quote
uses the stored iMessage text (not an inline-reply header or an MMS subject).
No message row, date, sort order, or unread flag is modified to show this.

On an authorized phone, check incoming and outgoing loves on an older message
in a direct chat and a group. Go back to the inbox and check the sender and
quote. Then remove or replace the love, or send a newer message, and check
that the regular preview returns. Check that rapidly scrolling doesn't leak a
love preview into another thread.
