package com.moran.reader;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.text.TextPaint;
import android.view.View;

/** A small live preview of the paper texture for the settings screen. */
public class TexturePreviewView extends View {
    private int percent = 35;
    private final Paint fill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path clip = new Path();
    private final RectF bounds = new RectF();

    public TexturePreviewView(Context c) {
        super(c);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    public void setPercent(int p) {
        percent = Math.max(0, Math.min(100, p));
        invalidate();
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        Context c = getContext();
        int w = getWidth();
        int h = getHeight();
        bounds.set(0, 0, w, h);
        clip.reset();
        clip.addRoundRect(bounds, Ui.dp(c, 18f), Ui.dp(c, 18f), Path.Direction.CW);
        canvas.save();
        canvas.clipPath(clip);
        fill.setColor(V2Palette.paper(c));
        canvas.drawRect(bounds, fill);
        PaperTexture.draw(canvas, c, percent);
        TextPaint tp = new TextPaint(Paint.ANTI_ALIAS_FLAG);
        tp.setTypeface(FontStore.getBrandTypeface(c));
        tp.setTextSize(Ui.sp(c, 18f));
        tp.setColor(V2Palette.ink(c));
        canvas.drawText("细腻磨砂", Ui.dp(c, 16f), h * 0.52f, tp);
        tp.setTypeface(android.graphics.Typeface.DEFAULT);
        tp.setTextSize(Ui.sp(c, 10f));
        tp.setColor(V2Palette.ink2(c));
        canvas.drawText("磨砂强度 " + percent + "%", Ui.dp(c, 16f), h * 0.75f, tp);
        canvas.restore();
    }
}
