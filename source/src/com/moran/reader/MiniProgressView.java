package com.moran.reader;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.view.View;

/** Thin rounded progress line used on book cards. */
public class MiniProgressView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private float progress;
    private final int track;
    private final int fill;

    public MiniProgressView(Context c, int trackColor, int fillColor) {
        super(c);
        this.track = trackColor;
        this.fill = fillColor;
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    public void setProgress(float p) {
        this.progress = Math.max(0f, Math.min(1f, p));
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float h = getHeight();
        float r = h / 2f;
        paint.setColor(track);
        canvas.drawRoundRect(0, 0, getWidth(), h, r, r, paint);
        if (progress > 0f) {
            paint.setColor(fill);
            float w = Math.max(h, getWidth() * progress);
            canvas.drawRoundRect(0, 0, w, h, r, r, paint);
        }
    }
}
