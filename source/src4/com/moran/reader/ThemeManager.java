package com.moran.reader;

import android.content.Context;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.os.Build;

/** Global v2 preferences and AppCompat day/night bridge. */
public final class ThemeManager {
    public static final String SP = "v2";
    public static final String KEY_MODE = "dark_mode";
    public static final String KEY_UI_TEXTURE = "paper_texture";
    public static final String KEY_READER_TEXTURE = "reader_texture";
    public static final String KEY_READER_TEXTURE_ON = "reader_paper_texture";

    public static final String MODE_SYSTEM = "system";
    public static final String MODE_ON = "on";
    public static final String MODE_OFF = "off";

    private ThemeManager() {
    }

    public static SharedPreferences prefs(Context ctx) {
        return ctx.getSharedPreferences(SP, Context.MODE_PRIVATE);
    }

    public static String getMode(Context ctx) {
        return prefs(ctx).getString(KEY_MODE, MODE_SYSTEM);
    }

    public static void setMode(Context ctx, String mode) {
        prefs(ctx).edit().putString(KEY_MODE, mode).apply();
        apply(ctx);
    }

    public static void apply(Context ctx) {
        String mode = getMode(ctx);
        int m = MODE_ON.equals(mode) ? 2 : (MODE_OFF.equals(mode) ? 1 : -1);
        try {
            Class<?> c = Class.forName("androidx.appcompat.app.AppCompatDelegate");
            c.getMethod("setDefaultNightMode", int.class).invoke(null, Integer.valueOf(m));
        } catch (Throwable ignored) {
            try {
                if (Build.VERSION.SDK_INT >= 31) {
                    android.app.UiModeManager um = (android.app.UiModeManager)
                            ctx.getSystemService(Context.UI_MODE_SERVICE);
                    if (um != null) {
                        um.setApplicationNightMode(m);
                    }
                }
            } catch (Throwable ignored2) {
            }
        }
    }

    public static boolean isDark(Context ctx) {
        int mode = ctx.getResources().getConfiguration().uiMode
                & Configuration.UI_MODE_NIGHT_MASK;
        return mode == Configuration.UI_MODE_NIGHT_YES;
    }

    public static int getProgress(Context ctx, String key, int def) {
        int v = prefs(ctx).getInt(key, def);
        if (v < 0) {
            v = 0;
        }
        if (v > 100) {
            v = 100;
        }
        return v;
    }

    public static void setProgress(Context ctx, String key, int v) {
        if (v < 0) {
            v = 0;
        }
        if (v > 100) {
            v = 100;
        }
        prefs(ctx).edit().putInt(key, v).apply();
    }

    /** Raw UI value (default 35). */
    public static int uiRawTexturePercent(Context ctx) {
        return getProgress(ctx, KEY_UI_TEXTURE, 35);
    }

    /**
     * Raw reader value. Until the reader slider is changed explicitly, it
     * follows the global paper setting so users who push "纸张质感" to 100%
     * also see that strength in the reading page.
     */
    public static int readerRawTexturePercent(Context ctx) {
        return getProgress(ctx, KEY_READER_TEXTURE, uiRawTexturePercent(ctx));
    }

    /** Percentage used by the UI layer (default 35; dark uses a lower effective value). */
    public static int uiTexturePercent(Context ctx) {
        return effectiveTexturePercent(ctx, false, uiRawTexturePercent(ctx));
    }

    /** Reader page now uses the same fine frosted paper as the rest of the UI. */
    public static int readerTexturePercent(Context ctx) {
        return uiTexturePercent(ctx);
    }

    /**
     * Converts the user-facing 0..100 value into the alpha actually drawn.
     * A 100% value always stays 100%; the dark-mode reduction only applies
     * below full strength so dark paper can still show a strong grain.
     */
    public static int effectiveTexturePercent(Context ctx, boolean reader, int raw) {
        int v = Math.max(0, Math.min(100, raw));
        if (isDark(ctx) && v < 100) {
            v = Math.round(v * (reader ? 0.90f : 0.85f));
        }
        return v;
    }

    public static boolean readerTextureOn(Context ctx) {
        // Kept for source compatibility. The paper finish is always on.
        return true;
    }
}
