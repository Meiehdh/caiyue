package com.moran.reader;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.graphics.fonts.Font;
import android.graphics.fonts.SystemFonts;
import android.os.Build;

import java.io.File;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Stores the reader typeface choice and enumerates usable system fonts.
 * Added by the v1.9 font patch.
 */
public final class FontStore {
    public static final String MODE_BUILTIN = "builtin";
    public static final String MODE_DEFAULT = "default";
    public static final String MODE_SERIF = "serif";
    public static final String MODE_FILE = "file";
    public static final String ASSET_FONT = "fonts/LXGWWenKai-Regular.ttf";

    private static final String SP = "reader";
    private static final String K_MODE = "font_mode";
    private static final String K_PATH = "font_path";
    private static final String K_LABEL = "font_label";

    private static volatile boolean changed = false;
    private static String cacheKey = null;
    private static Typeface cacheTf = null;
    private static Typeface builtinTf = null;
    private static Typeface brandTf = null;
    private static Method setTypefaceMethod = null;

    private FontStore() {
    }

    public static final class Item {
        public final String mode;
        public final String label;
        public final String path;
        private Typeface tf;

        Item(String mode, String label, String path) {
            this.mode = mode;
            this.label = label;
            this.path = path;
        }

        Item(String mode, String label, String path, Typeface preset) {
            this.mode = mode;
            this.label = label;
            this.path = path;
            this.tf = preset;
        }

        public Typeface typeface() {
            if (tf != null) {
                return tf;
            }
            if (MODE_BUILTIN.equals(mode)) {
                tf = builtinTf == null ? Typeface.DEFAULT : builtinTf;
            } else if (MODE_SERIF.equals(mode)) {
                tf = Typeface.SERIF;
            } else if (MODE_FILE.equals(mode) && path != null) {
                try {
                    tf = Typeface.createFromFile(path);
                } catch (Throwable t) {
                    tf = Typeface.DEFAULT;
                }
            } else {
                tf = Typeface.DEFAULT;
            }
            return tf;
        }
    }

    public static Typeface getTypeface(Context context) {
        SharedPreferences sp = context.getSharedPreferences(SP, Context.MODE_PRIVATE);
        String mode = sp.getString(K_MODE, MODE_BUILTIN);
        String path = sp.getString(K_PATH, "");
        String key = mode + "|" + path;
        Typeface tf = cacheTf;
        if (key.equals(cacheKey) && tf != null) {
            return tf;
        }
        if (MODE_BUILTIN.equals(mode)) {
            tf = builtinTypeface(context);
        } else if (MODE_SERIF.equals(mode)) {
            tf = Typeface.SERIF;
        } else if (MODE_FILE.equals(mode) && path.length() > 0) {
            try {
                File f = new File(path);
                if (f.isFile()) {
                    tf = Typeface.createFromFile(f);
                }
            } catch (Throwable t) {
                tf = null;
            }
        }
        if (tf == null) {
            tf = Typeface.DEFAULT;
        }
        cacheKey = key;
        cacheTf = tf;
        return tf;
    }

    /** The bundled LXGW WenKai typeface, used for reading by default. */
    public static Typeface builtinTypeface(Context context) {
        Typeface tf = builtinTf;
        if (tf != null) {
            return tf;
        }
        try {
            tf = Typeface.createFromAsset(context.getApplicationContext().getAssets(), ASSET_FONT);
        } catch (Throwable t) {
            tf = Typeface.DEFAULT;
        }
        builtinTf = tf;
        return tf;
    }

    /** WenKai for brand/page/chapter titles, independent of the reading font choice. */
    public static Typeface getBrandTypeface(Context context) {
        Typeface tf = brandTf;
        if (tf != null) {
            return tf;
        }
        try {
            tf = Typeface.createFromAsset(context.getApplicationContext().getAssets(), ASSET_FONT);
        } catch (Throwable t) {
            tf = Typeface.DEFAULT;
        }
        brandTf = tf;
        return tf;
    }

    public static String currentMode(Context context) {
        return context.getSharedPreferences(SP, Context.MODE_PRIVATE)
                .getString(K_MODE, MODE_BUILTIN);
    }

    public static String currentPath(Context context) {
        return context.getSharedPreferences(SP, Context.MODE_PRIVATE)
                .getString(K_PATH, "");
    }

    public static String currentLabel(Context context) {
        SharedPreferences sp = context.getSharedPreferences(SP, Context.MODE_PRIVATE);
        String mode = sp.getString(K_MODE, MODE_BUILTIN);
        if (MODE_BUILTIN.equals(mode)) {
            return "霞鹜文楷（内置）";
        }
        if (MODE_SERIF.equals(mode)) {
            return "系统衬线";
        }
        if (MODE_FILE.equals(mode)) {
            return sp.getString(K_LABEL, "自定义字体");
        }
        return "跟随系统";
    }

    public static void selectBuiltin(Context context) {
        context.getSharedPreferences(SP, Context.MODE_PRIVATE).edit()
                .putString(K_MODE, MODE_BUILTIN)
                .remove(K_PATH)
                .remove(K_LABEL)
                .apply();
        changed = true;
        invalidate();
    }

    public static void selectDefault(Context context) {
        context.getSharedPreferences(SP, Context.MODE_PRIVATE).edit()
                .putString(K_MODE, MODE_DEFAULT)
                .remove(K_PATH)
                .remove(K_LABEL)
                .apply();
        changed = true;
        invalidate();
    }

    public static void selectSerif(Context context) {
        context.getSharedPreferences(SP, Context.MODE_PRIVATE).edit()
                .putString(K_MODE, MODE_SERIF)
                .remove(K_PATH)
                .remove(K_LABEL)
                .apply();
        changed = true;
        invalidate();
    }

    public static void selectFile(Context context, String path, String label) {
        context.getSharedPreferences(SP, Context.MODE_PRIVATE).edit()
                .putString(K_MODE, MODE_FILE)
                .putString(K_PATH, path)
                .putString(K_LABEL, label)
                .apply();
        changed = true;
        invalidate();
    }

    public static boolean consumeChanged() {
        boolean b = changed;
        changed = false;
        return b;
    }

    /**
     * Paint.setTypeface has different return descriptors on different Android
     * releases (API 37 returns Typeface), so call it through reflection to stay
     * compatible with both the old void signature and the new one.
     */
    public static void applyTypeface(Paint paint, Typeface tf) {
        try {
            Method m = setTypefaceMethod;
            if (m == null) {
                m = Paint.class.getMethod("setTypeface", Typeface.class);
                setTypefaceMethod = m;
            }
            m.invoke(paint, tf);
        } catch (Throwable t) {
            try {
                if (setTypefaceMethod == null) {
                    setTypefaceMethod = Paint.class.getMethod("setTypeface", Typeface.class);
                }
                setTypefaceMethod.invoke(paint, tf);
            } catch (Throwable ignored) {
            }
        }
    }

    private static void invalidate() {
        cacheKey = null;
        cacheTf = null;
    }

    /** Returns true when the typeface can render common Chinese characters. */
    public static boolean isChineseCapable(Typeface tf) {
        try {
            Paint p = new Paint();
            p.setTypeface(tf);
            return p.hasGlyph("汉") && p.hasGlyph("字");
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Enumerates system font files that can render Chinese. Works on API 26+
     * by scanning the public font directories; on API 29+ SystemFonts also
     * exposes fonts installed by the ROM/font manager.
     */
    public static List<Item> listImported(Context context) {
        List<Item> out = new ArrayList<>();
        File[] files = new File(context.getFilesDir(), "fonts").listFiles();
        if (files == null) {
            return out;
        }
        for (File f : files) {
            String n = f.getName().toLowerCase();
            if (!(n.endsWith(".ttf") || n.endsWith(".otf") || n.endsWith(".ttc"))) {
                continue;
            }
            out.add(new Item(MODE_FILE, "导入：" + displayName(f), f.getAbsolutePath()));
        }
        Collections.sort(out, new Comparator<Item>() {
            @Override
            public int compare(Item a, Item b) {
                return a.label.compareToIgnoreCase(b.label);
            }
        });
        return out;
    }

    public static List<Item> listSystemFonts() {
        List<Item> result = new ArrayList<>();
        Set<String> seen = new HashSet<>();
        if (Build.VERSION.SDK_INT >= 29) {
            try {
                Set<Font> fonts = SystemFonts.getAvailableFonts();
                for (Font f : fonts) {
                    if (f == null || f.getFile() == null) {
                        continue;
                    }
                    String path = f.getFile().getAbsolutePath();
                    if (!seen.add(path)) {
                        continue;
                    }
                    addIfUsable(result, path, "系统");
                }
            } catch (Throwable ignored) {
            }
        }
        String[] dirs = new String[]{
                "/system/fonts", "/product/fonts", "/system_ext/fonts", "/vendor/fonts"
        };
        for (String dir : dirs) {
            File[] files = new File(dir).listFiles();
            if (files == null) {
                continue;
            }
            for (File f : files) {
                String name = f.getName().toLowerCase();
                if (!(name.endsWith(".ttf") || name.endsWith(".otf") || name.endsWith(".ttc"))) {
                    continue;
                }
                String path = f.getAbsolutePath();
                if (!seen.add(path)) {
                    continue;
                }
                addIfUsable(result, path, "系统");
            }
        }
        Collections.sort(result, new Comparator<Item>() {
            @Override
            public int compare(Item a, Item b) {
                int pa = fontPriority(a.label);
                int pb = fontPriority(b.label);
                if (pa != pb) {
                    return pa - pb;
                }
                return a.label.compareToIgnoreCase(b.label);
            }
        });
        return result;
    }

    private static int fontPriority(String label) {
        String n = label.toLowerCase();
        if (n.contains("cjk")) {
            return 0;
        }
        if (n.contains("serif") || n.contains("song") || n.contains("mincho") || n.contains("ming")) {
            return 1;
        }
        if (n.contains("kai") || n.contains("hei") || n.contains("sans")) {
            return 2;
        }
        return 3;
    }

    private static boolean looksChineseFont(String name) {
        String n = name.toLowerCase();
        return n.contains("cjk") || n.contains("sourcehan") || n.contains("source-han")
                || n.contains("misans") || n.contains("harmony") || n.contains("pingfang")
                || n.contains("wenkai") || n.contains("lxgw") || n.contains("hanyi")
                || n.contains("huaying") || n.contains("mincho") || n.contains("songti")
                || n.contains("kaiti") || n.contains("heiti") || n.contains("droidsansfallback");
    }

    private static void addIfUsable(List<Item> out, String path, String tag) {
        File f = new File(path);
        if (!f.isFile() || !f.canRead()) {
            return;
        }
        if (!looksChineseFont(f.getName())) {
            return;
        }
        try {
            Typeface tf = Typeface.createFromFile(f);
            if (!isChineseCapable(tf)) {
                return;
            }
            out.add(new Item(MODE_FILE, displayName(f), path));
        } catch (Throwable ignored) {
        }
    }

    public static String displayName(File f) {
        String name = f.getName();
        int dot = name.lastIndexOf('.');
        if (dot > 0) {
            name = name.substring(0, dot);
        }
        name = name.replace('_', ' ');
        return name;
    }
}
