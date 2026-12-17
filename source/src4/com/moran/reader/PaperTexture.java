package com.moran.reader;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;

/** Cached pre-generated paper texture tiles. */
public final class PaperTexture {
    private static Bitmap light;
    private static Bitmap dark;

    private PaperTexture() {
    }

    public static synchronized Bitmap bitmap(Context ctx, boolean darkMode) {
        Bitmap b = darkMode ? dark : light;
        if (b != null && !b.isRecycled()) {
            return b;
        }
        try {
            String name = darkMode ? "textures/paper_dark.png" : "textures/paper_light.png";
            BitmapFactory.Options o = new BitmapFactory.Options();
            o.inScaled = false;
            b = BitmapFactory.decodeStream(ctx.getApplicationContext().getAssets().open(name),
                    null, o);
        } catch (Throwable t) {
            b = null;
        }
        if (darkMode) {
            dark = b;
        } else {
            light = b;
        }
        return b;
    }

    /**
     * Draws the tiled texture with the given alpha into the supplied canvas.
     * The tile is cached; no noise is generated at runtime.
     */
    public static void draw(Canvas canvas, Context ctx, int percent) {
        if (percent <= 0) {
            return;
        }
        boolean darkMode = ThemeManager.isDark(ctx);
        Bitmap b = bitmap(ctx, darkMode);
        if (b == null) {
            return;
        }
        Paint p = new Paint(Paint.FILTER_BITMAP_FLAG);
        p.setShader(new BitmapShader(b, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
        p.setAlpha(Math.round(Math.max(0, Math.min(100, percent)) * 2.55f));
        canvas.drawRect(0, 0, canvas.getWidth(), canvas.getHeight(), p);
    }

    /** Builds a tiled shader for views which want texture behind their own content. */
    public static BitmapShader shader(Context ctx) {
        Bitmap b = bitmap(ctx, ThemeManager.isDark(ctx));
        if (b == null) {
            return null;
        }
        return new BitmapShader(b, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
    }

    /** Solid paper background plus the subtle same-hue frosted grain. */
    private static Drawable texturedBackground(Context ctx, int color, int percent) {
        if (percent <= 0) {
            return new ColorDrawable(color);
        }
        Bitmap b = bitmap(ctx, ThemeManager.isDark(ctx));
        if (b == null) {
            return new ColorDrawable(color);
        }
        try {
            BitmapDrawable tile = new BitmapDrawable(ctx.getResources(), b);
            tile.setTileModeXY(Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
            tile.setAlpha(Math.round(percent * 2.55f));
            return new LayerDrawable(new Drawable[]{new ColorDrawable(color), tile});
        } catch (Throwable t) {
            return new ColorDrawable(color);
        }
    }

    /** Activity background: paper colour + fine frosted grain behind cards and text. */
    public static Drawable uiBackground(Context ctx, int color) {
        return texturedBackground(ctx, color, ThemeManager.uiTexturePercent(ctx));
    }

    /** Reader background: same fine frosted paper, under the text. */
    public static Drawable readerBackground(Context ctx, int color) {
        return texturedBackground(ctx, color, ThemeManager.uiTexturePercent(ctx));
    }
}
