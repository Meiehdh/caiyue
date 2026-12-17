package com.moran.reader;

import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.RippleDrawable;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Small UI factory helpers for the programmatic v2 screens. */
public final class Ui {
    private Ui() {
    }

    public static int dp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().density);
    }

    public static int sp(Context c, float v) {
        return Math.round(v * c.getResources().getDisplayMetrics().scaledDensity);
    }

    public static GradientDrawable rounded(Context c, int fill, float radiusDp, int stroke, float strokeDp) {
        GradientDrawable g = new GradientDrawable();
        g.setColor(fill);
        g.setCornerRadius(dp(c, radiusDp));
        if (stroke != 0) {
            g.setStroke(Math.max(1, dp(c, strokeDp)), stroke);
        }
        return g;
    }

    public static GradientDrawable circle(Context c, int fill) {
        GradientDrawable g = new GradientDrawable();
        g.setShape(GradientDrawable.OVAL);
        g.setColor(fill);
        return g;
    }

    public static Drawable ripple(Context c, int fill, int rippleColor, float radiusDp) {
        return ripple(c, fill, rippleColor, radiusDp, 0, 0);
    }

    public static Drawable ripple(Context c, int fill, int rippleColor, float radiusDp,
            int stroke, float strokeDp) {
        GradientDrawable content = rounded(c, fill, radiusDp, stroke, strokeDp);
        int maskColor = fill == Color.TRANSPARENT ? Color.WHITE : fill;
        GradientDrawable mask = rounded(c, maskColor, radiusDp, 0, 0);
        return new RippleDrawable(ColorStateList.valueOf(rippleColor), content, mask);
    }

    public static TextView tv(Context c, CharSequence s, float sizeSp, int color, boolean bold, boolean brand) {
        TextView tv = new TextView(c);
        tv.setText(s);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, sizeSp);
        tv.setTextColor(color);
        tv.setLineSpacing(0f, 1.35f);
        tv.setIncludeFontPadding(true);
        if (brand) {
            tv.setTypeface(FontStore.getBrandTypeface(c));
        } else if (bold) {
            tv.setTypeface(Typeface.DEFAULT_BOLD);
        } else {
            tv.setTypeface(Typeface.DEFAULT);
        }
        tv.setGravity(Gravity.START);
        return tv;
    }

    public static ImageView icon(Context c, String name, float sizeDp, int tint, String desc) {
        ImageView iv = new ImageView(c);
        iv.setLayoutParams(new ViewGroup.LayoutParams(dp(c, sizeDp), dp(c, sizeDp)));
        iv.setScaleType(ImageView.ScaleType.FIT_CENTER);
        int id = c.getResources().getIdentifier(name, "drawable", c.getPackageName());
        if (id != 0) {
            Drawable d = c.getDrawable(id);
            if (d != null) {
                d = d.mutate();
                d.setTint(tint);
                iv.setImageDrawable(d);
            }
        }
        iv.setContentDescription(desc);
        return iv;
    }

    public static View iconBox(Context c, String iconName, int iconColor, int bgColor, int strokeColor, float sizeDp) {
        FrameLayout box = new FrameLayout(c);
        box.setBackground(rounded(c, bgColor, 12f, strokeColor, 1f));
        ImageView iv = icon(c, iconName, 20f, iconColor, iconName);
        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(dp(c, 20f), dp(c, 20f), Gravity.CENTER);
        box.addView(iv, lp);
        box.setLayoutParams(new LinearLayout.LayoutParams(dp(c, sizeDp), dp(c, sizeDp)));
        return box;
    }

    public static View line(Context c) {
        View v = new View(c);
        v.setBackgroundColor(V2Palette.line(c));
        v.setLayoutParams(new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, dp(c, 1f))));
        return v;
    }

    public static View space(Context c, float hDp) {
        View v = new View(c);
        v.setLayoutParams(new LinearLayout.LayoutParams(1, dp(c, hDp)));
        return v;
    }

    public static LinearLayout.LayoutParams linParams(int width, int height, float weight) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(width, height, weight);
        return lp;
    }

    public static LinearLayout.LayoutParams linParams(int width, int height) {
        return new LinearLayout.LayoutParams(width, height);
    }

    public static FrameLayout.LayoutParams frameParams(int width, int height, int gravity) {
        return new FrameLayout.LayoutParams(width, height, gravity);
    }

    public static void margins(ViewGroup.LayoutParams lp, int leftDp, int topDp, int rightDp, int bottomDp, Context c) {
        if (lp instanceof ViewGroup.MarginLayoutParams) {
            ViewGroup.MarginLayoutParams m = (ViewGroup.MarginLayoutParams) lp;
            m.setMargins(dp(c, leftDp), dp(c, topDp), dp(c, rightDp), dp(c, bottomDp));
        }
    }

    public static int accentColor(Context c, int index) {
        int[] colors = V2Palette.accentColors(c);
        return colors[Math.abs(index) % colors.length];
    }

    public static int titleHashColor(Context c, String key) {
        int h = key == null ? 0 : key.hashCode();
        int[] colors = new int[]{
                V2Palette.coral(c), V2Palette.mustard(c), V2Palette.teal(c),
                V2Palette.lavender(c), V2Palette.sky(c), V2Palette.rose(c), V2Palette.leaf(c)
        };
        return colors[Math.abs(h) % colors.length];
    }
}
