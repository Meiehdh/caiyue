package com.moran.reader;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.text.TextPaint;
import android.text.TextUtils;
import android.view.View;

/** Pencil-hatched book cover with a paper-tape title, drawn without bitmaps. */
public class BookCoverView extends View {
    private final String title;
    private final int accent;
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path path = new Path();
    private final RectF rect = new RectF();

    public BookCoverView(Context c, String title, int accent) {
        super(c);
        this.title = title == null ? "" : title;
        this.accent = accent;
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        int w = getWidth();
        int h = getHeight();
        if (w <= 0 || h <= 0) {
            return;
        }
        Context c = getContext();
        float r = Ui.dp(c, 14f);
        rect.set(0, 0, w, h);
        path.reset();
        path.addRoundRect(rect, r, r, Path.Direction.CW);
        canvas.save();
        canvas.clipPath(path);

        int card = V2Palette.card(c);
        int c1 = mix(accent, card, 0.78f);
        int c2 = mix(accent, card, 0.48f);
        paint.setShader(new LinearGradient(0, 0, w, h, c1, c2, Shader.TileMode.CLAMP));
        paint.setStyle(Paint.Style.FILL);
        canvas.drawRect(rect, paint);

        paint.setShader(null);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Math.max(1f, Ui.dp(c, 1f)));
        paint.setColor(V2Palette.alpha(Color.WHITE, ThemeManager.isDark(c) ? 0.10f : 0.22f));
        float gap = Ui.dp(c, 9f);
        for (float x = -h; x < w + h; x += gap) {
            canvas.drawLine(x, 0, x + h, h, paint);
        }
        paint.setStyle(Paint.Style.FILL);

        if (title.length() > 0 && h >= Ui.dp(c, 56f)) {
            TextPaint tp = new TextPaint(Paint.ANTI_ALIAS_FLAG);
            tp.setTypeface(FontStore.getBrandTypeface(c));
            float ts = Math.min(Ui.sp(c, 10f), h * 0.115f);
            tp.setTextSize(Math.max(Ui.sp(c, 8f), ts));
            tp.setColor(V2Palette.ink(c));
            float padX = Ui.dp(c, 6f);
            float padY = Ui.dp(c, 5f);
            float tapeH = tp.getTextSize() * 1.75f;
            float left = padX;
            float right = w - padX;
            float bottom = h - padY;
            float top = bottom - tapeH;
            Paint strip = new Paint(Paint.ANTI_ALIAS_FLAG);
            strip.setColor(V2Palette.alpha(V2Palette.card(c), ThemeManager.isDark(c) ? 0.82f : 0.76f));
            canvas.drawRoundRect(left, top, right, bottom, Ui.dp(c, 5f), Ui.dp(c, 5f), strip);
            CharSequence cut = TextUtils.ellipsize(title, tp, Math.max(1f, right - left - Ui.dp(c, 6f)),
                    TextUtils.TruncateAt.END);
            Paint.FontMetrics fm = tp.getFontMetrics();
            float baseline = top + (tapeH - (fm.descent - fm.ascent)) / 2f - fm.ascent;
            float tw = tp.measureText(cut.toString());
            canvas.drawText(cut.toString(), left + (right - left - tw) / 2f, baseline, tp);
        }
        canvas.restore();
    }

    private static int mix(int a, int b, float fa) {
        float fb = 1f - fa;
        return Color.rgb(
                Math.round(Color.red(a) * fa + Color.red(b) * fb),
                Math.round(Color.green(a) * fa + Color.green(b) * fb),
                Math.round(Color.blue(a) * fa + Color.blue(b) * fb));
    }
}
