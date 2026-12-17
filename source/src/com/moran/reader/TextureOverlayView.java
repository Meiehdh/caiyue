package com.moran.reader;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Shader;
import android.view.View;

/** Full-screen, non-interactive paper texture overlay. */
public class TextureOverlayView extends View {
    private final Paint paint = new Paint(Paint.FILTER_BITMAP_FLAG);
    private BitmapShader shader;
    private boolean shaderDark;
    private boolean shaderReady;

    public TextureOverlayView(Context context) {
        super(context);
        setClickable(false);
        setFocusable(false);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int percent = ThemeManager.uiTexturePercent(getContext());
        if (percent <= 0) {
            return;
        }
        boolean darkMode = ThemeManager.isDark(getContext());
        if (!shaderReady || shaderDark != darkMode) {
            Bitmap b = PaperTexture.bitmap(getContext(), darkMode);
            shader = b == null ? null
                    : new BitmapShader(b, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
            shaderDark = darkMode;
            shaderReady = true;
        }
        if (shader == null) {
            return;
        }
        paint.setShader(shader);
        // 0..100 maps to 0..128 alpha (50%). The grain sits above the whole UI,
        // so a full 255 alpha at 100% would completely hide the interface.
        paint.setAlpha(Math.round(percent * 1.28f));
        canvas.drawRect(0, 0, getWidth(), getHeight(), paint);
    }
}
