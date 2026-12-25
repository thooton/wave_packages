package com.dreamingspanish.xp3;

import android.content.Context;
import android.content.res.ColorStateList;
import android.text.SpannableStringBuilder;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AbsListView;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

import com.dreamingspanish.xp3.catalog.Video;
import com.xp3.common.ui.Family;
import com.xp3.common.ui.SelectableAdapter;
import com.xp3.common.ui.Ui;

import java.util.List;

/**
 * The feed's rows: a row for the page before (while there is one), a row per
 * video, and a row for the page after. A video's row is its difficulty in a
 * chip, then its title and, muted, its guides and length (or how far in it
 * was left, or that it was watched).
 */
final class FeedAdapter extends SelectableAdapter {

    private static final int VIDEO = 0;
    private static final int EDGE = 1;

    private final Context context;
    private final List<Video> videos;
    private final History history;
    private boolean above;
    private boolean below;
    /** What the edge rows say: null while idle, "" while loading, else why it failed. */
    private String aboveState;
    private String belowState;

    FeedAdapter(Context context, List<Video> videos, History history) {
        this.context = context;
        this.videos = videos;
        this.history = history;
    }

    /** Whether there are pages before and after what is loaded. */
    void setEnds(boolean above, boolean below) {
        this.above = above;
        this.below = below;
    }

    void setStates(String above, String below) {
        aboveState = above;
        belowState = below;
        notifyDataSetChanged();
    }

    /** Where the first video is. */
    int offset() {
        return above ? 1 : 0;
    }

    @Override
    public int getCount() {
        return offset() + videos.size() + (below ? 1 : 0);
    }

    @Override
    public Object getItem(int position) {
        int index = position - offset();
        return index >= 0 && index < videos.size() ? videos.get(index) : null;
    }

    @Override
    public long getItemId(int position) {
        return position;
    }

    @Override
    public int getViewTypeCount() {
        return 2;
    }

    @Override
    public int getItemViewType(int position) {
        return getItem(position) != null ? VIDEO : EDGE;
    }

    @Override
    public View getView(int position, View convert, ViewGroup parent) {
        Object item = getItem(position);
        View row = item != null ? video((Video) item, convert)
            : edge(position == 0 && above ? aboveState : belowState, convert);
        row.setSelected(isSelected(position));
        return row;
    }

    private static final class Holder {
        TextView chip;
        TextView title;
        TextView meta;
        ProgressBar spinner;
        TextView words;
    }

    private View video(Video video, View convert) {
        Holder h;
        LinearLayout row;
        if (convert != null && convert.getTag() instanceof Holder && ((Holder) convert.getTag()).chip != null) {
            row = (LinearLayout) convert;
            h = (Holder) convert.getTag();
        } else {
            h = new Holder();
            row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            row.setBackgroundResource(com.xp3.common.ui.R.drawable.family_focus);
            row.setPadding(dp(10), dp(7), dp(10), dp(7));
            row.setMinimumHeight(dp(52));
            row.setLayoutParams(new AbsListView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            h.chip = Look.chip(context, context.getColor(R.color.score_fill), context.getColor(R.color.focus_rule));
            row.addView(h.chip, new LinearLayout.LayoutParams(dp(34), dp(30)));

            LinearLayout words = new LinearLayout(context);
            words.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams at = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1);
            at.leftMargin = dp(9);
            row.addView(words, at);

            h.title = new TextView(context);
            h.title.setTextSize(Look.LEAD);
            h.title.setTextColor(context.getColor(R.color.text));
            h.title.setMaxLines(2);
            h.title.setEllipsize(TextUtils.TruncateAt.END);
            h.title.setIncludeFontPadding(false);
            h.title.setLineSpacing(dp(1), 1f);
            words.addView(h.title);

            h.meta = new TextView(context);
            h.meta.setTextSize(Look.META);
            h.meta.setTextColor(context.getColor(R.color.text_muted));
            h.meta.setSingleLine(true);
            h.meta.setEllipsize(TextUtils.TruncateAt.END);
            h.meta.setIncludeFontPadding(false);
            LinearLayout.LayoutParams metaAt = new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            metaAt.topMargin = dp(3);
            words.addView(h.meta, metaAt);
            row.setTag(h);
        }
        h.chip.setText(String.valueOf(video.difficulty));
        h.title.setText(video.title);
        h.meta.setText(meta(video));
        return row;
    }

    /** "Pablo · 9:44", "Pablo · 4:10 of 9:44", or "Pablo · 9:44 · Watched" with the last in green. */
    private CharSequence meta(Video video) {
        SpannableStringBuilder out = new SpannableStringBuilder();
        if (!video.guides.isEmpty()) out.append(TextUtils.join(", ", video.guides)).append(" \u00b7 ");
        int at = history.position(video.id);
        if (at > 0 && at < video.durationSeconds) {
            out.append(Look.time(at)).append(" of ");
        }
        out.append(Look.time(video.durationSeconds));
        if (history.watched(video.id)) {
            out.append(" \u00b7 ");
            int start = out.length();
            out.append("Watched");
            out.setSpan(new ForegroundColorSpan(context.getColor(R.color.done)), start, out.length(), Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        }
        return out;
    }

    /** The row at either end: a spinner while its page comes, or why it didn't. */
    private View edge(String state, View convert) {
        Holder h;
        LinearLayout row;
        if (convert != null && convert.getTag() instanceof Holder && ((Holder) convert.getTag()).spinner != null) {
            row = (LinearLayout) convert;
            h = (Holder) convert.getTag();
        } else {
            h = new Holder();
            row = new LinearLayout(context);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER);
            row.setBackgroundResource(com.xp3.common.ui.R.drawable.family_focus);
            row.setPadding(dp(10), dp(8), dp(10), dp(8));
            row.setMinimumHeight(dp(44));
            row.setLayoutParams(new AbsListView.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            h.spinner = new ProgressBar(context);
            h.spinner.setIndeterminateTintList(ColorStateList.valueOf(context.getColor(R.color.focus_rule)));
            row.addView(h.spinner, new LinearLayout.LayoutParams(dp(22), dp(22)));
            h.words = new TextView(context);
            h.words.setGravity(Gravity.CENTER);
            h.words.setIncludeFontPadding(false);
            row.addView(h.words, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            row.setTag(h);
        }
        boolean failed = state != null && !state.isEmpty();
        h.spinner.setVisibility(failed ? View.GONE : View.VISIBLE);
        h.words.setVisibility(failed ? View.VISIBLE : View.GONE);
        if (failed) h.words.setText(Family.emptyText(context, state, "Try again"));
        return row;
    }

    private int dp(float value) {
        return Ui.dp(context, value);
    }
}
