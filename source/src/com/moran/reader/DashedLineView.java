package com.moran.reader;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.view.View;

/** Vertical dashed rule used beside favorite notes. */
public class DashedLineView extends View {
    private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);

    public DashedLineView(Context c, int color) {
        super(c);
        paint.setColor(color);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(Ui.dp(c, 2f));
        paint.setPathEffect(new DashPathEffect(new float[]{Ui.dp(c, 4f), Ui.dp(c, 4f)}, 0));
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);
    }

    @Override
    protected void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float x = getWidth() / 2f;
        canvas.drawLine(x, 0, x, getHeight(), paint);
    }
}
