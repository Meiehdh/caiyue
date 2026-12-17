package com.moran.reader;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.util.Log;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;

import com.google.android.material.bottomsheet.BottomSheetDialog;

import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/**
 * v2.1 reader chrome: Tomato-style top bookmark, bottom actions, M3 TOC/bookmark sheets
 * and the color-blocked "settings" additions. Works by reflection so the original
 * pagination / scroll logic in ReaderActivity stays untouched.
 */
public final class V2ReaderMenu {
    private static final String TAG = "V2ReaderMenu";

    private V2ReaderMenu() {
    }

    /** Called from V2App onActivityResumed for ReaderActivity; also safe to call again. */
    public static void install(Activity a) {
        try {
            View top = find(a, "topBookmark");
            View toc = find(a, "menuToc");
            View night = find(a, "menuNight");
            View settings = find(a, "menuSettings");
            if (top == null && toc == null && night == null && settings == null) {
                return;
            }
            View toolbar = find(a, "toolbar");
            if (toolbar != null) {
                call(toolbar, "setTitle", new Class[]{CharSequence.class}, new Object[]{""});
                call(toolbar, "setSubtitle", new Class[]{CharSequence.class}, new Object[]{""});
            }
            Object bar = call(a, "getSupportActionBar", new Class[]{}, new Object[]{});
            if (bar != null) {
                call(bar, "setTitle", new Class[]{CharSequence.class}, new Object[]{""});
                call(bar, "setSubtitle", new Class[]{CharSequence.class}, new Object[]{""});
            }
            if (top != null) {
                top.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        showBookmarksSheet(a);
                    }
                });
            }
            if (toc != null) {
                toc.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        showTocSheet(a);
                    }
                });
            }
            if (night != null) {
                night.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        ThemeManager.setMode(a, ThemeManager.isDark(a)
                                ? ThemeManager.MODE_OFF : ThemeManager.MODE_ON);
                    }
                });
            }
            if (settings != null) {
                settings.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        try {
                            invoke(a, "showSettings");
                        } catch (Throwable t) {
                            Log.w(TAG, "showSettings", t);
                        }
                    }
                });
            }
        } catch (Throwable t) {
            Log.w(TAG, "install", t);
        }
    }

    /** Adds the "更多" colour block to the existing settings sheet. */
    public static void installSettings(Activity a, View sheetView, BottomSheetDialog sheet) {
        try {
            disableDrag(sheet);
            View close = find(sheetView, "settingsClose");
            if (close != null) {
                close.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        sheet.dismiss();
                    }
                });
            }
            View container = find(sheetView, "moreSettingsContainer");
            if (container == null) {
                return;
            }
            ViewGroup parent = (ViewGroup) container;
            parent.removeAllViews();

            LinearLayout wrap = new LinearLayout(a);
            wrap.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams wlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            wlp.topMargin = Ui.dp(a, 16);
            wrap.setLayoutParams(wlp);

            LinearLayout card = new LinearLayout(a);
            card.setOrientation(LinearLayout.VERTICAL);
            card.setBackground(Ui.rounded(a, V2Palette.skyContainer(a), 20f, V2Palette.line(a), 1f));
            card.setPadding(Ui.dp(a, 14), Ui.dp(a, 14), Ui.dp(a, 14), Ui.dp(a, 14));

            LinearLayout head = new LinearLayout(a);
            head.setOrientation(LinearLayout.HORIZONTAL);
            head.setGravity(Gravity.CENTER_VERTICAL);
            View bar = new View(a);
            bar.setBackgroundColor(V2Palette.sky(a));
            head.addView(bar, new LinearLayout.LayoutParams(Ui.dp(a, 4), Ui.dp(a, 18)));
            TextView title = Ui.tv(a, "更多", 14f, V2Palette.ink(a), true, false);
            LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            tlp.leftMargin = Ui.dp(a, 8);
            head.addView(title, tlp);
            card.addView(head, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            card.addView(moreRow(a, sheet, "v2_ic_tune", "字体", "选择阅读字体",
                    V2Palette.sky(a), 0));
            card.addView(moreRow(a, sheet, "v2_ic_palette", "染色规则", "为关键词设置颜色",
                    V2Palette.lavender(a), 1));
            card.addView(moreRow(a, sheet, "v2_ic_bookmark", "书签", "查看或添加当前书的书签",
                    V2Palette.coral(a), 2));

            wrap.addView(card);
            parent.addView(wrap);
        } catch (Throwable t) {
            Log.w(TAG, "installSettings", t);
        }
    }

    private static View moreRow(final Activity a, final BottomSheetDialog sheet,
                                String icon, String title, String subtitle,
                                int accent, final int action) {
        LinearLayout row = new LinearLayout(a);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(a, 8), Ui.dp(a, 8), Ui.dp(a, 8), Ui.dp(a, 8));
        row.setMinimumHeight(Ui.dp(a, 54));
        row.setBackground(Ui.ripple(a, V2Palette.skyContainer(a),
                V2Palette.alpha(accent, 0.14f), 16f));
        row.setClickable(true);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = Ui.dp(a, 4);
        row.setLayoutParams(rlp);

        View iconBox = Ui.iconBox(a, icon, accent,
                V2Palette.alpha(accent, 0.17f), 0, 38f);
        row.addView(iconBox, new LinearLayout.LayoutParams(Ui.dp(a, 38), Ui.dp(a, 38)));

        LinearLayout mid = new LinearLayout(a);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = Ui.dp(a, 10);
        mid.addView(Ui.tv(a, title, 14f, V2Palette.ink(a), true, false));
        mid.addView(Ui.tv(a, subtitle, 11f, V2Palette.ink2(a), false, false));
        row.addView(mid, mlp);

        TextView arrow = Ui.tv(a, "›", 20f, V2Palette.muted(a), false, false);
        row.addView(arrow);

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sheet.dismiss();
                if (action == 0) {
                    a.startActivity(new Intent(a, FontPickerActivity.class));
                } else if (action == 1) {
                    showRules(a);
                } else {
                    showBookmarksSheet(a);
                }
            }
        });
        return row;
    }

    private static void showRules(final Activity a) {
        try {
            Book book = (Book) field(a, "book");
            String id = book == null || book.getId() == null ? "" : book.getId();
            RulesUi.INSTANCE.show(a, id, new Function0<Unit>() {
                @Override
                public Unit invoke() {
                    reloadAfterRules(a);
                    return Unit.INSTANCE;
                }
            });
        } catch (Throwable t) {
            Log.w(TAG, "showRules", t);
        }
    }

    private static void reloadAfterRules(Activity a) {
        try {
            float frac = ((Number) invoke(a, "currentFrac")).floatValue();
            int index = ((Number) field(a, "index")).intValue();
            fieldSet(a, "countsReady", Boolean.FALSE);
            openChapter(a, index, true, frac);
        } catch (Throwable t) {
            Log.w(TAG, "reloadAfterRules", t);
            try {
                a.recreate();
            } catch (Throwable ignored) {
            }
        }
    }

    public static void showTocSheet(final Activity a) {
        try {
            final BottomSheetDialog sheet = new BottomSheetDialog(a);
            Object chapsObj = field(a, "chaps");
            if (!(chapsObj instanceof List)) {
                return;
            }
            List<?> chaps = (List<?>) chapsObj;
            final List<String> titles = new ArrayList<>();
            for (int i = 0; i < chaps.size(); i++) {
                Object ch = chaps.get(i);
                String title = null;
                try {
                    title = (String) ch.getClass().getMethod("getTitle").invoke(ch);
                } catch (Throwable ignored) {
                }
                titles.add(title == null || title.trim().length() == 0
                        ? "第 " + (i + 1) + " 章" : title);
            }
            int current = 0;
            try {
                current = ((Number) field(a, "index")).intValue();
            } catch (Throwable ignored) {
            }

            final ChapterAdapter adapter = new ChapterAdapter(a, titles, current);
            ListView list = makeList(a, adapter, (int) (metrics(a).heightPixels * 0.62f));
            list.setSelection(current);
            list.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() {
                @Override
                public void onItemClick(android.widget.AdapterView<?> parent, View view,
                                        int position, long id) {
                    sheet.dismiss();
                    openChapter(a, position, false, 0f);
                }
            });
            showSheet(a, sheet, "目录", "共 " + titles.size() + " 章", list);
        } catch (Throwable t) {
            Log.w(TAG, "showToc", t);
        }
    }

    public static void showBookmarksSheet(final Activity a) {
        try {
            final BottomSheetDialog sheet = new BottomSheetDialog(a);
            Book book = (Book) field(a, "book");
            final String bookId = book == null || book.getId() == null ? "" : book.getId();
            List<Bookmark> all = Store.INSTANCE.loadBookmarks(a);
            final List<Bookmark> marks = new ArrayList<>();
            if (all != null) {
                for (Bookmark b : all) {
                    if (bookId.equals(b.getBookId())) {
                        marks.add(b);
                    }
                }
            }
            Collections.sort(marks, new Comparator<Bookmark>() {
                @Override
                public int compare(Bookmark x, Bookmark y) {
                    return Long.compare(y.getCreated(), x.getCreated());
                }
            });

            LinearLayout content = new LinearLayout(a);
            content.setOrientation(LinearLayout.VERTICAL);
            content.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

            LinearLayout add = new LinearLayout(a);
            add.setOrientation(LinearLayout.HORIZONTAL);
            add.setGravity(Gravity.CENTER_VERTICAL);
            add.setPadding(Ui.dp(a, 10), Ui.dp(a, 10), Ui.dp(a, 10), Ui.dp(a, 10));
            add.setBackground(Ui.ripple(a, V2Palette.card(a),
                    V2Palette.alpha(V2Palette.coral(a), 0.12f), 16f));
            add.setClickable(true);
            View addIcon = Ui.iconBox(a, "v2_ic_bookmark", V2Palette.coral(a),
                    V2Palette.coralContainer(a), 0, 36f);
            add.addView(addIcon, new LinearLayout.LayoutParams(Ui.dp(a, 36), Ui.dp(a, 36)));
            TextView addText = Ui.tv(a, "添加当前页书签", 14f, V2Palette.ink(a), true, false);
            LinearLayout.LayoutParams atlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            atlp.leftMargin = Ui.dp(a, 10);
            add.addView(addText, atlp);
            add.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    try {
                        invoke(a, "addBookmark");
                    } catch (Throwable t) {
                        Log.w(TAG, "addBookmark", t);
                    } finally {
                        sheet.dismiss();
                    }
                }
            });
            content.addView(add);

            if (marks.isEmpty()) {
                TextView empty = Ui.tv(a, "还没有书签", 13f, V2Palette.ink2(a), false, false);
                empty.setPadding(Ui.dp(a, 16), Ui.dp(a, 26), Ui.dp(a, 16), Ui.dp(a, 26));
                content.addView(empty);
            } else {
                final BookmarkAdapter adapter = new BookmarkAdapter(a, marks);
                ListView list = makeList(a, adapter, (int) (metrics(a).heightPixels * 0.46f));
                list.setOnItemClickListener(new android.widget.AdapterView.OnItemClickListener() {
                    @Override
                    public void onItemClick(android.widget.AdapterView<?> parent, View view,
                                            int position, long id) {
                        sheet.dismiss();
                        Bookmark b = marks.get(position);
                        openChapter(a, b.getChapter(), true, b.getFrac());
                    }
                });
                content.addView(list);
            }
            showSheet(a, sheet, "书签", "共 " + marks.size() + " 条", content);
        } catch (Throwable t) {
            Log.w(TAG, "showBookmarks", t);
        }
    }

    private static void showSheet(Activity a, final BottomSheetDialog sheet,
                                  String title, String subtitle, View content) {
        LinearLayout box = new LinearLayout(a);
        box.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(V2Palette.card(a));
        float r = Ui.dp(a, 28);
        bg.setCornerRadii(new float[]{r, r, r, r, 0, 0, 0, 0});
        box.setBackground(bg);
        box.setPadding(Ui.dp(a, 16), Ui.dp(a, 8), Ui.dp(a, 16), Ui.dp(a, 20));

        View handle = new View(a);
        handle.setBackground(Ui.rounded(a, V2Palette.line(a), 2f, 0, 0));
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(Ui.dp(a, 34), Ui.dp(a, 4));
        hlp.gravity = Gravity.CENTER_HORIZONTAL;
        box.addView(handle, hlp);

        LinearLayout head = new LinearLayout(a);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams hdlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hdlp.topMargin = Ui.dp(a, 12);
        head.setLayoutParams(hdlp);
        TextView tv = Ui.tv(a, title, 20f, V2Palette.ink(a), true, false);
        head.addView(tv, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        TextView close = Ui.tv(a, "关闭", 13f, V2Palette.coral(a), true, false);
        close.setPadding(Ui.dp(a, 12), Ui.dp(a, 8), Ui.dp(a, 4), Ui.dp(a, 8));
        close.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sheet.dismiss();
            }
        });
        head.addView(close);
        box.addView(head);

        if (subtitle != null && subtitle.length() > 0) {
            TextView st = Ui.tv(a, subtitle, 11f, V2Palette.muted(a), false, false);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = Ui.dp(a, 1);
            box.addView(st, slp);
        }

        ViewGroup.LayoutParams cp = content.getLayoutParams();
        int contentHeight = cp == null ? ViewGroup.LayoutParams.WRAP_CONTENT : cp.height;
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, contentHeight);
        clp.topMargin = Ui.dp(a, 8);
        box.addView(content, clp);

        sheet.setContentView(box);
        disableDrag(sheet);
        if (sheet.getWindow() != null) {
            sheet.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }
        sheet.show();
    }

    /**
     * Bottom-sheet scrolling must not drag the sheet itself. Otherwise a downward
     * swipe to scroll back up can dismiss the TOC / settings sheet by accident.
     */
    private static void disableDrag(BottomSheetDialog sheet) {
        try {
            Object behavior = sheet.getClass().getMethod("getBehavior").invoke(sheet);
            if (behavior == null) {
                return;
            }
            try {
                behavior.getClass().getMethod("setDraggable", boolean.class)
                        .invoke(behavior, Boolean.FALSE);
            } catch (Throwable ignored) {
            }
            try {
                behavior.getClass().getMethod("setHideable", boolean.class)
                        .invoke(behavior, Boolean.FALSE);
            } catch (Throwable ignored) {
            }
        } catch (Throwable t) {
            Log.w(TAG, "disableDrag", t);
        }
    }

    private static ListView makeList(Activity a, BaseAdapter adapter, int heightPx) {
        ListView list = new ListView(a);
        list.setAdapter(adapter);
        list.setBackgroundColor(V2Palette.card(a));
        list.setDivider(new ColorDrawable(V2Palette.line(a)));
        list.setDividerHeight(Ui.dp(a, 1));
        list.setVerticalScrollBarEnabled(false);
        list.setClipToPadding(false);
        list.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, heightPx));
        return list;
    }

    private static void openChapter(Activity a, int index, boolean withFrac, float frac) {
        try {
            Method m = a.getClass().getDeclaredMethod("openChapter", int.class, boolean.class, Float.class);
            m.setAccessible(true);
            m.invoke(a, Integer.valueOf(index), Boolean.FALSE, withFrac ? Float.valueOf(frac) : null);
        } catch (Throwable t) {
            Log.w(TAG, "openChapter", t);
        }
    }

    private static android.util.DisplayMetrics metrics(Activity a) {
        return a.getResources().getDisplayMetrics();
    }

    private static View find(Activity a, String name) {
        int id = a.getResources().getIdentifier(name, "id", a.getPackageName());
        return id == 0 ? null : a.findViewById(id);
    }

    private static View find(View root, String name) {
        int id = root.getResources().getIdentifier(name, "id", root.getContext().getPackageName());
        return id == 0 ? null : root.findViewById(id);
    }

    private static Object field(Object target, String name) throws Exception {
        Field f = target.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f.get(target);
    }

    private static void fieldSet(Object target, String name, Object value) throws Exception {
        Field f = target.getClass().getDeclaredField(name);
        f.setAccessible(true);
        f.set(target, value);
    }

    private static Object invoke(Object target, String name) throws Exception {
        Method m = target.getClass().getDeclaredMethod(name);
        m.setAccessible(true);
        return m.invoke(target);
    }

    private static Object call(Object target, String name, Class<?>[] types, Object[] args) {
        try {
            Method m = target.getClass().getMethod(name, types);
            return m.invoke(target, args);
        } catch (Throwable t) {
            return null;
        }
    }

    private static final class ChapterAdapter extends BaseAdapter {
        private final Context c;
        private final List<String> titles;
        private final int current;

        ChapterAdapter(Context c, List<String> titles, int current) {
            this.c = c;
            this.titles = titles;
            this.current = current;
        }

        @Override
        public int getCount() {
            return titles.size();
        }

        @Override
        public Object getItem(int position) {
            return titles.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            TextView tv = new TextView(c);
            tv.setText((position + 1) + ". " + titles.get(position));
            tv.setTextSize(15f);
            tv.setGravity(Gravity.CENTER_VERTICAL);
            tv.setPadding(Ui.dp(c, 14), Ui.dp(c, 14), Ui.dp(c, 14), Ui.dp(c, 14));
            tv.setMinHeight(Ui.dp(c, 52));
            tv.setTextColor(position == current ? V2Palette.coral(c) : V2Palette.ink(c));
            if (position == current) {
                tv.setTypeface(Typeface.DEFAULT_BOLD);
            }
            tv.setBackground(Ui.ripple(c, Color.TRANSPARENT,
                    V2Palette.alpha(V2Palette.coral(c), 0.12f), 0f));
            return tv;
        }
    }

    private static final class BookmarkAdapter extends BaseAdapter {
        private final Activity a;
        private final List<Bookmark> items;

        BookmarkAdapter(Activity a, List<Bookmark> items) {
            this.a = a;
            this.items = items;
        }

        @Override
        public int getCount() {
            return items.size();
        }

        @Override
        public Object getItem(int position) {
            return items.get(position);
        }

        @Override
        public long getItemId(int position) {
            return position;
        }

        @Override
        public View getView(int position, View convertView, ViewGroup parent) {
            Bookmark b = items.get(position);
            LinearLayout row = new LinearLayout(a);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(Ui.dp(a, 14), Ui.dp(a, 12), Ui.dp(a, 14), Ui.dp(a, 12));
            row.setBackground(Ui.ripple(a, V2Palette.card(a),
                    V2Palette.alpha(V2Palette.coral(a), 0.12f), 0f));
            String title = b.getChapterTitle();
            if (title == null || title.trim().length() == 0) {
                title = "第 " + (b.getChapter() + 1) + " 章";
            }
            row.addView(Ui.tv(a, title, 14f, V2Palette.ink(a), true, false));
            String text = b.getText();
            if (text == null) {
                text = "";
            }
            TextView ex = Ui.tv(a, text, 12f, V2Palette.ink2(a), false, false);
            ex.setMaxLines(2);
            ex.setEllipsize(android.text.TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            elp.topMargin = Ui.dp(a, 3);
            row.addView(ex, elp);
            return row;
        }
    }
}
