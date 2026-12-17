package com.moran.reader;

import android.app.Activity;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.provider.OpenableColumns;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.AdapterView;
import android.widget.BaseAdapter;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.TextView;
import android.widget.Toast;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.util.ArrayList;
import java.util.List;

/** Reading-font picker added by the v1.9 font patch. */
public class FontPickerActivity extends Activity {
    private static final int REQ_IMPORT = 1001;
    private static final int COLOR_BAR = 0xFF3F51B5;
    private static final int COLOR_BG = 0xFFF7F7F7;
    private static final int COLOR_TEXT = 0xFF222222;
    private static final int COLOR_SUB = 0xFF777777;
    private static final int COLOR_SELECT = 0xFFE8EAF6;

    private final List<FontStore.Item> items = new ArrayList<>();
    private List<FontStore.Item> importedItems = new ArrayList<>();
    private FontAdapter adapter;
    private TextView preview;
    private TextView currentLabel;
    private FontStore.Item pending;

    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        getWindow().setStatusBarColor(V2Palette.paper(this));
        getWindow().setNavigationBarColor(V2Palette.paper(this));
        setContentView(buildLayout());
        loadInitial();
        new Thread(new Runnable() {
            @Override
            public void run() {
                final List<FontStore.Item> fonts = FontStore.listSystemFonts();
                runOnUiThread(new Runnable() {
                    @Override
                    public void run() {
                        items.remove(loadingItem);
                        FontStore.Item header = new FontStore.Item("header", "系统字体（支持中文）", null);
                        items.add(header);
                        items.addAll(fonts);
                        if (importedItems != null && !importedItems.isEmpty()) {
                            items.add(new FontStore.Item("header", "已导入字体", null));
                            for (FontStore.Item it : importedItems) {
                                if (!containsPath(it.path)) {
                                    items.add(it);
                                }
                            }
                        }
                        if (adapter != null) {
                            adapter.notifyDataSetChanged();
                        }
                    }
                });
            }
        }, "font-scan").start();
    }

    private boolean containsPath(String path) {
        if (path == null) {
            return false;
        }
        for (FontStore.Item it : items) {
            if (path.equals(it.path)) {
                return true;
            }
        }
        return false;
    }

    private FontStore.Item loadingItem;

    private View buildLayout() {
        LinearLayout root = new LinearLayout(this);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setBackground(PaperTexture.uiBackground(this, V2Palette.paper(this)));

        LinearLayout bar = new LinearLayout(this);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setBackgroundColor(V2Palette.paper(this));
        int p = dp(14);
        bar.setPadding(p, dp(10), p, dp(10));

        TextView back = new TextView(this);
        back.setText("←");
        back.setTextColor(V2Palette.ink(this));
        back.setTextSize(24);
        back.setGravity(Gravity.CENTER);
        back.setPadding(dp(4), 0, dp(14), 0);
        back.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                finish();
            }
        });
        bar.addView(back);

        TextView title = new TextView(this);
        title.setText("字体");
        title.setTextColor(V2Palette.ink(this));
        title.setTextSize(20);
        title.setTypeface(FontStore.getBrandTypeface(this));
        bar.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        root.addView(bar, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        preview = new TextView(this);
        preview.setText("恐惧乃创新之敌。\n汉字字体测试 ABC abc 123");
        preview.setTextColor(V2Palette.ink(this));
        preview.setTextSize(21);
        preview.setLineSpacing(0, 1.25f);
        preview.setBackgroundColor(V2Palette.card(this));
        preview.setPadding(dp(18), dp(14), dp(18), dp(14));
        root.addView(preview, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        currentLabel = new TextView(this);
        currentLabel.setTextColor(V2Palette.ink2(this));
        currentLabel.setTextSize(12);
        currentLabel.setPadding(dp(18), dp(8), dp(18), dp(2));
        root.addView(currentLabel);

        TextView hint = new TextView(this);
        hint.setText("支持 .ttf / .otf / .ttc，可导入任意中文字体");
        hint.setTextColor(V2Palette.muted(this));
        hint.setTextSize(11);
        hint.setPadding(dp(18), 0, dp(18), dp(6));
        root.addView(hint);

        ListView list = new ListView(this);
        list.setDividerHeight(0);
        list.setBackgroundColor(V2Palette.paper(this));
        adapter = new FontAdapter();
        list.setAdapter(adapter);
        list.setOnItemClickListener(new AdapterView.OnItemClickListener() {
            @Override
            public void onItemClick(AdapterView<?> parent, View view, int position, long id) {
                FontStore.Item it = items.get(position);
                if ("header".equals(it.mode) || "loading".equals(it.mode)) {
                    return;
                }
                pending = it;
                preview.setTypeface(it.typeface());
                adapter.notifyDataSetChanged();
            }
        });
        root.addView(list, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, 0, 1f));

        LinearLayout bottom = new LinearLayout(this);
        bottom.setOrientation(LinearLayout.HORIZONTAL);
        bottom.setBackgroundColor(V2Palette.card(this));
        bottom.setPadding(dp(12), dp(8), dp(12), dp(8));

        Button importBtn = new Button(this);
        importBtn.setText("导入字体文件");
        importBtn.setAllCaps(false);
        importBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                pickFontFile();
            }
        });
        bottom.addView(importBtn, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        Button apply = new Button(this);
        apply.setText("应用");
        apply.setAllCaps(false);
        apply.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                applyPending();
            }
        });
        LinearLayout.LayoutParams applyLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        applyLp.setMargins(dp(8), 0, 0, 0);
        bottom.addView(apply, applyLp);

        root.addView(bottom, new LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        return root;
    }

    private void loadInitial() {
        FontStore.Item builtin = new FontStore.Item(FontStore.MODE_BUILTIN, "霞鹜文楷（内置）", null,
                FontStore.builtinTypeface(this));
        FontStore.Item def = new FontStore.Item(FontStore.MODE_DEFAULT, "跟随系统", null);
        FontStore.Item serif = new FontStore.Item(FontStore.MODE_SERIF, "系统衬线（Serif）", null);
        items.add(builtin);
        items.add(def);
        items.add(serif);

        String mode = FontStore.currentMode(this);
        String path = FontStore.currentPath(this);
        importedItems = FontStore.listImported(this);

        FontStore.Item imported = null;
        if (FontStore.MODE_FILE.equals(mode)) {
            for (FontStore.Item it : importedItems) {
                if (it.path != null && it.path.equals(path)) {
                    imported = it;
                    break;
                }
            }
            if (imported == null) {
                File f = new File(path);
                if (f.isFile()) {
                    imported = new FontStore.Item(FontStore.MODE_FILE,
                            FontStore.currentLabel(this), path);
                    importedItems.add(imported);
                }
            }
        }
        loadingItem = new FontStore.Item("loading", "正在扫描系统字体…", null);
        items.add(loadingItem);

        if (FontStore.MODE_BUILTIN.equals(mode)) {
            pending = builtin;
        } else if (FontStore.MODE_SERIF.equals(mode)) {
            pending = serif;
        } else if (FontStore.MODE_FILE.equals(mode)) {
            pending = imported != null ? imported : builtin;
        } else {
            pending = def;
        }
        preview.setTypeface(pending.typeface());
        currentLabel.setText("当前：" + FontStore.currentLabel(this));
    }

    private void applyPending() {
        if (pending == null) {
            finish();
            return;
        }
        if (FontStore.MODE_BUILTIN.equals(pending.mode)) {
            FontStore.selectBuiltin(this);
        } else if (FontStore.MODE_DEFAULT.equals(pending.mode)) {
            FontStore.selectDefault(this);
        } else if (FontStore.MODE_SERIF.equals(pending.mode)) {
            FontStore.selectSerif(this);
        } else {
            FontStore.selectFile(this, pending.path, pending.label);
        }
        Toast.makeText(this, "字体已切换：" + pending.label, Toast.LENGTH_SHORT).show();
        setResult(RESULT_OK);
        finish();
    }

    private void pickFontFile() {
        Intent intent = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        intent.addCategory(Intent.CATEGORY_OPENABLE);
        intent.setType("*/*");
        try {
            startActivityForResult(intent, REQ_IMPORT);
        } catch (Throwable t) {
            Toast.makeText(this, "没有可用的文件选择器", Toast.LENGTH_SHORT).show();
        }
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (requestCode != REQ_IMPORT || resultCode != RESULT_OK || data == null || data.getData() == null) {
            return;
        }
        Uri uri = data.getData();
        String name = queryName(uri);
        try {
            File dir = new File(getFilesDir(), "fonts");
            if (!dir.exists()) {
                dir.mkdirs();
            }
            String ext = ".ttf";
            String low = name.toLowerCase();
            if (low.endsWith(".otf")) {
                ext = ".otf";
            } else if (low.endsWith(".ttc")) {
                ext = ".ttc";
            }
            String label = name;
            int dot = label.lastIndexOf('.');
            if (dot > 0) {
                label = label.substring(0, dot);
            }
            String safe = label.replaceAll("[^\\p{L}\\p{N}_-]", "_");
            if (safe.length() == 0) {
                safe = "font";
            }
            File out = new File(dir, safe + ext);
            int seq = 1;
            while (out.exists()) {
                out = new File(dir, safe + "_" + (seq++) + ext);
            }
            InputStream in = getContentResolver().openInputStream(uri);
            if (in == null) {
                throw new Exception("open failed");
            }
            OutputStream os = new FileOutputStream(out);
            byte[] buf = new byte[32768];
            int n;
            while ((n = in.read(buf)) > 0) {
                os.write(buf, 0, n);
            }
            os.close();
            in.close();

            Typeface tf = Typeface.createFromFile(out);
            if (!FontStore.isChineseCapable(tf)) {
                out.delete();
                Toast.makeText(this, "这个字体不能显示中文，已取消", Toast.LENGTH_LONG).show();
                return;
            }
            FontStore.Item item = new FontStore.Item(FontStore.MODE_FILE, "导入：" + label, out.getAbsolutePath());
            items.add(0, item);
            importedItems.add(item);
            pending = item;
            preview.setTypeface(item.typeface());
            adapter.notifyDataSetChanged();
            Toast.makeText(this, "已导入，点「应用」生效", Toast.LENGTH_SHORT).show();
        } catch (Throwable t) {
            Toast.makeText(this, "导入失败：" + t.getMessage(), Toast.LENGTH_LONG).show();
        }
    }

    private String queryName(Uri uri) {
        String name = "font";
        Cursor c = null;
        try {
            c = getContentResolver().query(uri, null, null, null, null);
            if (c != null && c.moveToFirst()) {
                int idx = c.getColumnIndex(OpenableColumns.DISPLAY_NAME);
                if (idx >= 0) {
                    name = c.getString(idx);
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (c != null) {
                c.close();
            }
        }
        if (name == null || name.length() == 0) {
            name = "font.ttf";
        }
        return name;
    }

    private int dp(int v) {
        return (int) (v * getResources().getDisplayMetrics().density + 0.5f);
    }

    private final class FontAdapter extends BaseAdapter {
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
            FontStore.Item it = items.get(position);
            if ("header".equals(it.mode)) {
                TextView header = new TextView(FontPickerActivity.this);
                header.setText(it.label);
                header.setTextSize(12);
                header.setTextColor(V2Palette.ink2(FontPickerActivity.this));
                header.setBackgroundColor(V2Palette.paper(FontPickerActivity.this));
                header.setPadding(dp(18), dp(12), dp(18), dp(6));
                return header;
            }
            if ("loading".equals(it.mode)) {
                TextView loading = new TextView(FontPickerActivity.this);
                loading.setText(it.label);
                loading.setTextSize(14);
                loading.setTextColor(V2Palette.muted(FontPickerActivity.this));
                loading.setPadding(dp(18), dp(16), dp(18), dp(16));
                return loading;
            }

            boolean selected = pending != null && pending.mode.equals(it.mode)
                    && (it.path == null ? pending.path == null : it.path.equals(pending.path));

            LinearLayout row = new LinearLayout(FontPickerActivity.this);
            row.setOrientation(LinearLayout.VERTICAL);
            row.setPadding(dp(18), dp(10), dp(18), dp(8));
            row.setBackgroundColor(selected ? V2Palette.coralContainer(FontPickerActivity.this)
                    : V2Palette.paper(FontPickerActivity.this));

            TextView name = new TextView(FontPickerActivity.this);
            name.setText(it.label + (selected ? "   ✓" : ""));
            name.setTextSize(13);
            name.setTextColor(selected ? V2Palette.coral(FontPickerActivity.this)
                    : V2Palette.ink2(FontPickerActivity.this));
            row.addView(name);

            TextView sample = new TextView(FontPickerActivity.this);
            sample.setText("永字体 Aa 123");
            sample.setTextSize(19);
            sample.setTextColor(V2Palette.ink(FontPickerActivity.this));
            sample.setTypeface(it.typeface());
            sample.setPadding(0, dp(2), 0, 0);
            row.addView(sample);

            TextView tag = new TextView(FontPickerActivity.this);
            if (it.path != null) {
                tag.setText(it.path.startsWith("/system") || it.path.startsWith("/product") || it.path.startsWith("/system_ext")
                        ? "系统字体" : "自定义字体");
                tag.setTextSize(10);
                tag.setTextColor(V2Palette.muted(FontPickerActivity.this));
                row.addView(tag);
            }
            return row;
        }
    }
}
