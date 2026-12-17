package com.moran.reader;

import android.content.Context;
import android.graphics.Color;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;

/** The shared paper-cover book card used by the home shelf and folder pages. */
public final class BookCards {
    private BookCards() {
    }

    public static View create(Context c, Book b, View.OnClickListener click,
            View.OnLongClickListener longClick) {
        LinearLayout cell = new LinearLayout(c);
        cell.setOrientation(LinearLayout.VERTICAL);
        cell.setPadding(Ui.dp(c, 4), Ui.dp(c, 4), Ui.dp(c, 4), Ui.dp(c, 4));
        cell.setBackground(Ui.ripple(c, Color.TRANSPARENT,
                V2Palette.alpha(V2Palette.coral(c), 0.14f), 16f));
        cell.setClickable(true);
        cell.setFocusable(true);

        String rawTitle = b.getTitle();
        String title = BookInfo.title(rawTitle);
        String author = BookInfo.author(rawTitle);
        int accent = Ui.titleHashColor(c, rawTitle == null ? title : rawTitle);

        BookCoverView cover = new BookCoverView(c, title, accent);
        cell.addView(cover, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(c, 92)));

        TextView tv = Ui.tv(c, title, 11.5f, V2Palette.ink(c), false, false);
        tv.setMaxLines(2);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setLineSpacing(0f, 1.2f);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = Ui.dp(c, 6);
        cell.addView(tv, tlp);

        if (author.length() > 0) {
            TextView av = Ui.tv(c, "作者：" + author, 9.5f, V2Palette.ink2(c), false, false);
            av.setMaxLines(1);
            av.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            alp.topMargin = Ui.dp(c, 1);
            cell.addView(av, alp);
        }

        int pct = Math.round(b.getProgress() * 100f);
        TextView sub = Ui.tv(c, "第 " + (b.getChapter() + 1) + " 章 · " + pct + "%",
                9.5f, V2Palette.muted(c), false, false);
        sub.setMaxLines(1);
        sub.setEllipsize(TextUtils.TruncateAt.END);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(c, 2);
        cell.addView(sub, slp);

        MiniProgressView bar = new MiniProgressView(c, V2Palette.line(c), accent);
        bar.setProgress(b.getProgress());
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(c, 3));
        blp.topMargin = Ui.dp(c, 5);
        cell.addView(bar, blp);

        cell.setOnClickListener(click);
        cell.setOnLongClickListener(longClick);
        cell.setContentDescription(title + (author.length() > 0 ? "，作者 " + author : ""));
        return cell;
    }
}
