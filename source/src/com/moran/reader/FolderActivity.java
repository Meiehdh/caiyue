package com.moran.reader;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.graphics.Color;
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

import java.io.File;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Iterator;
import java.util.List;

/** v2.0 folder page: same paper-cover grid as the home shelf, no bottom navigation. */
public class FolderActivity extends AppCompatActivity {
    private static final int REQ_IMPORT = 3001;

    private String folderId = "";
    private Folder folder;
    private List<Book> books = new ArrayList<>();

    private FrameLayout root;
    private ScrollView scroll;
    private LinearLayout content;
    private TextView titleView;
    private TextView subView;
    private ImageView lockView;
    private View fab;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        folderId = getIntent().getStringExtra("folder_id");
        if (folderId == null) {
            finish();
            return;
        }
        root = new FrameLayout(this);
        root.setBackground(PaperTexture.uiBackground(this, V2Palette.paper(this)));
        setContentView(root);

        LinearLayout page = new LinearLayout(this);
        page.setOrientation(LinearLayout.VERTICAL);
        root.addView(page, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));

        page.addView(buildTopBar());

        scroll = new ScrollView(this);
        scroll.setFillViewport(true);
        scroll.setClipToPadding(false);
        scroll.setVerticalScrollBarEnabled(false);
        content = new LinearLayout(this);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(Ui.dp(this, 18), Ui.dp(this, 8), Ui.dp(this, 18), Ui.dp(this, 108));
        scroll.addView(content, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        page.addView(scroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        fab = buildFab();
        FrameLayout.LayoutParams fabLp = new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, Ui.dp(this, 52), Gravity.BOTTOM | Gravity.END);
        fabLp.rightMargin = Ui.dp(this, 18);
        fabLp.bottomMargin = Ui.dp(this, 18);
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

    private View buildTopBar() {
        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(Ui.dp(this, 6), Ui.dp(this, 8), Ui.dp(this, 6), Ui.dp(this, 6));
        bar.setBackgroundColor(V2Palette.paper(this));

        FrameLayout back = new FrameLayout(this);
        back.setBackground(Ui.ripple(this, Color.TRANSPARENT,
                V2Palette.alpha(V2Palette.ink(this), 0.10f), 24f));
        back.setClickable(true);
        back.setFocusable(true);
        back.setContentDescription("返回");
        back.addView(Ui.icon(this, "v2_ic_back", 24f, V2Palette.ink(this), "返回"),
                new FrameLayout.LayoutParams(Ui.dp(this, 24), Ui.dp(this, 24), Gravity.CENTER));
        back.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finish();
            }
        });
        bar.addView(back, new LinearLayout.LayoutParams(Ui.dp(this, 48), Ui.dp(this, 48)));

        LinearLayout mid = new LinearLayout(this);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        midLp.leftMargin = Ui.dp(this, 4);
        bar.addView(mid, midLp);

        LinearLayout titleRow = new LinearLayout(this);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);
        titleView = Ui.tv(this, "文件夹", 22f, V2Palette.ink(this), false, true);
        titleView.setMaxLines(1);
        titleView.setEllipsize(TextUtils.TruncateAt.END);
        titleRow.addView(titleView, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        lockView = Ui.icon(this, "v2_ic_lock", 14f, V2Palette.teal(this), "私密文件夹");
        LinearLayout.LayoutParams lockLp = new LinearLayout.LayoutParams(Ui.dp(this, 14), Ui.dp(this, 14));
        lockLp.leftMargin = Ui.dp(this, 6);
        titleRow.addView(lockView, lockLp);
        mid.addView(titleRow);

        subView = Ui.tv(this, "", 10.5f, V2Palette.muted(this), false, false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(this, 2);
        mid.addView(subView, slp);

        FrameLayout more = new FrameLayout(this);
        more.setBackground(Ui.ripple(this, Color.TRANSPARENT,
                V2Palette.alpha(V2Palette.ink(this), 0.10f), 24f));
        more.setClickable(true);
        more.setFocusable(true);
        more.setContentDescription("文件夹管理");
        more.addView(Ui.icon(this, "v2_ic_more", 24f, V2Palette.ink2(this), "文件夹管理"),
                new FrameLayout.LayoutParams(Ui.dp(this, 24), Ui.dp(this, 24), Gravity.CENTER));
        more.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showFolderMenu();
            }
        });
        bar.addView(more, new LinearLayout.LayoutParams(Ui.dp(this, 48), Ui.dp(this, 48)));
        return bar;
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
        b.setContentDescription("导入到文件夹");
        b.addView(Ui.icon(this, "v2_ic_add", 20f, V2Palette.onCoral(this), "导入"));
        TextView label = Ui.tv(this, "导入", 14f, V2Palette.onCoral(this), true, false);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = Ui.dp(this, 6);
        b.addView(label, lp);
        b.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                importBooks();
            }
        });
        return b;
    }

    private Folder currentFolder() {
        List<Folder> fs = Store.INSTANCE.loadFolders(this);
        if (fs == null) {
            return null;
        }
        for (Folder f : fs) {
            if (folderId.equals(f.getId())) {
                return f;
            }
        }
        return null;
    }

    private void reload() {
        folder = currentFolder();
        if (folder == null) {
            finish();
            return;
        }
        titleView.setText(folder.getName() == null ? "文件夹" : folder.getName());
        lockView.setVisibility(folder.getPrivate() ? View.VISIBLE : View.GONE);
        List<Book> all = Store.INSTANCE.loadBooks(this);
        books = new ArrayList<>();
        if (all != null) {
            for (Book b : all) {
                if (folderId.equals(b.getFolderId())) {
                    books.add(b);
                }
            }
        }
        Collections.sort(books, new Comparator<Book>() {
            @Override
            public int compare(Book a, Book b) {
                String x = BookInfo.title(a.getTitle());
                String y = BookInfo.title(b.getTitle());
                return x.compareToIgnoreCase(y);
            }
        });
        subView.setText(books.size() + " 本书" + (folder.getPrivate() ? " · 私密" : ""));
        content.removeAllViews();
        if (books.isEmpty()) {
            content.addView(buildEmpty());
        } else {
            content.addView(bookGrid());
        }
        content.addView(Ui.space(this, 16));
    }

    private View bookGrid() {
        Context c = this;
        LinearLayout grid = new LinearLayout(c);
        grid.setOrientation(LinearLayout.VERTICAL);
        for (int i = 0; i < books.size(); i += 3) {
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setBaselineAligned(false);
            row.setPadding(0, Ui.dp(c, 4), 0, Ui.dp(c, 4));
            for (int j = 0; j < 3; j++) {
                if (i + j < books.size()) {
                    final Book bb = books.get(i + j);
                    View cell = BookCards.create(c, bb, new View.OnClickListener() {
                        @Override
                        public void onClick(View v) {
                            openBook(bb);
                        }
                    }, new View.OnLongClickListener() {
                        @Override
                        public boolean onLongClick(View v) {
                            bookLongPress(bb);
                            return true;
                        }
                    });
                    LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                            0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                    clp.leftMargin = Ui.dp(c, 3);
                    clp.rightMargin = Ui.dp(c, 3);
                    row.addView(cell, clp);
                } else {
                    View empty = new View(c);
                    LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(0, Ui.dp(c, 1), 1f);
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

    private View buildEmpty() {
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setGravity(Gravity.CENTER_HORIZONTAL);
        box.setPadding(Ui.dp(this, 18), Ui.dp(this, 60), Ui.dp(this, 18), Ui.dp(this, 40));
        TextView title = Ui.tv(this, "这个文件夹还是空的", 22f, V2Palette.ink(this), false, true);
        title.setGravity(Gravity.CENTER);
        box.addView(title);
        TextView desc = Ui.tv(this, "导入一本 TXT 或 EPUB，\n书会放进这个文件夹。", 12f,
                V2Palette.ink2(this), false, false);
        desc.setGravity(Gravity.CENTER);
        desc.setLineSpacing(0f, 1.55f);
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.topMargin = Ui.dp(this, 9);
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
        blp.topMargin = Ui.dp(this, 18);
        box.addView(button, blp);
        button.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                importBooks();
            }
        });
        return box;
    }

    private void openBook(Book b) {
        Intent i = new Intent();
        i.setClassName(this, "com.moran.reader.ReaderActivity");
        i.putExtra("book_id", b.getId());
        startActivity(i);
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
                if (AppBridge.importBook(this, uri, folderId)) {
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

    private void bookLongPress(final Book b) {
        new AlertDialog.Builder(this).setTitle(BookInfo.title(b.getTitle()))
                .setItems(new String[]{"移出文件夹", "删除这本书"}, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        if (which == 0) {
                            try {
                                List<Book> list = Store.INSTANCE.loadBooks(FolderActivity.this);
                                if (list != null) {
                                    for (Book item : list) {
                                        if (b.getId() != null && b.getId().equals(item.getId())) {
                                            item.setFolderId(null);
                                            break;
                                        }
                                    }
                                    Store.INSTANCE.saveBooks(FolderActivity.this, list);
                                    reload();
                                }
                            } catch (Throwable t) {
                                Toast.makeText(FolderActivity.this, "操作失败：" + t.getMessage(),
                                        Toast.LENGTH_SHORT).show();
                            }
                        } else {
                            deleteBook(b);
                        }
                    }
                }).show();
    }

    private void deleteBook(final Book b) {
        new AlertDialog.Builder(this)
                .setTitle("删除《" + BookInfo.title(b.getTitle()) + "》？")
                .setMessage("会同时删除导入到应用内的文件")
                .setPositiveButton("删除", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            deleteRecursively(new File(b.getFile()));
                            List<Book> list = Store.INSTANCE.loadBooks(FolderActivity.this);
                            if (list != null) {
                                Iterator<Book> it = list.iterator();
                                while (it.hasNext()) {
                                    if (b.getId() != null && b.getId().equals(it.next().getId())) {
                                        it.remove();
                                    }
                                }
                                Store.INSTANCE.saveBooks(FolderActivity.this, list);
                            }
                            List<Rule> rules = Store.INSTANCE.loadRules(FolderActivity.this);
                            if (rules != null) {
                                Iterator<Rule> it2 = rules.iterator();
                                while (it2.hasNext()) {
                                    if (b.getId() != null && b.getId().equals(it2.next().getBookId())) {
                                        it2.remove();
                                    }
                                }
                                Store.INSTANCE.saveRules(FolderActivity.this, rules);
                            }
                            reload();
                        } catch (Throwable t) {
                            Toast.makeText(FolderActivity.this, "删除失败：" + t.getMessage(),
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

    private void showFolderMenu() {
        final Folder f = folder;
        if (f == null) {
            return;
        }
        final String[] opts = f.getPrivate()
                ? new String[]{"重命名文件夹", "修改密码", "删除文件夹"}
                : new String[]{"重命名文件夹", "删除文件夹"};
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
                            List<Folder> list = Store.INSTANCE.loadFolders(FolderActivity.this);
                            if (list != null) {
                                for (Folder item : list) {
                                    if (f.getId() != null && f.getId().equals(item.getId())) {
                                        item.setName(n);
                                        break;
                                    }
                                }
                                Store.INSTANCE.saveFolders(FolderActivity.this, list);
                                reload();
                            }
                        } catch (Throwable t) {
                            Toast.makeText(FolderActivity.this, "重命名失败：" + t.getMessage(),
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
                            Toast.makeText(FolderActivity.this, "密码必须是 4 位数字",
                                    Toast.LENGTH_SHORT).show();
                            return;
                        }
                        try {
                            List<Folder> list = Store.INSTANCE.loadFolders(FolderActivity.this);
                            if (list != null) {
                                for (Folder item : list) {
                                    if (f.getId() != null && f.getId().equals(item.getId())) {
                                        item.setPassHash(Store.INSTANCE.hashPass(p));
                                        break;
                                    }
                                }
                                Store.INSTANCE.saveFolders(FolderActivity.this, list);
                                Toast.makeText(FolderActivity.this, "已更新密码", Toast.LENGTH_SHORT).show();
                            }
                        } catch (Throwable t) {
                            Toast.makeText(FolderActivity.this, "修改失败：" + t.getMessage(),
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
                            List<Book> bl = Store.INSTANCE.loadBooks(FolderActivity.this);
                            if (bl != null) {
                                for (Book item : bl) {
                                    if (f.getId() != null && f.getId().equals(item.getFolderId())) {
                                        item.setFolderId(null);
                                    }
                                }
                                Store.INSTANCE.saveBooks(FolderActivity.this, bl);
                            }
                            List<Folder> fl = Store.INSTANCE.loadFolders(FolderActivity.this);
                            if (fl != null) {
                                Iterator<Folder> it = fl.iterator();
                                while (it.hasNext()) {
                                    if (f.getId() != null && f.getId().equals(it.next().getId())) {
                                        it.remove();
                                    }
                                }
                                Store.INSTANCE.saveFolders(FolderActivity.this, fl);
                            }
                            finish();
                        } catch (Throwable t) {
                            Toast.makeText(FolderActivity.this, "删除失败：" + t.getMessage(),
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                }).setNegativeButton("取消", null).show();
    }
}
