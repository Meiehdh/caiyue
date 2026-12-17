package com.moran.reader;

import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.text.StaticLayout;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;

/** Page-mode text selection: sentence highlight, draggable handles and a small action bar. */
public class PageSelectionOverlay extends FrameLayout {
    private final ReaderActivity activity;
    private final ReaderActivity.PageView pageView;
    private final Paint highlight = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint handleFill = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Paint handleStroke = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Path selectionPath = new Path();
    private final int handleRadius;
    private final int hitRadius;
    private final LinearLayout actionBar;

    private StaticLayout layout;
    private int pageStartLine;
    private int pageEndLine;
    private int pageTextStart;
    private int pageTextEnd;
    private int selStart;
    private int selEnd;
    private int dragHandle = -1;
    private boolean pendingClear;

    public PageSelectionOverlay(ReaderActivity activity, ReaderActivity.PageView pageView) {
        super(activity);
        this.activity = activity;
        this.pageView = pageView;
        setWillNotDraw(false);
        setClickable(true);
        setFocusable(false);
        setVisibility(GONE);
        setImportantForAccessibility(IMPORTANT_FOR_ACCESSIBILITY_NO);

        handleRadius = Ui.dp(activity, 10f);
        hitRadius = Ui.dp(activity, 24f);
        highlight.setColor(V2Palette.alpha(V2Palette.coral(activity), 0.32f));
        handleFill.setColor(V2Palette.coral(activity));
        handleStroke.setStyle(Paint.Style.STROKE);
        handleStroke.setStrokeWidth(Math.max(1f, Ui.dp(activity, 2f)));
        handleStroke.setColor(V2Palette.card(activity));

        actionBar = buildActionBar();
        actionBar.setVisibility(GONE);
        addView(actionBar, new LayoutParams(LayoutParams.WRAP_CONTENT, LayoutParams.WRAP_CONTENT));
    }

    private LinearLayout buildActionBar() {
        final LinearLayout bar = new LinearLayout(activity);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(Ui.dp(activity, 4), Ui.dp(activity, 3), Ui.dp(activity, 4), Ui.dp(activity, 3));
        bar.setBackground(Ui.rounded(activity, V2Palette.card(activity), 16f,
                V2Palette.line(activity), 1f));
        bar.setElevation(Ui.dp(activity, 6f));
        bar.setClickable(true);
        bar.setFocusable(false);

        TextView copy = action("复制", V2Palette.ink(activity));
        copy.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                V2Select.copyToClipboard(activity, selectedText());
                clearSelection();
            }
        });
        bar.addView(copy);

        TextView favorite = action("收藏", V2Palette.coral(activity));
        favorite.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                String text = selectedText();
                V2Select.chooseFavorite(activity, text);
                clearSelection();
            }
        });
        bar.addView(favorite);

        TextView cancel = action("取消", V2Palette.ink2(activity));
        cancel.setOnClickListener(new OnClickListener() {
            @Override
            public void onClick(View v) {
                clearSelection();
            }
        });
        bar.addView(cancel);
        return bar;
    }

    private TextView action(String text, int color) {
        TextView tv = Ui.tv(activity, text, 12.5f, color, true, false);
        tv.setGravity(Gravity.CENTER);
        tv.setPadding(Ui.dp(activity, 12), Ui.dp(activity, 7), Ui.dp(activity, 12), Ui.dp(activity, 7));
        tv.setBackground(Ui.ripple(activity, Color.TRANSPARENT,
                V2Palette.alpha(color, 0.18f), 12f));
        tv.setClickable(true);
        tv.setFocusable(true);
        tv.setContentDescription(text);
        return tv;
    }

    public boolean isActive() {
        return getVisibility() == VISIBLE && selEnd > selStart;
    }

    public void begin(float x, float y) {
        layout = pageView.getLayout();
        if (layout == null) {
            return;
        }
        int lineCount = layout.getLineCount();
        if (lineCount == 0) {
            return;
        }
        pageStartLine = Math.max(0, Math.min(pageView.getStartLine(), lineCount - 1));
        pageEndLine = pageView.getEndLine();
        if (pageEndLine <= pageStartLine || pageEndLine > lineCount) {
            pageEndLine = lineCount;
        }
        pageTextStart = layout.getLineStart(pageStartLine);
        pageTextEnd = layout.getLineEnd(Math.max(pageStartLine, pageEndLine - 1));
        pageTextStart = Math.max(0, Math.min(pageTextStart, layout.getText().length()));
        pageTextEnd = Math.max(pageTextStart, Math.min(pageTextEnd, layout.getText().length()));

        dragHandle = -1;
        pendingClear = false;
        selStart = 0;
        selEnd = 0;
        initialSelection(x, y);
        setVisibility(VISIBLE);
        bringToFront();
        actionBar.setVisibility(GONE);
        invalidate();
        post(new Runnable() {
            @Override
            public void run() {
                if (isActive()) {
                    showActionBar();
                }
            }
        });
    }

    private void initialSelection(float x, float y) {
        CharSequence text = layout.getText();
        if (text == null || text.length() == 0) {
            return;
        }
        int off = offsetAt(x, y);
        off = Math.max(0, Math.min(off, text.length() - 1));
        int a = off;
        while (a > pageTextStart && !isStop(text.charAt(a - 1))) {
            a--;
        }
        int b = off;
        while (b < pageTextEnd && !isStop(text.charAt(b))) {
            b++;
        }
        if (b < pageTextEnd) {
            b++;
        }
        while (a < b && Character.isWhitespace(text.charAt(a))) {
            a++;
        }
        while (b > a && Character.isWhitespace(text.charAt(b - 1))) {
            b--;
        }
        if (b <= a) {
            a = off;
            b = Math.min(text.length(), off + 1);
            if (b <= a && a > 0) {
                a = off - 1;
                b = off;
            }
        }
        selStart = Math.max(pageTextStart, Math.min(a, pageTextEnd));
        selEnd = Math.max(selStart, Math.min(b, pageTextEnd));
    }

    private static boolean isStop(char c) {
        return c == '。' || c == '！' || c == '？' || c == '.' || c == '!' || c == '?'
                || c == '；' || c == ';' || c == '\n' || c == '…';
    }

    private int offsetAt(float x, float y) {
        if (layout == null) {
            return 0;
        }
        int lineCount = layout.getLineCount();
        int top = ReaderActivity.access$getMarginTopPx(activity);
        int margin = ReaderActivity.access$getMarginPx(activity);
        float ly = y - top + layout.getLineTop(pageStartLine);
        int line = layout.getLineForVertical(
                Math.max(0, Math.min(layout.getHeight() - 1, Math.round(ly))));
        line = Math.max(pageStartLine, Math.min(line, pageEndLine - 1));
        int off = layout.getOffsetForHorizontal(line, x - margin);
        off = Math.max(pageTextStart, Math.min(pageTextEnd, off));
        return Math.max(0, Math.min(off, layout.getText().length()));
    }

    private float[] handlePositions() {
        float[] out = new float[4];
        if (layout == null) {
            return out;
        }
        int top = ReaderActivity.access$getMarginTopPx(activity);
        int margin = ReaderActivity.access$getMarginPx(activity);
        int length = layout.getText().length();
        int a = Math.max(0, Math.min(selStart, length));
        int b = Math.max(a, Math.min(selEnd, length));
        int lineA = layout.getLineForOffset(a);
        int lineB = layout.getLineForOffset(Math.max(0, Math.min(b, Math.max(0, length - 1))));
        float dy = top - layout.getLineTop(pageStartLine);
        float sx = margin + layout.getPrimaryHorizontal(a);
        float sy = dy + layout.getLineTop(lineA) - handleRadius - Ui.dp(activity, 2f);
        float ex = margin + layout.getPrimaryHorizontal(b);
        float ey = dy + layout.getLineBottom(lineB) + handleRadius + Ui.dp(activity, 2f);
        out[0] = clamp(sx, handleRadius, Math.max(handleRadius, getWidth() - handleRadius));
        out[1] = clamp(sy, handleRadius, Math.max(handleRadius, getHeight() - handleRadius));
        out[2] = clamp(ex, handleRadius, Math.max(handleRadius, getWidth() - handleRadius));
        out[3] = clamp(ey, handleRadius, Math.max(handleRadius, getHeight() - handleRadius));
        return out;
    }

    private static float clamp(float v, float lo, float hi) {
        return Math.max(lo, Math.min(hi, v));
    }

    @Override
    protected void dispatchDraw(Canvas canvas) {
        if (layout != null && selEnd > selStart) {
            if (!pageStillMatches()) {
                clearSelection();
                return;
            }
            drawSelection(canvas);
        }
        super.dispatchDraw(canvas);
    }

    private boolean pageStillMatches() {
        return layout != null && pageView.getLayout() == layout
                && pageView.getStartLine() == pageStartLine
                && pageView.getEndLine() == pageEndLine;
    }

    private void drawSelection(Canvas canvas) {
        int length = layout.getText().length();
        int a = Math.max(0, Math.min(selStart, length));
        int b = Math.max(a, Math.min(selEnd, length));
        selectionPath.reset();
        layout.getSelectionPath(a, b, selectionPath);
        int top = ReaderActivity.access$getMarginTopPx(activity);
        int margin = ReaderActivity.access$getMarginPx(activity);
        canvas.save();
        canvas.translate(margin, top - layout.getLineTop(pageStartLine));
        canvas.drawPath(selectionPath, highlight);
        canvas.restore();
        float[] h = handlePositions();
        canvas.drawCircle(h[0], h[1], handleRadius, handleFill);
        canvas.drawCircle(h[0], h[1], handleRadius, handleStroke);
        canvas.drawCircle(h[2], h[3], handleRadius, handleFill);
        canvas.drawCircle(h[2], h[3], handleRadius, handleStroke);
    }

    private void showActionBar() {
        if (!isActive()) {
            return;
        }
        int w = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED);
        int h = View.MeasureSpec.makeMeasureSpec(0, View.MeasureSpec.UNSPECIFIED);
        actionBar.measure(w, h);
        int bw = actionBar.getMeasuredWidth();
        int bh = actionBar.getMeasuredHeight();
        if (bw <= 0 || bh <= 0) {
            return;
        }
        float[] pos = handlePositions();
        float x = clamp(pos[0] - bw / 2f, Ui.dp(activity, 8f),
                Math.max(Ui.dp(activity, 8f), getWidth() - bw - Ui.dp(activity, 8f)));
        float y = pos[1] - bh - Ui.dp(activity, 8f);
        if (y < Ui.dp(activity, 4f)) {
            y = pos[3] + handleRadius + Ui.dp(activity, 8f);
        }
        y = clamp(y, Ui.dp(activity, 4f),
                Math.max(Ui.dp(activity, 4f), getHeight() - bh - Ui.dp(activity, 4f)));
        actionBar.setX(x);
        actionBar.setY(y);
        actionBar.setVisibility(VISIBLE);
    }

    private void hideActionBar() {
        actionBar.setVisibility(GONE);
    }

    private String selectedText() {
        if (layout == null) {
            return "";
        }
        CharSequence text = layout.getText();
        int a = Math.max(0, Math.min(selStart, text.length()));
        int b = Math.max(a, Math.min(selEnd, text.length()));
        return text.subSequence(a, b).toString().trim();
    }

    private void clearSelection() {
        selStart = 0;
        selEnd = 0;
        dragHandle = -1;
        pendingClear = false;
        hideActionBar();
        setVisibility(GONE);
        invalidate();
    }

    @Override
    public boolean onTouchEvent(MotionEvent e) {
        if (layout == null) {
            return true;
        }
        if (!pageStillMatches()) {
            clearSelection();
            return true;
        }
        int action = e.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            float[] pos = handlePositions();
            if (distance(e.getX(), e.getY(), pos[0], pos[1]) <= hitRadius) {
                dragHandle = 0;
                hideActionBar();
                invalidate();
                return true;
            }
            if (distance(e.getX(), e.getY(), pos[2], pos[3]) <= hitRadius) {
                dragHandle = 1;
                hideActionBar();
                invalidate();
                return true;
            }
            pendingClear = true;
            hideActionBar();
            invalidate();
            return true;
        }
        if (action == MotionEvent.ACTION_MOVE) {
            if (dragHandle >= 0) {
                int off = offsetAt(e.getX(), e.getY());
                if (dragHandle == 0) {
                    if (off <= selEnd) {
                        selStart = off;
                    } else {
                        int oldEnd = selEnd;
                        selEnd = off;
                        selStart = oldEnd;
                        dragHandle = 1;
                    }
                } else {
                    if (off >= selStart) {
                        selEnd = off;
                    } else {
                        int oldStart = selStart;
                        selStart = off;
                        selEnd = oldStart;
                        dragHandle = 0;
                    }
                }
                invalidate();
                return true;
            }
            return true;
        }
        if (action == MotionEvent.ACTION_UP) {
            if (dragHandle >= 0) {
                dragHandle = -1;
                if (selEnd > selStart) {
                    showActionBar();
                } else {
                    clearSelection();
                }
                invalidate();
                return true;
            }
            if (pendingClear) {
                clearSelection();
                return true;
            }
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            clearSelection();
            return true;
        }
        return true;
    }

    private static float distance(float x1, float y1, float x2, float y2) {
        float dx = x1 - x2;
        float dy = y1 - y2;
        return (float) Math.sqrt(dx * dx + dy * dy);
    }
}
