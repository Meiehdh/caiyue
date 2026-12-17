package com.moran.reader;

import android.content.Context;

/** Fixed paper-pencil palette, kept in code so new views need no generated R class. */
public final class V2Palette {
    private V2Palette() {
    }

    public static int paper(Context c) { return ThemeManager.isDark(c) ? 0xFF171411 : 0xFFF6EFDF; }
    public static int card(Context c) { return ThemeManager.isDark(c) ? 0xFF25201B : 0xFFFFFCF5; }
    public static int surface2(Context c) { return ThemeManager.isDark(c) ? 0xFF1F1B17 : 0xFFFDF9F0; }
    public static int ink(Context c) { return ThemeManager.isDark(c) ? 0xFFF3EBDD : 0xFF2C2620; }
    public static int ink2(Context c) { return ThemeManager.isDark(c) ? 0xFFC8BCAB : 0xFF5C5247; }
    public static int muted(Context c) { return ThemeManager.isDark(c) ? 0xFF8D8172 : 0xFF948878; }
    public static int line(Context c) { return ThemeManager.isDark(c) ? 0x1FF3EBDD : 0x21483828; }
    public static int coral(Context c) { return ThemeManager.isDark(c) ? 0xFFFF8C76 : 0xFFD9604A; }
    public static int coralContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF3B2620 : 0xFFF8DCD3; }
    public static int onCoral(Context c) { return ThemeManager.isDark(c) ? 0xFF2C2620 : 0xFFFFFFFF; }
    public static int mustard(Context c) { return ThemeManager.isDark(c) ? 0xFFFFD073 : 0xFFD9A03B; }
    public static int mustardContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF3A2F1D : 0xFFF7E8C5; }
    public static int teal(Context c) { return ThemeManager.isDark(c) ? 0xFF6FD2C6 : 0xFF2F857C; }
    public static int tealContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF1D3532 : 0xFFD5EDE7; }
    public static int lavender(Context c) { return ThemeManager.isDark(c) ? 0xFFB8A4FF : 0xFF8674D4; }
    public static int lavenderContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF2C2643 : 0xFFE7E1F8; }
    public static int sky(Context c) { return ThemeManager.isDark(c) ? 0xFF8AB4FF : 0xFF4F82C8; }
    public static int skyContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF202C40 : 0xFFDFE9F8; }
    public static int rose(Context c) { return ThemeManager.isDark(c) ? 0xFFFF9BBE : 0xFFD25F8A; }
    public static int roseContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF3B2330 : 0xFFF8DDE7; }
    public static int leaf(Context c) { return ThemeManager.isDark(c) ? 0xFF9BCB7F : 0xFF6C9A58; }
    public static int leafContainer(Context c) { return ThemeManager.isDark(c) ? 0xFF26331F : 0xFFDFEBD4; }
    public static int nav(Context c) { return card(c); }
    public static int shadow(Context c) { return ThemeManager.isDark(c) ? 0x66000000 : 0x1F5C462D; }

    public static int alpha(int color, float a) {
        int al = Math.round(Math.max(0f, Math.min(1f, a)) * 255f);
        return (color & 0x00FFFFFF) | (al << 24);
    }

    public static int[] accentColors(Context c) {
        return new int[]{
                coral(c), mustard(c), teal(c), lavender(c), sky(c), rose(c), leaf(c)
        };
    }
}
