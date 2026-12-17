package com.moran.reader;

import android.app.Activity;
import android.app.Application;
import android.os.Build;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.Window;
import android.view.WindowInsetsController;
import android.widget.FrameLayout;

/** Application entry: applies the saved day/night mode and installs paper texture overlays. */
public class V2App extends Application {
    private static final String TAG = "v2_paper_overlay";

    @Override
    public void onCreate() {
        super.onCreate();
        try {
            ThemeManager.apply(this);
        } catch (Throwable ignored) {
        }
        registerActivityLifecycleCallbacks(new ActivityLifecycleCallbacks() {
            @Override
            public void onActivityCreated(Activity activity, Bundle savedInstanceState) {
            }

            @Override
            public void onActivityStarted(Activity activity) {
            }

            @Override
            public void onActivityResumed(Activity activity) {
                V2ReaderMenu.install(activity);
                applySystemBars(activity);
            }

            @Override
            public void onActivityPaused(Activity activity) {
            }

            @Override
            public void onActivityStopped(Activity activity) {
            }

            @Override
            public void onActivitySaveInstanceState(Activity activity, Bundle outState) {
            }

            @Override
            public void onActivityDestroyed(Activity activity) {
            }
        });
    }

    private void installOverlay(Activity activity) {
        try {
            // ReaderActivity draws texture below the text itself.
            if ("ReaderActivity".equals(activity.getClass().getSimpleName())) {
                return;
            }
            View root = activity.findViewById(android.R.id.content);
            if (!(root instanceof ViewGroup)) {
                return;
            }
            ViewGroup group = (ViewGroup) root;
            View existing = group.findViewWithTag(TAG);
            if (existing == null) {
                TextureOverlayView overlay = new TextureOverlayView(activity);
                overlay.setTag(TAG);
                group.addView(overlay, new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.MATCH_PARENT));
            } else {
                existing.invalidate();
            }
        } catch (Throwable ignored) {
        }
    }

    private void applySystemBars(Activity activity) {
        try {
            if ("ReaderActivity".equals(activity.getClass().getSimpleName())) {
                return;
            }
            boolean dark = ThemeManager.isDark(activity);
            Window w = activity.getWindow();
            int paper = V2Palette.paper(activity);
            int nav = V2Palette.nav(activity);
            w.setStatusBarColor(paper);
            w.setNavigationBarColor(nav);
            if (Build.VERSION.SDK_INT >= 30) {
                WindowInsetsController c = w.getInsetsController();
                if (c != null) {
                    int flags = WindowInsetsController.APPEARANCE_LIGHT_STATUS_BARS
                            | WindowInsetsController.APPEARANCE_LIGHT_NAVIGATION_BARS;
                    c.setSystemBarsAppearance(dark ? 0 : flags, flags);
                }
            } else {
                View v = w.getDecorView();
                int flags = v.getSystemUiVisibility();
                if (dark) {
                    flags &= ~View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                    flags &= ~View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
                } else {
                    flags |= View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR;
                    flags |= View.SYSTEM_UI_FLAG_LIGHT_NAVIGATION_BAR;
                }
                v.setSystemUiVisibility(flags);
            }
        } catch (Throwable ignored) {
        }
    }
}
