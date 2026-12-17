package com.moran.reader;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.graphics.Color;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.GradientDrawable;
import android.net.Uri;
import android.os.Bundle;
import android.text.InputFilter;
import android.text.InputType;
import android.text.TextUtils;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import com.google.android.material.bottomsheet.BottomSheetDialog;

import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;
import java.util.UUID;

/** v2.0 shelf: continue card, folders, three-column book grid, import FAB, bottom navigation. */
public class MainActivity extends AppCompatActivity {
    private static final int REQ_IMPORT = 1001;

    private FrameLayout root;
    private ScrollView scroll;
    private LinearLayout content;
    private BottomNav nav;
    private View fab;

    private List<Book> books = new ArrayList<>();
    private List<Folder> folders = new ArrayList<>();
    private int scrollY = 0;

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

        nav = new BottomNav(this, BottomNav.TAB_SHELF);
        FrameLayout.LayoutParams navLp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.BOTTOM);
        root.addView(nav, navLp);

        fab = buildFab();
        FrameLayout.LayoutParams fabLp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, Ui.dp(this, 52), Gravity.BOTTOM | Gravity.END);
        fabLp.rightMargin = Ui.dp(this, 18);
        fabLp.bottomMargin = Ui.dp(this, 88);
        root.addView(fab, fabLp);

        reload();
    }

    @Override
    protected void onResume() {
        super.onResume();
        if (content != null) {
            reload();
        }
    }

    private View buildFab() {
        LinearLayout b = new LinearLayout(this);
        b.setOrientation(LinearLayout.HORIZONTAL);
        b.setGravity(Gravity.CENTER_VERTICAL);
        b.setPadding(Ui.dp(this, 16), 0, Ui.dp(this, 20), 0);
        b.setBackground(Ui.ripple(this, V2Palette.coral(this),
                V2Palette.alpha(Color.WHITE, 0.30f), 18f));
        b.setElevation(Ui.dp(this, 6f));
        b.setClickable(true);
        b.setFocusable(true);
        b.setContentDescription("导入");
        ImageView add = Ui.icon(this, "v2_ic_add", 20f, V2Palette.onCoral(this), "导入");
        b.addView(add);
        TextView label = Ui.tv(this, "导入", 14f, V2Palette.onCoral(this), true, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = Ui.dp(this, 6);
        b.addView(label, lp);
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showAddMenu();
            }
        });
        return b;
    }

    private void load() {
        List<Book> bl = Store.INSTANCE.loadBooks(this);
        books = bl == null ? new ArrayList<Book>() : new ArrayList<Book>(bl);
        List<Folder> fl = Store.INSTANCE.loadFolders(this);
        folders = fl == null ? new ArrayList<Folder>() : new ArrayList<Folder>(fl);
        Collections.sort(folders, new Comparator<Folder>() {
            @Override
            public int compare(Folder a, Folder b) {
                String x = a == null || a.getName() == null ? "" : a.getName();
                String y = b == null || b.getName() == null ? "" : b.getName();
                return x.compareToIgnoreCase(y);
            }
        });
        Collections.sort(books, new Comparator<Book>() {
            @Override
            public int compare(Book a, Book b) {
                String x = a == null || a.getTitle() == null ? "" : a.getTitle();
                String y = b == null || b.getTitle() == null ? "" : b.getTitle();
                return x.compareToIgnoreCase(y);
            }
        });
    }

    private void reload() {
        if (scroll != null) {
            scrollY = scroll.getScrollY();
        }
        load();
        content.removeAllViews();
        View headerView = buildHeader();
        headerView.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        content.addView(headerView);

        Book continueBook = findContinueBook();
        if (continueBook != null) {
            content.addView(buildContinueCard(continueBook));
        }

        if (books.isEmpty() && folders.isEmpty()) {
            content.addView(buildEmpty());
        } else {
            content.addView(section("我的书架", books.size() + " 本"));
            if (!folders.isEmpty()) {
                content.addView(subLabel("文件夹"));
                for (Folder f : folders) {
                    content.addView(folderCard(f, countBooksInFolder(f)));
                }
            }
            List<Book> loose = new ArrayList<>();
            for (Book b : books) {
                if (b.getFolderId() == null || b.getFolderId().length() == 0) {
                    loose.add(b);
                }
            }
            if (!loose.isEmpty()) {
                if (!folders.isEmpty()) {
                    content.addView(subLabel("未分组 · " + loose.size() + " 本"));
                }
                content.addView(bookGrid(loose));
            } else if (!folders.isEmpty()) {
                content.addView(hint("全部书籍都在文件夹里，点开文件夹继续读。"));
            }
        }
        content.addView(Ui.space(this, 20));
        final int target = scrollY;
        if (scroll != null) {
            scroll.post(new Runnable() {
                @Override
                public void run() {
                    scroll.scrollTo(0, target);
                }
            });
        }
    }

    private View buildHeader() {
        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.TOP);

        LinearLayout left = new LinearLayout(this);
        left.setOrientation(LinearLayout.VERTICAL);
        header.addView(left, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        TextView title = Ui.tv(this, "彩阅", 30f, V2Palette.ink(this), false, true);
        left.addView(title);

        LinearLayout bars = new LinearLayout(this);
        bars.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams barsLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        barsLp.topMargin = Ui.dp(this, 7);
        left.addView(bars, barsLp);
        int[] widths = new int[]{18, 12, 8};
        int[] colors = new int[]{V2Palette.coral(this), V2Palette.mustard(this), V2Palette.teal(this)};
        for (int i = 0; i < widths.length; i++) {
            View bar = new View(this);
            bar.setBackground(Ui.rounded(this, colors[i], 2f, 0, 0));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(Ui.dp(this, widths[i]), Ui.dp(this, 3));
            if (i > 0) {
                lp.leftMargin = Ui.dp(this, 4);
            }
            bars.addView(bar, lp);
        }

        TextView sub = Ui.tv(this, "把故事读成自己的颜色", 11.5f, V2Palette.ink2(this), false, false);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.topMargin = Ui.dp(this, 7);
        left.addView(sub, subLp);

        FrameLayout logo = new FrameLayout(this);
        logo.setBackground(Ui.rounded(this, V2Palette.coralContainer(this), 21f,
                V2Palette.alpha(V2Palette.coral(this), 0.35f), 1f));
        logo.addView(Ui.icon(this, "v2_ic_book", 22f, V2Palette.coral(this), "彩阅"),
                new FrameLayout.LayoutParams(Ui.dp(this, 22), Ui.dp(this, 22), Gravity.CENTER));
        LinearLayout.LayoutParams logoLp = new LinearLayout.LayoutParams(
                Ui.dp(this, 44), Ui.dp(this, 44));
        logoLp.gravity = Gravity.TOP | Gravity.END;
        header.addView(logo, logoLp);
        return header;
    }

    private View section(String text, String count) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rp.topMargin = Ui.dp(this, 22);
        rp.bottomMargin = Ui.dp(this, 8);
        row.setLayoutParams(rp);

        View dot = new View(this);
        dot.setBackground(Ui.circle(this, V2Palette.mustard(this)));
        row.addView(dot, new LinearLayout.LayoutParams(Ui.dp(this, 7), Ui.dp(this, 7)));

        TextView t = Ui.tv(this, text, 20f, V2Palette.ink(this), false, true);
        LinearLayout.LayoutParams tp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tp.leftMargin = Ui.dp(this, 8);
        row.addView(t, tp);

        TextView c = Ui.tv(this, count, 11f, V2Palette.muted(this), false, false);
        LinearLayout.LayoutParams cp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        cp.leftMargin = Ui.dp(this, 8);
        c.setGravity(Gravity.END);
        row.addView(c, cp);
        return row;
    }

    private View subLabel(String text) {
        TextView t = Ui.tv(this, text, 11f, V2Palette.muted(this), true, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = Ui.dp(this, 6);
        lp.bottomMargin = Ui.dp(this, 6);
        lp.leftMargin = Ui.dp(this, 2);
        t.setLayoutParams(lp);
        return t;
    }

    private View hint(String text) {
        TextView t = Ui.tv(this, text, 12f, V2Palette.muted(this), false, false);
        t.setGravity(Gravity.CENTER);
        t.setPadding(Ui.dp(this, 12), Ui.dp(this, 26), Ui.dp(this, 12), Ui.dp(this, 26));
        return t;
    }

    private Book findContinueBook() {
        if (books.isEmpty()) {
            return null;
        }
        SharedPreferences sp = getSharedPreferences("reader", Context.MODE_PRIVATE);
        String last = sp.getString("last_book", "");
        if (last.length() > 0) {
            for (Book b : books) {
                if (last.equals(b.getId())) {
                    return b;
                }
            }
        }
        Book best = null;
        float bestScore = -1f;
        for (Book b : books) {
            float score = b.getProgress();
            if (score <= 0f && b.getChapter() > 0) {
                score = 0.0001f;
            }
            if (score > bestScore) {
                bestScore = score;
                best = b;
            }
        }
        return bestScore > 0f ? best : null;
    }

    private View buildContinueCard(final Book b) {
        final Context c = this;
        LinearLayout card = new LinearLayout(c);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setPadding(Ui.dp(c, 14), Ui.dp(c, 14), Ui.dp(c, 14), Ui.dp(c, 14));
        card.setBackground(Ui.ripple(c, V2Palette.card(c), V2Palette.alpha(V2Palette.coral(c), 0.12f),
                25f, V2Palette.line(c), 1f));
        card.setElevation(Ui.dp(c, 2f));
        LinearLayout.LayoutParams cardLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        cardLp.topMargin = Ui.dp(c, 18);
        card.setLayoutParams(cardLp);
        card.setClickable(true);
        card.setFocusable(true);

        String displayTitle = BookInfo.title(b.getTitle());
        String author = BookInfo.author(b.getTitle());
        int accent = Ui.titleHashColor(c, displayTitle);
        BookCoverView cover = new BookCoverView(c, displayTitle, accent);
        card.addView(cover, new LinearLayout.LayoutParams(Ui.dp(c, 78), Ui.dp(c, 106)));

        LinearLayout mid = new LinearLayout(c);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        midLp.leftMargin = Ui.dp(c, 12);
        midLp.rightMargin = Ui.dp(c, 8);
        card.addView(mid, midLp);

        LinearLayout tagRow = new LinearLayout(c);
        tagRow.setOrientation(LinearLayout.HORIZONTAL);
        tagRow.setGravity(Gravity.CENTER_VERTICAL);
        View dot = new View(c);
        dot.setBackground(Ui.circle(c, V2Palette.coral(c)));
        tagRow.addView(dot, new LinearLayout.LayoutParams(Ui.dp(c, 6), Ui.dp(c, 6)));
        TextView tag = Ui.tv(c, "继续阅读", 10.5f, V2Palette.coral(c), true, false);
        LinearLayout.LayoutParams tagLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tagLp.leftMargin = Ui.dp(c, 5);
        tagRow.addView(tag, tagLp);
        mid.addView(tagRow);

        TextView title = Ui.tv(c, displayTitle, 21f, V2Palette.ink(c), false, true);
        title.setMaxLines(2);
        title.setEllipsize(TextUtils.TruncateAt.END);
        title.setLineSpacing(0f, 1.15f);
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        titleLp.topMargin = Ui.dp(c, 7);
        mid.addView(title, titleLp);

        if (author.length() > 0) {
            TextView av = Ui.tv(c, "作者：" + author, 10.5f, V2Palette.ink2(c), false, false);
            av.setMaxLines(1);
            av.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams alp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            alp.topMargin = Ui.dp(c, 3);
            mid.addView(av, alp);
        }

        int pct = Math.round(b.getProgress() * 100f);
        TextView sub = Ui.tv(c, "第 " + (b.getChapter() + 1) + " 章 · 已读 " + pct + "%",
                11f, V2Palette.ink2(c), false, false);
        LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        subLp.topMargin = Ui.dp(c, 4);
        mid.addView(sub, subLp);

        MiniProgressView bar = new MiniProgressView(c, V2Palette.line(c), V2Palette.coral(c));
        bar.setProgress(b.getProgress());
        LinearLayout.LayoutParams barLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(c, 3));
        barLp.topMargin = Ui.dp(c, 9);
        mid.addView(bar, barLp);

        FrameLayout arrow = new FrameLayout(c);
        arrow.setBackground(Ui.rounded(c, V2Palette.coralContainer(c), 18f,
                V2Palette.alpha(V2Palette.coral(c), 0.35f), 1f));
        arrow.addView(Ui.icon(c, "v2_ic_chevron", 18f, V2Palette.coral(c), "继续阅读"),
                new FrameLayout.LayoutParams(Ui.dp(c, 18), Ui.dp(c, 18), Gravity.CENTER));
        card.addView(arrow, new LinearLayout.LayoutParams(Ui.dp(c, 36), Ui.dp(c, 36)));

        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openBook(b);
            }
        });
        card.setContentDescription("继续阅读 " + displayTitle);
        return card;
    }

    private int countBooksInFolder(Folder f) {
        int n = 0;
        for (Book b : books) {
            if (f.getId() != null && f.getId().equals(b.getFolderId())) {
                n++;
            }
        }
        return n;
    }

    private View folderCard(final Folder f, int count) {
        final Context c = this;
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(c, 12), Ui.dp(c, 10), Ui.dp(c, 12), Ui.dp(c, 10));
        row.setBackground(Ui.ripple(c, V2Palette.card(c), V2Palette.alpha(V2Palette.teal(c), 0.12f),
                21f, V2Palette.line(c), 1f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = Ui.dp(c, 6);
        row.setLayoutParams(lp);
        row.setClickable(true);
        row.setFocusable(true);

        int accent = V2Palette.teal(c);
        View box = Ui.iconBox(c, "v2_ic_folder", accent, V2Palette.tealContainer(c),
                V2Palette.alpha(accent, 0.42f), 44f);
        row.addView(box, new LinearLayout.LayoutParams(Ui.dp(c, 44), Ui.dp(c, 44)));

        LinearLayout mid = new LinearLayout(c);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        midLp.leftMargin = Ui.dp(c, 11);
        row.addView(mid, midLp);

        LinearLayout nameRow = new LinearLayout(c);
        nameRow.setOrientation(LinearLayout.HORIZONTAL);
        nameRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView name = Ui.tv(c, f.getName() == null ? "文件夹" : f.getName(), 14f,
                V2Palette.ink(c), true, false);
        name.setMaxLines(1);
        name.setEllipsize(TextUtils.TruncateAt.END);
        nameRow.addView(name, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if (f.getPrivate()) {
            ImageView lock = Ui.icon(c, "v2_ic_lock", 14f, V2Palette.teal(c), "私密文件夹");
            LinearLayout.LayoutParams ll = new LinearLayout.LayoutParams(Ui.dp(c, 14), Ui.dp(c, 14));
            ll.leftMargin = Ui.dp(c, 5);
            nameRow.addView(lock, ll);
        }
        mid.addView(nameRow);

        String subText = count + " 本书" + (f.getPrivate() ? " · 私密" : "");
        TextView sub = Ui.tv(c, subText, 10.5f, V2Palette.muted(c), false, false);
        LinearLayout.LayoutParams sl = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        sl.topMargin = Ui.dp(c, 3);
        mid.addView(sub, sl);

        row.addView(Ui.icon(c, "v2_ic_chevron", 18f, V2Palette.muted(c), "打开文件夹"),
                new LinearLayout.LayoutParams(Ui.dp(c, 18), Ui.dp(c, 18)));

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openFolder(f);
            }
        });
        row.setOnLongClickListener(new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                folderLongPress(f);
                return true;
            }
        });
        row.setContentDescription(f.getName() + "，" + subText);
        return row;
    }

    private View bookGrid(List<Book> loose) {
        final Context c = this;
        LinearLayout grid = new LinearLayout(c);
        grid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams glp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        glp.topMargin = Ui.dp(c, 2);
        grid.setLayoutParams(glp);
        for (int i = 0; i < loose.size(); i += 3) {
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setBaselineAligned(false);
            row.setPadding(0, Ui.dp(c, 4), 0, Ui.dp(c, 4));
            for (int j = 0; j < 3; j++) {
                if (i + j < loose.size()) {
                    View cell = bookCell(loose.get(i + j));
                    LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                            0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                    clp.leftMargin = Ui.dp(c, 3);
                    clp.rightMargin = Ui.dp(c, 3);
                    row.addView(cell, clp);
                } else {
                    View empty = new View(c);
                    LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(
                            0, Ui.dp(c, 1), 1f);
                    elp.leftMargin = Ui.dp(c, 3);
                    elp.rightMargin = Ui.dp(c, 3);
                    row.addView(empty, elp);
                }
            }
            grid.addView(row, new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        return grid;
    }

    private View bookCell(final Book b) {
        return BookCards.create(this, b, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                openBook(b);
            }
        }, new View.OnLongClickListener() {
            @Override
            public boolean onLongClick(View v) {
                bookLongPress(b);
                return true;
            }
        });
    }

    private View buildEmpty() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(Ui.dp(this, 18), Ui.dp(this, 54), Ui.dp(this, 18), Ui.dp(this, 40));

        TextView title = Ui.tv(this, "书架还是空的", 24f, V2Palette.ink(this), false, true);
        title.setGravity(Gravity.CENTER);
        box.addView(title);

        TextView desc = Ui.tv(this, "导入一本 TXT 或 EPUB，\n开始把故事读成自己的颜色。", 12f,
                V2Palette.ink2(this), false, false);
        desc.setGravity(Gravity.CENTER);
        desc.setLineSpacing(0f, 1.55f);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.topMargin = Ui.dp(this, 10);
        box.addView(desc, dlp);

        TextView button = Ui.tv(this, "导入书籍", 14f, V2Palette.onCoral(this), true, false);
        button.setGravity(Gravity.CENTER);
        button.setPadding(Ui.dp(this, 22), Ui.dp(this, 13), Ui.dp(this, 22), Ui.dp(this, 13));
        button.setBackground(Ui.ripple(this, V2Palette.coral(this),
                V2Palette.alpha(Color.WHITE, 0.28f), 18f));
        button.setClickable(true);
        button.setFocusable(true);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.topMargin = Ui.dp(this, 20);
        box.addView(button, blp);
        button.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                importBooks();
            }
        });
        return box;
    }

    private void showAddMenu() {
        final BottomSheetDialog sheet = new BottomSheetDialog(this);
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        GradientDrawable bg = new GradientDrawable();
        bg.setColor(V2Palette.card(this));
        float r = Ui.dp(this, 28);
        bg.setCornerRadii(new float[]{r, r, r, r, 0, 0, 0, 0});
        box.setBackground(bg);
        box.setPadding(Ui.dp(this, 16), Ui.dp(this, 8), Ui.dp(this, 16), Ui.dp(this, 20));

        View handle = new View(this);
        handle.setBackground(Ui.rounded(this, V2Palette.line(this), 2f, 0, 0));
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(Ui.dp(this, 34), Ui.dp(this, 4));
        hlp.gravity = Gravity.CENTER_HORIZONTAL;
        box.addView(handle, hlp);

        TextView title = Ui.tv(this, "添加", 22f, V2Palette.ink(this), true, false);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.topMargin = Ui.dp(this, 14);
        box.addView(title, tlp);
        TextView sub = Ui.tv(this, "导入小说，或整理书架", 12f, V2Palette.muted(this), false, false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(this, 2);
        box.addView(sub, slp);

        box.addView(addOption(sheet, "v2_ic_upload", "导入小说", "TXT / EPUB，选好文件即可导入",
                V2Palette.coral(this), V2Palette.coralContainer(this), 0));
        box.addView(addOption(sheet, "v2_ic_folder", "新建文件夹", "把书按系列或主题归类",
                V2Palette.teal(this), V2Palette.tealContainer(this), 1));
        box.addView(addOption(sheet, "v2_ic_lock", "新建私密文件夹", "打开前需要输入密码",
                V2Palette.mustard(this), V2Palette.mustardContainer(this), 2));

        sheet.setContentView(box);
        if (sheet.getWindow() != null) {
            sheet.getWindow().setBackgroundDrawable(new ColorDrawable(Color.TRANSPARENT));
        }
        sheet.show();
    }

    private View addOption(final BottomSheetDialog sheet, String icon, String title, String subtitle,
                           int accent, int iconBg, final int action) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(this, 10), Ui.dp(this, 10), Ui.dp(this, 10), Ui.dp(this, 10));
        row.setMinimumHeight(Ui.dp(this, 68));
        row.setBackground(Ui.ripple(this, V2Palette.card(this),
                V2Palette.alpha(accent, 0.14f), 18f));
        row.setClickable(true);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = Ui.dp(this, 8);
        row.setLayoutParams(rlp);

        View iconBox = Ui.iconBox(this, icon, accent, iconBg, 0, 44f);
        row.addView(iconBox, new LinearLayout.LayoutParams(Ui.dp(this, 44), Ui.dp(this, 44)));

        LinearLayout mid = new LinearLayout(this);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = Ui.dp(this, 12);
        mid.addView(Ui.tv(this, title, 15f, V2Palette.ink(this), true, false));
        TextView st = Ui.tv(this, subtitle, 11f, V2Palette.ink2(this), false, false);
        LinearLayout.LayoutParams stlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        stlp.topMargin = Ui.dp(this, 2);
        mid.addView(st, stlp);
        row.addView(mid, mlp);

        TextView arrow = Ui.tv(this, "›", 22f, V2Palette.muted(this), false, false);
        row.addView(arrow);

        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sheet.dismiss();
                if (action == 0) {
                    importBooks();
                } else if (action == 1) {
                    createFolder(false);
                } else {
                    createFolder(true);
                }
            }
        });
        return row;
    }

    private void importBooks() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_ALLOW_MULTIPLE, true);
        startActivityForResult(i, REQ_IMPORT);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode == REQ_IMPORT && resultCode == RESULT_OK && data != null) {
            List<Uri> uris = new ArrayList<>();
            ClipData clip = data.getClipData();
            if (clip != null) {
                for (int i = 0; i < clip.getItemCount(); i++) {
                    if (clip.getItemAt(i) != null && clip.getItemAt(i).getUri() != null) {
                        uris.add(clip.getItemAt(i).getUri());
                    }
                }
            }
            if (data.getData() != null) {
                uris.add(data.getData());
            }
            int ok = 0;
            for (Uri uri : uris) {
                if (AppBridge.importBook(this, uri, null)) {
                    ok++;
                }
            }
            if (ok > 0) {
                Toast.makeText(this, "已导入 " + ok + " 本", Toast.LENGTH_SHORT).show();
            } else {
                Toast.makeText(this, "导入失败，请确认文件格式", Toast.LENGTH_SHORT).show();
            }
            reload();
        }
    }

    private void createFolder(final boolean isPrivate) {
        final Context c = this;
        final EditText name = new EditText(c);
        name.setHint("文件夹名称");
        name.setSingleLine(true);
        name.setInputType(InputType.TYPE_CLASS_TEXT);
        final EditText pass = new EditText(c);
        pass.setHint("4 位数字密码");
        pass.setSingleLine(true);
        pass.setInputType(InputType.TYPE_CLASS_NUMBER);
        pass.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});

        LinearLayout box = new LinearLayout(c);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(Ui.dp(c, 22), Ui.dp(c, 10), Ui.dp(c, 22), 0);
        box.addView(name, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        if (isPrivate) {
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            plp.topMargin = Ui.dp(c, 8);
            box.addView(pass, plp);
        }
        final AlertDialog dlg = new AlertDialog.Builder(c)
                .setTitle(isPrivate ? "新建私密文件夹" : "新建文件夹")
                .setView(box)
                .setPositiveButton("创建", null)
                .setNegativeButton("取消", null)
                .create();
        dlg.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface dialog) {
                dlg.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String n = name.getText().toString().trim();
                        if (n.length() == 0) {
                            name.setError("请输入名称");
                            return;
                        }
                        String p = pass.getText().toString().trim();
                        if (isPrivate && !p.matches("\\d{4}")) {
                            pass.setError("必须输入 4 位数字");
                            return;
                        }
                        try {
                            List<Folder> list = Store.INSTANCE.loadFolders(c);
                            if (list == null) {
                                list = new ArrayList<>();
                            }
                            String id = UUID.randomUUID().toString().replace("-", "");
                            list.add(new Folder(id, n, isPrivate,
                                    isPrivate ? Store.INSTANCE.hashPass(p) : ""));
                            Store.INSTANCE.saveFolders(c, list);
                            dlg.dismiss();
                            reload();
                        } catch (Throwable t) {
                            Toast.makeText(c, "创建失败：" + t.getMessage(), Toast.LENGTH_SHORT).show();
                        }
                    }
                });
            }
        });
        dlg.show();
    }

    private void openBook(Book b) {
        Intent i = new Intent();
        i.setClassName(this, "com.moran.reader.ReaderActivity");
        i.putExtra("book_id", b.getId());
        startActivity(i);
    }

    private void openFolder(final Folder f) {
        if (!f.getPrivate()) {
            launchFolder(f);
            return;
        }
        final EditText input = new EditText(this);
        input.setHint("4 位数字密码");
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        final AlertDialog dlg = new AlertDialog.Builder(this)
                .setTitle("打开「" + f.getName() + "」")
                .setView(input)
                .setPositiveButton("确定", null)
                .setNegativeButton("取消", null)
                .create();
        dlg.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface dialog) {
                dlg.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        String p = input.getText().toString().trim();
                        if (p.length() == 4 && p.matches("\\d{4}")
                                && Store.INSTANCE.hashPass(p).equals(f.getPassHash())) {
                            dlg.dismiss();
                            launchFolder(f);
                        } else {
                            input.setError("密码错误");
                            input.setText("");
                        }
                    }
                });
            }
        });
        dlg.show();
    }

    private void launchFolder(Folder f) {
        Intent i = new Intent();
        i.setClassName(this, "com.moran.reader.FolderActivity");
        i.putExtra("folder_id", f.getId());
        startActivity(i);
    }

    private void bookLongPress(final Book b) {
        final Context c = this;
        final List<Folder> fs = Store.INSTANCE.loadFolders(this);
        final List<Folder> folderList = fs == null ? new ArrayList<Folder>() : fs;
        final List<String> names = new ArrayList<>();
        names.add("移出文件夹（放回书架）");
        for (Folder f : folderList) {
            names.add("移动到「" + f.getName() + "」");
        }
        names.add("删除这本书");
        new AlertDialog.Builder(c).setTitle(b.getTitle())
                .setItems(names.toArray(new String[0]), new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            moveBook(b, null);
                        } else if (which > folderList.size()) {
                            deleteBook(b);
                        } else {
                            moveBook(b, folderList.get(which - 1).getId());
                        }
                    }
                }).show();
    }

    private void moveBook(Book b, String folderId) {
        try {
            List<Book> list = Store.INSTANCE.loadBooks(this);
            if (list == null) {
                return;
            }
            for (Book item : list) {
                if (b.getId() != null && b.getId().equals(item.getId())) {
                    item.setFolderId(folderId);
                    break;
                }
            }
            Store.INSTANCE.saveBooks(this, list);
            reload();
        } catch (Throwable t) {
            Toast.makeText(this, "移动失败：" + t.getMessage(), Toast.LENGTH_SHORT).show();
        }
    }

    private void deleteBook(final Book b) {
        new AlertDialog.Builder(this)
                .setTitle("删除《" + b.getTitle() + "》？")
                .setMessage("会同时删除导入到应用内的文件")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            deleteRecursively(new File(b.getFile()));
                            List<Book> list = Store.INSTANCE.loadBooks(MainActivity.this);
                            if (list != null) {
                                Iterator<Book> it = list.iterator();
                                while (it.hasNext()) {
                                    if (b.getId() != null && b.getId().equals(it.next().getId())) {
                                        it.remove();
                                    }
                                }
                                Store.INSTANCE.saveBooks(MainActivity.this, list);
                            }
                            List<Rule> rules = Store.INSTANCE.loadRules(MainActivity.this);
                            if (rules != null) {
                                Iterator<Rule> it2 = rules.iterator();
                                while (it2.hasNext()) {
                                    if (b.getId() != null && b.getId().equals(it2.next().getBookId())) {
                                        it2.remove();
                                    }
                                }
                                Store.INSTANCE.saveRules(MainActivity.this, rules);
                            }
                            reload();
                        } catch (Throwable t) {
                            Toast.makeText(MainActivity.this, "删除失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private static void deleteRecursively(File f) {
        if (f == null || !f.exists()) {
            return;
        }
        if (f.isDirectory()) {
            File[] children = f.listFiles();
            if (children != null) {
                for (File ch : children) {
                    deleteRecursively(ch);
                }
            }
        }
        f.delete();
    }

    private void folderLongPress(final Folder f) {
        final String[] opts = f.getPrivate()
                ? new String[]{"重命名", "修改密码", "删除文件夹"}
                : new String[]{"重命名", "删除文件夹"};
        new AlertDialog.Builder(this).setTitle(f.getName())
                .setItems(opts, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            renameFolder(f);
                        } else if (f.getPrivate() && which == 1) {
                            changePass(f);
                        } else {
                            deleteFolder(f);
                        }
                    }
                }).show();
    }

    private void renameFolder(final Folder f) {
        final EditText input = new EditText(this);
        input.setText(f.getName());
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_TEXT);
        new AlertDialog.Builder(this).setTitle("重命名").setView(input)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String n = input.getText().toString().trim();
                        if (n.length() == 0) {
                            return;
                        }
                        try {
                            List<Folder> list = Store.INSTANCE.loadFolders(MainActivity.this);
                            if (list != null) {
                                for (Folder item : list) {
                                    if (f.getId() != null && f.getId().equals(item.getId())) {
                                        item.setName(n);
                                        break;
                                    }
                                }
                                Store.INSTANCE.saveFolders(MainActivity.this, list);
                                reload();
                            }
                        } catch (Throwable t) {
                            Toast.makeText(MainActivity.this, "重命名失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                }).setNegativeButton("取消", null).show();
    }

    private void changePass(final Folder f) {
        final EditText input = new EditText(this);
        input.setHint("新的 4 位数字密码");
        input.setSingleLine(true);
        input.setInputType(InputType.TYPE_CLASS_NUMBER);
        input.setFilters(new InputFilter[]{new InputFilter.LengthFilter(4)});
        new AlertDialog.Builder(this).setTitle("修改密码").setView(input)
                .setPositiveButton("保存", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        String p = input.getText().toString().trim();
                        if (!p.matches("\\d{4}")) {
                            Toast.makeText(MainActivity.this, "密码必须是 4 位数字",
                                    Toast.LENGTH_SHORT).show();
                            return;
                        }
                        try {
                            List<Folder> list = Store.INSTANCE.loadFolders(MainActivity.this);
                            if (list != null) {
                                for (Folder item : list) {
                                    if (f.getId() != null && f.getId().equals(item.getId())) {
                                        item.setPassHash(Store.INSTANCE.hashPass(p));
                                        break;
                                    }
                                }
                                Store.INSTANCE.saveFolders(MainActivity.this, list);
                                Toast.makeText(MainActivity.this, "已更新密码", Toast.LENGTH_SHORT).show();
                            }
                        } catch (Throwable t) {
                            Toast.makeText(MainActivity.this, "修改失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                }).setNegativeButton("取消", null).show();
    }

    private void deleteFolder(final Folder f) {
        new AlertDialog.Builder(this)
                .setTitle("删除「" + f.getName() + "」？")
                .setMessage("文件夹里的书会回到书架，不会删除文件")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            List<Book> bl = Store.INSTANCE.loadBooks(MainActivity.this);
                            if (bl != null) {
                                for (Book item : bl) {
                                    if (f.getId() != null && f.getId().equals(item.getFolderId())) {
                                        item.setFolderId(null);
                                    }
                                }
                                Store.INSTANCE.saveBooks(MainActivity.this, bl);
                            }
                            List<Folder> fl = Store.INSTANCE.loadFolders(MainActivity.this);
                            if (fl != null) {
                                Iterator<Folder> it = fl.iterator();
                                while (it.hasNext()) {
                                    if (f.getId() != null && f.getId().equals(it.next().getId())) {
                                        it.remove();
                                    }
                                }
                                Store.INSTANCE.saveFolders(MainActivity.this, fl);
                            }
                            reload();
                        } catch (Throwable t) {
                            Toast.makeText(MainActivity.this, "删除失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }
}
