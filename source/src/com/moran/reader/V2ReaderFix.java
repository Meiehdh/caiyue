package com.moran.reader;

import android.app.Activity;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.view.View;
import android.widget.TextView;

/** Reader fixes: robust glyph clipping, dark paper and last-read book bookkeeping. */
public final class V2ReaderFix {
    private V2ReaderFix() {
    }

    /** Resolves a per-book background, turning the default white into warm dark paper in night mode. */
    public static int resolveBackground(Context ctx, String bg) {
        try {
            int c = Color.parseColor(bg);
            if (ThemeManager.isDark(ctx)
                    && (bg == null || bg.trim().equalsIgnoreCase("#FFFFFF"))) {
                return 0xFF171411;
            }
            return c;
        } catch (Throwable t) {
            return -1;
        }
    }

    /** Applies a solid or paper-textured background to a scroll-mode chapter TextView. */
    public static void setScrollBackground(TextView tv, int bg) {
        try {
            tv.setBackground(PaperTexture.readerBackground(tv.getContext(), bg));
        } catch (Throwable t) {
            tv.setBackgroundColor(bg);
        }
    }

    public static void noteLastBookFromActivity(Activity activity) {
        try {
            Context ctx = activity;
            String id = activity.getIntent() == null ? null
                    : activity.getIntent().getStringExtra("book_id");
            if (id != null && id.length() > 0) {
                ctx.getSharedPreferences("reader", Context.MODE_PRIVATE).edit()
                        .putString("last_book", id).apply();
            }
        } catch (Throwable ignored) {
        }
    }

    /**
     * Expands the page clip a little so the outer edges of glyphs and CJK
     * punctuation are never sliced off. The layout itself uses font padding.
     */
    public static void clipPage(Canvas canvas, int left, int top, int right, int bottom) {
        float density = Math.max(1f, canvas.getDensity() / 160f);
        int bx = Math.round(density * 3f);
        int by = Math.round(density * 3f);
        canvas.clipRect(left - bx, top - by, right + bx, bottom + by);
    }

    /** Draws the reader frosted paper grain (below the text). */
    public static void drawPageTexture(Canvas canvas, View view) {
        PaperTexture.draw(canvas, view.getContext(), ThemeManager.uiTexturePercent(view.getContext()));
    }
}
