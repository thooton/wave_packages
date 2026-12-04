# Tapback work during conversation open

The 1.9.6 love-preview hook runs in `ConversationListAdapter.bindView`, not in
`ComposeMessageActivity` or its message-history adapter. Its SQLite and provider
lookups run on an inbox worker, so opening a conversation from a notification
does not start that work. Opening a conversation quickly from the inbox can
still overlap an inbox load. 1.9.9 avoids rebinding the inbox when the completed
preview data hasn't changed. 1.9.12 addresses the remaining inbox-worker overlap separately; see
[chat openings](../inbox-chat-open/README.md).

1.9.7 did add work to conversation open: the activity publishes its thread ID
on resume, and the reaction seen hook queued a worker for *every* positive ID.
It did so even when notification collection or the inbox's mark-all-seen worker
had already loaded the pending list and there was nothing for that thread. The
other notification hooks collect incoming or unseen notifications or mark the
whole inbox seen; they aren't called directly by the history query or row bind.

The display hook now checks the already-loaded pending snapshot without taking
a lock or reading preferences. If there is nothing for that thread, it does not
queue work. If the process has just started and the pending state is unknown,
or there are entries to clear, a background-priority worker still handles them
and silently refreshes the stock notification as needed. The active thread ID
is published before the hook, so incoming notifications can still tell whether
that thread is on screen.

`tools/testing/tapback_notify_test.py` checks zero tasks submitted on ordinary
opens, no task for another thread's reactions, cold clearing of persisted
entries off main, and the existing in-conversation sound, removal, and
mark-all-seen behavior. This verifies the avoided work, not a change in
end-to-end phone latency. On a reserved XP3800, compare repeated cold opens
from the inbox and directly into the same thread using the first populated
viewport marker, not just the window's `Displayed` time. See
[conversation-load](../conversation-load/README.md).
