package com.moran.reader;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.graphics.Color;
import android.view.ActionMode;
import android.view.Menu;
import android.view.MenuItem;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.TextView;
import android.widget.Toast;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.WeakHashMap;

/** Direct text selection for page mode and native selection helpers for scroll mode. */
public final class V2Select {
    private static final int ITEM_FAVORITE = 10001;
    private static final WeakHashMap<Activity, PageSelectionOverlay> OVERLAYS = new WeakHashMap<>();

    private V2Select() {
    }

    public static boolean onPageTouch(Activity activity, MotionEvent e) {
        PageSelectionOverlay overlay = OVERLAYS.get(activity);
        return overlay != null && overlay.isActive();
    }

    public static void onLongPress(ReaderActivity activity, float x, float y) {
        try {
            if (!isPageMode(activity)) {
                return;
            }
            Field f = ReaderActivity.class.getDeclaredField("pageView");
            f.setAccessible(true);
            Object o = f.get(activity);
            if (!(o instanceof ReaderActivity.PageView)) {
                return;
            }
            ReaderActivity.PageView pv = (ReaderActivity.PageView) o;
            if (!pv.isShown()) {
                return;
            }
            PageSelectionOverlay overlay = OVERLAYS.get(activity);
            if (overlay == null) {
                View parent = (View) pv.getParent();
                if (!(parent instanceof ViewGroup)) {
                    return;
                }
                overlay = new PageSelectionOverlay(activity, pv);
                ((ViewGroup) parent).addView(overlay, new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                OVERLAYS.put(activity, overlay);
            }
            overlay.begin(x, y);
        } catch (Throwable ignored) {
        }
    }

    private static boolean isPageMode(ReaderActivity activity) {
        try {
            Field f = ReaderActivity.class.getDeclaredField("mode");
            f.setAccessible(true);
            Object v = f.get(activity);
            return "page".equals(v);
        } catch (Throwable t) {
            return false;
        }
    }

    static void copyToClipboard(Activity activity, String text) {
        try {
            ClipboardManager cm = (ClipboardManager) activity.getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText("彩阅", text == null ? "" : text));
                Toast.makeText(activity, "已复制", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable t) {
            Toast.makeText(activity, "复制失败", Toast.LENGTH_SHORT).show();
        }
    }

    static void chooseFavorite(ReaderActivity activity, String text) {
        try {
            Method m = ReaderActivity.class.getDeclaredMethod("chooseFavorite", String.class);
            m.setAccessible(true);
            m.invoke(activity, text);
        } catch (Throwable t) {
            Toast.makeText(activity, "打开收藏失败", Toast.LENGTH_SHORT).show();
        }
    }

    /** Enables native handles and adds 收藏 to the selection action mode in scroll mode. */
    public static void installScroll(TextView tv, ReaderActivity activity) {
        try {
            tv.setTextIsSelectable(true);
            tv.setHighlightColor(V2Palette.alpha(V2Palette.coral(activity), 0.32f));
            final TextView target = tv;
            final ReaderActivity ra = activity;
            tv.setCustomSelectionActionModeCallback(new ActionMode.Callback() {
                @Override
                public boolean onCreateActionMode(ActionMode mode, Menu menu) {
                    menu.add(0, ITEM_FAVORITE, 0, "收藏")
                            .setShowAsAction(MenuItem.SHOW_AS_ACTION_IF_ROOM);
                    return true;
                }

                @Override
                public boolean onPrepareActionMode(ActionMode mode, Menu menu) {
                    return false;
                }

                @Override
                public boolean onActionItemClicked(ActionMode mode, MenuItem item) {
                    if (item.getItemId() == ITEM_FAVORITE) {
                        try {
                            int a = target.getSelectionStart();
                            int b = target.getSelectionEnd();
                            if (a > b) {
                                int t = a;
                                a = b;
                                b = t;
                            }
                            CharSequence text = target.getText();
                            if (text != null && a >= 0 && b <= text.length() && b > a) {
                                chooseFavorite(ra, text.subSequence(a, b).toString());
                            }
                        } catch (Throwable ignored) {
                        }
                        mode.finish();
                        return true;
                    }
                    return false;
                }

                @Override
                public void onDestroyActionMode(ActionMode mode) {
                }
            });
        } catch (Throwable ignored) {
        }
    }
}
