package com.android.providers.telephony;

/**
 * Pure parts of the inbox search contact lookup (WaveSearchQuery, docs/fixes/performance/search.md),
 * without Android dependencies so tools/testing/search_ids_test.py can check them against stock's
 * SQL on the host.
 */
public final class WaveSearchIds {
    private WaveSearchIds() {}

    /**
     * For n phone-number parameters: per distinct number, the lowest canonical_addresses _id
     * with address = number OR PHONE_NUMBERS_EQUAL(address, number, strict). Stock
     * getSingleThreadId asks the same per number and takes the first row of its rowid-order
     * scan, which is that lowest _id. Numbers without a match give no row.
     */
    public static String canonicalSql(int n, boolean strict) {
        StringBuilder sql = new StringBuilder("SELECT min(c._id) FROM (");
        for (int i = 0; i < n; i++) sql.append(i == 0 ? "SELECT ? AS a" : " UNION ALL SELECT ?");
        return sql.append(") q, canonical_addresses c WHERE c.address = q.a OR PHONE_NUMBERS_EQUAL(c.address, q.a, ")
                .append(strict ? 1 : 0).append(") GROUP BY q.a").toString();
    }

    /**
     * Stock getCommaSeparatedId over getThreadIds: for each canonical id (ascending, distinct),
     * the _ids of the threads (in _id order, as stock's threads scan returns them) whose
     * recipient_ids is the id or has it as a space-separated word, joined by ','; "0" for an
     * id without threads. Entries joined by ','. threadIds/recipients: the threads table in
     * _id order.
     */
    public static String threadIds(long[] sortedCanonical, long[] threadIds, String[] recipients) {
        StringBuilder out = new StringBuilder();
        for (int i = 0; i < sortedCanonical.length; i++) {
            if (i != 0) out.append(',');
            String id = String.valueOf(sortedCanonical[i]);
            int start = out.length();
            for (int t = 0; t < threadIds.length; t++) {
                if (!contains(recipients[t], id)) continue;
                if (out.length() > start) out.append(',');
                out.append(threadIds[t]);
            }
            if (out.length() == start) out.append('0');
        }
        return out.toString();
    }

    /**
     * Stock's test: recipient_ids = id or LIKE 'id %' or LIKE '% id' or LIKE '% id %'. id is
     * digits (or '-' and digits), which LIKE neither case-folds nor treats as wildcards, so these
     * plain string tests give the same answer.
     */
    static boolean contains(String ids, String id) {
        return ids != null && (ids.equals(id) || ids.startsWith(id + " ") || ids.endsWith(" " + id)
                || ids.contains(" " + id + " "));
    }
}
