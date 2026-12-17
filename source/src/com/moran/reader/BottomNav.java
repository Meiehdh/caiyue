package com.moran.reader;

import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Shared three-tab bottom navigation. */
public class BottomNav extends LinearLayout {
    public static final String TAB_SHELF = "shelf";
    public static final String TAB_FAVORITES = "favorites";
    public static final String TAB_SETTINGS = "settings";

    public BottomNav(Context c, String current) {
        super(c);
        setOrientation(VERTICAL);
        setBackgroundColor(V2Palette.nav(c));
        setElevation(Ui.dp(c, 5f));

        View topLine = new View(c);
        topLine.setBackgroundColor(V2Palette.line(c));
        addView(topLine, new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, Ui.dp(c, 1f))));

        LinearLayout row = new LinearLayout(c);
        row.setOrientation(HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(0, Ui.dp(c, 4f), 0, Ui.dp(c, 4f));
        addView(row, new LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(c, 68f)));

        row.addView(item(c, current, TAB_SHELF, "书架", "v2_ic_book", V2Palette.coral(c),
                V2Palette.coralContainer(c)));
        row.addView(item(c, current, TAB_FAVORITES, "收藏", "v2_ic_favorite", V2Palette.rose(c),
                V2Palette.roseContainer(c)));
        row.addView(item(c, current, TAB_SETTINGS, "设置", "v2_ic_tune", V2Palette.teal(c),
                V2Palette.tealContainer(c)));
    }

    private View item(Context c, String current, final String tab, String label, String icon,
            int accent, int container) {
        boolean active = tab.equals(current);
        LinearLayout item = new LinearLayout(c);
        item.setOrientation(VERTICAL);
        item.setGravity(Gravity.CENTER);
        item.setMinimumHeight(Ui.dp(c, 48f));
        item.setClickable(true);
        item.setFocusable(true);
        item.setBackground(Ui.ripple(c, Color.TRANSPARENT, V2Palette.alpha(accent, 0.20f), 18f));
        item.setContentDescription(label);
        item.setLayoutParams(new LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f));

        FrameLayout capsule = new FrameLayout(c);
        capsule.setBackground(Ui.rounded(c, active ? container : Color.TRANSPARENT, 15f,
                active ? V2Palette.alpha(accent, 0.55f) : 0, 1f));
        ImageView iv = Ui.icon(c, icon, 22f, active ? accent : V2Palette.ink2(c), label);
        capsule.addView(iv, new FrameLayout.LayoutParams(Ui.dp(c, 22f), Ui.dp(c, 22f), Gravity.CENTER));
        LayoutParams capLp = new LayoutParams(Ui.dp(c, 58f), Ui.dp(c, 30f));
        capLp.gravity = Gravity.CENTER_HORIZONTAL;
        item.addView(capsule, capLp);

        TextView tv = Ui.tv(c, label, 10.5f, active ? accent : V2Palette.muted(c), active, false);
        tv.setGravity(Gravity.CENTER);
        tv.setIncludeFontPadding(false);
        tv.setPadding(0, Ui.dp(c, 2f), 0, 0);
        item.addView(tv, new LayoutParams(ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT));

        item.setSelected(active);
        item.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                if (tab.equals(current)) {
                    return;
                }
                Intent i = new Intent();
                if (TAB_SHELF.equals(tab)) {
                    i.setClassName(c, "com.moran.reader.MainActivity");
                } else if (TAB_FAVORITES.equals(tab)) {
                    i.setClassName(c, "com.moran.reader.FavoritesActivity");
                } else {
                    i.setClassName(c, "com.moran.reader.SettingsActivity");
                }
                i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
                i.addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP);
                c.startActivity(i);
            }
        });
        return item;
    }
}
