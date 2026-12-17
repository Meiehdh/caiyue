package com.moran.reader;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Set;

/** v2.0 favorites: M3 excerpt cards using the real Favorite model. */
public class FavoritesActivity extends AppCompatActivity {
    private FrameLayout root;
    private ScrollView scroll;
    private LinearLayout content;
    private BottomNav nav;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        root = new FrameLayout(this);
        root.setBackground(PaperTexture.uiBackground(this, V2Palette.paper(this)));
        setContentView(root);

        scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setClipToPadding(false);
        scroll.setVerticalScrollBarEnabled(false);
        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(Ui.dp(this, 18), Ui.dp(this, 16), Ui.dp(this, 18), Ui.dp(this, 108));
        scroll.addView(content, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        root.addView(scroll, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        nav = new BottomNav(this, BottomNav.TAB_FAVORITES);
        root.addView(nav, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM));
        reload();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (content != null) {
            reload();
        }
    }

    @Override
    public void onBackPressed() {
        Intent i = new Intent();
        i.setClassName(this, "com.moran.reader.MainActivity");
        i.addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT);
        startActivity(i);
        finish();
    }

    private void reload() {
        List<Favorite> favs = Store.INSTANCE.loadFavorites(this);
        if (favs == null) {
            favs = new ArrayList<>();
        } else {
            favs = new ArrayList<>(favs);
        }
        Collections.sort(favs, new Comparator<Favorite>() {
            @Override
            public int compare(Favorite a, Favorite b) {
                long x = a == null ? 0 : a.getCreated();
                long y = b == null ? 0 : b.getCreated();
                return x < y ? 1 : (x > y ? -1 : 0);
            }
        });

        content.removeAllViews();
        content.addView(header(favs));
        if (favs.isEmpty()) {
            content.addView(empty());
        } else {
            for (int i = 0; i < favs.size(); i++) {
                content.addView(favoriteCard(favs.get(i), i));
            }
        }
        content.addView(Ui.space(this, 20));
    }

    private View header(List<Favorite> favs) {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        TextView title = Ui.tv(this, "收藏", 30f, V2Palette.ink(this), false, true);
        box.addView(title);
        if (!favs.isEmpty()) {
            Set<String> books = new HashSet<>();
            for (Favorite f : favs) {
                String key = f.getBookId();
                if (key == null || key.length() == 0) {
                    key = f.getBookTitle();
                }
                if (key != null && key.length() > 0) {
                    books.add(key);
                }
            }
            TextView stats = Ui.tv(this, favs.size() + " 条摘录 · 来自 " + books.size() + " 本书",
                    11.5f, V2Palette.ink2(this), false, false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = Ui.dp(this, 5);
            box.addView(stats, lp);
        } else {
            TextView sub = Ui.tv(this, "把触动你的句子留在这里", 11.5f,
                    V2Palette.ink2(this), false, false);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            lp.topMargin = Ui.dp(this, 5);
            box.addView(sub, lp);
        }
        return box;
    }

    private View empty() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(Ui.dp(this, 18), Ui.dp(this, 70), Ui.dp(this, 18), Ui.dp(this, 40));

        FrameLayout iconBox = new FrameLayout(this);
        iconBox.setBackground(Ui.rounded(this, V2Palette.roseContainer(this), 28f,
                V2Palette.alpha(V2Palette.rose(this), 0.35f), 1f));
        iconBox.addView(Ui.icon(this, "v2_ic_favorite", 28f, V2Palette.rose(this), "收藏"),
                new FrameLayout.LayoutParams(Ui.dp(this, 28), Ui.dp(this, 28), Gravity.CENTER));
        box.addView(iconBox, new LinearLayout.LayoutParams(Ui.dp(this, 56), Ui.dp(this, 56)));

        TextView title = Ui.tv(this, "还没有收藏", 22f, V2Palette.ink(this), false, true);
        title.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = Ui.dp(this, 16);
        box.addView(title, tlp);

        TextView desc = Ui.tv(this, "在阅读时长按文字即可收藏", 12f,
                V2Palette.ink2(this), false, false);
        desc.setGravity(Gravity.CENTER);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.topMargin = Ui.dp(this, 7);
        box.addView(desc, dlp);
        return box;
    }

    private View favoriteCard(final Favorite f, final int index) {
        final Context c = this;
        LinearLayout card = new LinearLayout(c);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setBackground(Ui.ripple(c, V2Palette.card(c), V2Palette.alpha(V2Palette.coral(c), 0.10f),
                22f, V2Palette.line(c), 1f));
        card.setElevation(Ui.dp(c, 1.5f));
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.topMargin = Ui.dp(c, 12);
        card.setLayoutParams(clp);
        card.setClickable(true);
        card.setFocusable(true);

        int accent = Ui.accentColor(c, index);
        View rule = new View(c);
        rule.setBackground(Ui.rounded(c, accent, 2f, 0, 0));
        LinearLayout.LayoutParams ruleLp = new LinearLayout.LayoutParams(Ui.dp(c, 4), ViewGroup.LayoutParams.MATCH_PARENT);
        ruleLp.topMargin = Ui.dp(c, 14);
        ruleLp.bottomMargin = Ui.dp(c, 14);
        card.addView(rule, ruleLp);

        LinearLayout body = new LinearLayout(c);
        body.setOrientation(LinearLayout.VERTICAL);
        body.setPadding(Ui.dp(c, 12), Ui.dp(c, 12), Ui.dp(c, 14), Ui.dp(c, 14));
        card.addView(body, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView quote = Ui.tv(c, "“", 28f, V2Palette.alpha(accent, 0.85f), true, false);
        quote.setIncludeFontPadding(false);
        body.addView(quote);

        TextView text = Ui.tv(c, f.getText() == null ? "" : f.getText(), 16f,
                V2Palette.ink(c), false, false);
        text.setTypeface(FontStore.getTypeface(c));
        text.setLineSpacing(0f, 1.75f);
        text.setIncludeFontPadding(true);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = Ui.dp(c, -3);
        body.addView(text, tlp);

        String src = sourceOf(f);
        if (src.length() > 0) {
            TextView source = Ui.tv(c, src, 10.5f, V2Palette.muted(c), false, false);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = Ui.dp(c, 8);
            body.addView(source, slp);
        }

        String note = f.getNote();
        if (note != null && note.trim().length() > 0) {
            LinearLayout noteBox = new LinearLayout(c);
            noteBox.setOrientation(LinearLayout.HORIZONTAL);
            noteBox.setBackground(Ui.rounded(c, V2Palette.surface2(c), 12f, 0, 0));
            LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            nlp.topMargin = Ui.dp(c, 10);
            body.addView(noteBox, nlp);
            DashedLineView dash = new DashedLineView(c, V2Palette.alpha(accent, 0.65f));
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(Ui.dp(c, 2), ViewGroup.LayoutParams.MATCH_PARENT);
            dlp.topMargin = Ui.dp(c, 6);
            dlp.bottomMargin = Ui.dp(c, 6);
            dlp.leftMargin = Ui.dp(c, 7);
            noteBox.addView(dash, dlp);
            TextView noteView = Ui.tv(c, note.trim(), 12f, V2Palette.ink2(c), false, false);
            noteView.setLineSpacing(0f, 1.5f);
            noteView.setPadding(Ui.dp(c, 9), Ui.dp(c, 8), Ui.dp(c, 10), Ui.dp(c, 8));
            noteBox.addView(noteView, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        }

        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openFav(f);
            }
        });
        card.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                deleteFav(f);
                return true;
            }
        });
        card.setContentDescription("收藏摘录");
        return card;
    }

    private static String sourceOf(Favorite f) {
        String book = f.getBookTitle();
        String chapter = f.getChapterTitle();
        StringBuilder sb = new StringBuilder();
        if (book != null && book.length() > 0) {
            sb.append("《").append(book).append("》");
        }
        if (chapter != null && chapter.trim().length() > 0) {
            if (sb.length() > 0) {
                sb.append(" · ");
            }
            sb.append(chapter.trim());
        }
        return sb.toString();
    }

    private void openFav(final Favorite f) {
        final Context c = this;
        LinearLayout box = new LinearLayout(c);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(Ui.dp(c, 22), Ui.dp(c, 6), Ui.dp(c, 22), 0);
        TextView text = Ui.tv(c, f.getText() == null ? "" : f.getText(), 15.5f,
                V2Palette.ink(c), false, false);
        text.setTypeface(FontStore.getTypeface(c));
        text.setLineSpacing(0f, 1.65f);
        text.setTextIsSelectable(true);
        box.addView(text, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        String src = sourceOf(f);
        if (src.length() > 0) {
            TextView source = Ui.tv(c, src, 10.5f, V2Palette.muted(c), false, false);
            LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            slp.topMargin = Ui.dp(c, 10);
            box.addView(source, slp);
        }
        String note = f.getNote();
        if (note != null && note.trim().length() > 0) {
            TextView nv = Ui.tv(c, "点评：" + note.trim(), 12f, V2Palette.ink2(c), false, false);
            nv.setBackground(Ui.rounded(c, V2Palette.surface2(c), 12f, 0, 0));
            nv.setPadding(Ui.dp(c, 10), Ui.dp(c, 8), Ui.dp(c, 10), Ui.dp(c, 8));
            nv.setLineSpacing(0f, 1.5f);
            LinearLayout.LayoutParams nlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            nlp.topMargin = Ui.dp(c, 12);
            box.addView(nv, nlp);
        }
        new AlertDialog.Builder(c)
                .setTitle("收藏内容")
                .setView(box)
                .setPositiveButton("编辑点评", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        editNote(f);
                    }
                })
                .setNeutralButton("复制", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        copyText(f.getText());
                    }
                })
                .setNegativeButton("关闭", null)
                .show();
    }

    private void copyText(String s) {
        try {
            ClipboardManager cm = (ClipboardManager) getSystemService(Context.CLIPBOARD_SERVICE);
            if (cm != null) {
                cm.setPrimaryClip(ClipData.newPlainText("彩阅摘录", s == null ? "" : s));
                Toast.makeText(this, "已复制", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable t) {
            Toast.makeText(this, "复制失败", Toast.LENGTH_SHORT).show();
        }
    }

    private void editNote(final Favorite f) {
        final EditText input = new EditText(this);
        input.setHint("写下你的点评（可留空）");
        input.setInputType(android.text.InputType.TYPE_CLASS_TEXT | android.text.InputType.TYPE_TEXT_FLAG_MULTI_LINE);
        input.setMinLines(3);
        input.setText(f.getNote() == null ? "" : f.getNote());
        input.setSelection(input.getText().length());
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(Ui.dp(this, 22), Ui.dp(this, 8), Ui.dp(this, 22), 0);
        box.addView(input, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        new AlertDialog.Builder(this).setTitle("点评").setView(box)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String note = input.getText().toString().trim();
                        try {
                            List<Favorite> list = Store.INSTANCE.loadFavorites(FavoritesActivity.this);
                            if (list != null) {
                                for (Favorite item : list) {
                                    if (f.getId() != null && f.getId().equals(item.getId())) {
                                        item.setNote(note);
                                        break;
                                    }
                                }
                                Store.INSTANCE.saveFavorites(FavoritesActivity.this, list);
                                reload();
                            }
                        } catch (Throwable t) {
                            Toast.makeText(FavoritesActivity.this, "保存失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private void deleteFav(final Favorite f) {
        new AlertDialog.Builder(this).setTitle("删除这条收藏？")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            List<Favorite> list = Store.INSTANCE.loadFavorites(FavoritesActivity.this);
                            if (list != null) {
                                Iterator<Favorite> it = list.iterator();
                                while (it.hasNext()) {
                                    if (f.getId() != null && f.getId().equals(it.next().getId())) {
                                        it.remove();
                                    }
                                }
                                Store.INSTANCE.saveFavorites(FavoritesActivity.this, list);
                                reload();
                                Toast.makeText(FavoritesActivity.this, "已删除", Toast.LENGTH_SHORT).show();
                            }
                        } catch (Throwable t) {
                            Toast.makeText(FavoritesActivity.this, "删除失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }
}
