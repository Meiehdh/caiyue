package com.moran.reader;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.res.ColorStateList;
import android.graphics.Color;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;

import androidx.appcompat.app.AppCompatActivity;

import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/** v2.0 settings center. Only real, working entries are shown. */
public class SettingsActivity extends AppCompatActivity {
    private static final int REQ_EXPORT = 2001;
    private static final int REQ_IMPORT_BACKUP = 2002;

    private FrameLayout root;
    private ScrollView scroll;
    private LinearLayout content;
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

        root.addView(new BottomNav(this, BottomNav.TAB_SETTINGS),
                new FrameLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT,
                        ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.BOTTOM));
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
        scrollY = scroll != null ? scroll.getScrollY() : 0;
        List<Book> books = Store.INSTANCE.loadBooks(this);
        List<Folder> folders = Store.INSTANCE.loadFolders(this);
        if (books == null) {
            books = new ArrayList<>();
        }
        if (folders == null) {
            folders = new ArrayList<>();
        }
        content.removeAllViews();

        LinearLayout header = new LinearLayout(this);
        header.setOrientation(LinearLayout.VERTICAL);
        TextView title = Ui.tv(this, "设置", 30f, V2Palette.ink(this), false, true);
        header.addView(title);
        String subtitle = books.size() + " 本书 · " + folders.size() + " 个文件夹";
        TextView sub = Ui.tv(this, subtitle, 11.5f, V2Palette.ink2(this), false, false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(this, 5);
        header.addView(sub, slp);
        content.addView(header);

        // 阅读
        content.addView(groupHeader("阅读", V2Palette.leaf(this)));
        LinearLayout reading = card();
        reading.addView(row("v2_ic_tune", "字体", "阅读正文与预览",
                FontStore.currentLabel(this), new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        Intent i = new Intent();
                        i.setClassName(SettingsActivity.this, "com.moran.reader.FontPickerActivity");
                        startActivity(i);
                    }
                }, false));
        content.addView(reading);

        // 数据
        content.addView(groupHeader("数据", V2Palette.sky(this)));
        LinearLayout data = card();
        data.addView(row("v2_ic_upload", "导出备份", "书库、收藏、规则导出为 zip",
                null, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        exportBackup();
                    }
                }, false));
        data.addView(divider());
        data.addView(row("v2_ic_download", "导入备份", "从旧备份文件恢复", null,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        importBackup();
                    }
                }, false));
        content.addView(data);

        // 外观
        content.addView(groupHeader("外观", V2Palette.lavender(this)));
        LinearLayout look = card();
        look.addView(darkRow());
        look.addView(divider());
        look.addView(textureBlock());
        look.addView(divider());
        look.addView(paletteRow());
        content.addView(look);

        // 关于
        content.addView(groupHeader("关于", V2Palette.mustard(this)));
        LinearLayout about = card();
        about.addView(row("v2_ic_info", "关于彩阅", "版本 2.1.1 · 霞鹜文楷 OFL 许可 · GitHub", null,
                new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        showAbout();
                    }
                }, false));
        content.addView(about);

        content.addView(Ui.space(this, 20));
        final int target = scrollY;
        scroll.post(new Runnable() {
            @Override
            public void run() {
                scroll.scrollTo(0, target);
            }
        });
    }

    private LinearLayout card() {
        LinearLayout c = new LinearLayout(this);
        c.setOrientation(LinearLayout.VERTICAL);
        c.setBackground(Ui.rounded(this, V2Palette.card(this), 21f, V2Palette.line(this), 1f));
        c.setElevation(Ui.dp(this, 1.5f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = Ui.dp(this, 2);
        c.setLayoutParams(lp);
        return c;
    }

    private View groupHeader(String text, int color) {
        LinearLayout row = new LinearLayout(this);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout.LayoutParams rp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rp.topMargin = Ui.dp(this, 20);
        rp.bottomMargin = Ui.dp(this, 7);
        row.setLayoutParams(rp);
        View dot = new View(this);
        dot.setBackground(Ui.circle(this, color));
        row.addView(dot, new LinearLayout.LayoutParams(Ui.dp(this, 7), Ui.dp(this, 7)));
        TextView tv = Ui.tv(this, text, 13f, V2Palette.ink(this), false, true);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = Ui.dp(this, 7);
        row.addView(tv, lp);
        return row;
    }

    private View divider() {
        View v = new View(this);
        v.setBackgroundColor(V2Palette.line(this));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Math.max(1, Ui.dp(this, 1)));
        lp.leftMargin = Ui.dp(this, 58);
        v.setLayoutParams(lp);
        return v;
    }

    private View row(String iconName, String title, String subtitle, String value,
            View.OnClickListener click, boolean noChevron) {
        Context c = this;
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(c, 12), Ui.dp(c, 10), Ui.dp(c, 10), Ui.dp(c, 10));
        row.setMinimumHeight(Ui.dp(c, 54));
        row.setBackground(Ui.ripple(c, Color.TRANSPARENT, V2Palette.alpha(V2Palette.coral(c), 0.10f), 16f));
        if (click != null) {
            row.setClickable(true);
            row.setFocusable(true);
            row.setOnClickListener(click);
        }
        row.setContentDescription(title);

        View box = Ui.iconBox(c, iconName, V2Palette.coral(c), V2Palette.coralContainer(c),
                V2Palette.alpha(V2Palette.coral(c), 0.35f), 34f);
        row.addView(box, new LinearLayout.LayoutParams(Ui.dp(c, 34), Ui.dp(c, 34)));

        LinearLayout mid = new LinearLayout(c);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams midLp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        midLp.leftMargin = Ui.dp(c, 11);
        row.addView(mid, midLp);
        TextView t = Ui.tv(c, title, 13f, V2Palette.ink(c), true, false);
        mid.addView(t);
        TextView s = Ui.tv(c, subtitle, 10f, V2Palette.muted(c), false, false);
        s.setMaxLines(1);
        android.text.TextUtils.TruncateAt ell = android.text.TextUtils.TruncateAt.END;
        s.setEllipsize(ell);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(c, 2);
        mid.addView(s, slp);

        if (value != null && value.length() > 0) {
            TextView val = Ui.tv(c, value, 10.5f, V2Palette.ink2(c), false, false);
            val.setMaxLines(1);
            val.setEllipsize(ell);
            LinearLayout.LayoutParams vlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            vlp.leftMargin = Ui.dp(c, 8);
            row.addView(val, vlp);
        }
        if (!noChevron && click != null) {
            android.widget.ImageView chev = Ui.icon(c, "v2_ic_chevron", 16f,
                    V2Palette.muted(c), "进入");
            LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(Ui.dp(c, 16), Ui.dp(c, 16));
            clp.leftMargin = Ui.dp(c, 2);
            row.addView(chev, clp);
        }
        return row;
    }

    private View darkRow() {
        String mode = ThemeManager.getMode(this);
        String v = ThemeManager.MODE_ON.equals(mode) ? "开"
                : (ThemeManager.MODE_OFF.equals(mode) ? "关" : "跟随系统");
        return row("v2_ic_dark", "深色模式", "跟随系统 / 开 / 关", v, new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                showDarkDialog();
            }
        }, false);
    }

    private void showDarkDialog() {
        final String[] labels = new String[]{"跟随系统", "开", "关"};
        final String[] values = new String[]{
                ThemeManager.MODE_SYSTEM, ThemeManager.MODE_ON, ThemeManager.MODE_OFF
        };
        String current = ThemeManager.getMode(this);
        int checked = 0;
        for (int i = 0; i < values.length; i++) {
            if (values[i].equals(current)) {
                checked = i;
            }
        }
        final AlertDialog[] holder = new AlertDialog[1];
        holder[0] = new AlertDialog.Builder(this)
                .setTitle("深色模式")
                .setSingleChoiceItems(labels, checked, new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        ThemeManager.setMode(SettingsActivity.this, values[which]);
                        dialog.dismiss();
                    }
                })
                .setNegativeButton("取消", null)
                .show();
    }

    private View textureBlock() {
        final Context c = this;
        final String key = ThemeManager.KEY_UI_TEXTURE;
        final int current = ThemeManager.uiRawTexturePercent(c);

        LinearLayout block = new LinearLayout(c);
        block.setOrientation(LinearLayout.VERTICAL);
        block.setPadding(Ui.dp(c, 14), Ui.dp(c, 11), Ui.dp(c, 14), Ui.dp(c, 12));

        LinearLayout titleRow = new LinearLayout(c);
        titleRow.setOrientation(LinearLayout.HORIZONTAL);
        titleRow.setGravity(Gravity.CENTER_VERTICAL);
        TextView title = Ui.tv(c, "磨砂强度",
                13f, V2Palette.ink(c), true, false);
        titleRow.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        final TextView value = Ui.tv(c, current + "%", 11f, V2Palette.coral(c), true, false);
        titleRow.addView(value);
        block.addView(titleRow);

        final SeekBar seek = new SeekBar(c);
        seek.setMax(100);
        seek.setProgress(current);
        seek.setSplitTrack(false);
        seek.setPadding(0, 0, 0, 0);
        seek.setProgressTintList(ColorStateList.valueOf(V2Palette.coral(c)));
        seek.setThumbTintList(ColorStateList.valueOf(V2Palette.coral(c)));
        seek.setProgressBackgroundTintList(ColorStateList.valueOf(V2Palette.line(c)));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(c, 3);
        block.addView(seek, slp);
        seek.setContentDescription("磨砂强度");

        final TexturePreviewView preview = new TexturePreviewView(c);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(c, 92));
        plp.topMargin = Ui.dp(c, 4);
        block.addView(preview, plp);

        seek.setOnSeekBarChangeListener(new SeekBar.OnSeekBarChangeListener() {
            @Override
            public void onProgressChanged(SeekBar bar, int progress, boolean fromUser) {
                ThemeManager.setProgress(c, key, progress);
                value.setText(progress + "%");
                preview.setPercent(ThemeManager.effectiveTexturePercent(c, false, progress));
                root.setBackground(PaperTexture.uiBackground(SettingsActivity.this,
                        V2Palette.paper(SettingsActivity.this)));
                invalidateOverlays(content);
            }

            @Override
            public void onStartTrackingTouch(SeekBar bar) {
            }

            @Override
            public void onStopTrackingTouch(SeekBar bar) {
            }
        });
        preview.setPercent(ThemeManager.effectiveTexturePercent(c, false, current));
        return block;
    }

    private View readerTextureSwitchRow() {
        Context c = this;
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(c, 14), Ui.dp(c, 10), Ui.dp(c, 12), Ui.dp(c, 10));
        TextView title = Ui.tv(c, "阅读页纸纹", 13f, V2Palette.ink(c), true, false);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        row.addView(title, tlp);
        final Switch sw = new Switch(c);
        sw.setShowText(false);
        sw.setChecked(ThemeManager.readerTextureOn(c));
        sw.setThumbTintList(new ColorStateList(
                new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-android.R.attr.state_checked}},
                new int[]{V2Palette.coral(c), V2Palette.muted(c)}));
        sw.setTrackTintList(new ColorStateList(
                new int[][]{new int[]{android.R.attr.state_checked}, new int[]{-android.R.attr.state_checked}},
                new int[]{V2Palette.alpha(V2Palette.coral(c), 0.45f), V2Palette.line(c)}));
        sw.setContentDescription("阅读页纸纹");
        sw.setOnCheckedChangeListener(new android.widget.CompoundButton.OnCheckedChangeListener() {
            @Override
            public void onCheckedChanged(android.widget.CompoundButton buttonView, boolean isChecked) {
                ThemeManager.prefs(c).edit()
                        .putBoolean(ThemeManager.KEY_READER_TEXTURE_ON, isChecked).apply();
            }
        });
        row.addView(sw, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        row.setMinimumHeight(Ui.dp(c, 50));
        return row;
    }

    private View paletteRow() {
        Context c = this;
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(c, 14), Ui.dp(c, 12), Ui.dp(c, 12), Ui.dp(c, 12));
        LinearLayout mid = new LinearLayout(c);
        mid.setOrientation(LinearLayout.VERTICAL);
        row.addView(mid, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));
        mid.addView(Ui.tv(c, "配色", 13f, V2Palette.ink(c), true, false));
        TextView sub = Ui.tv(c, "纸感彩铅（固定色板）", 10f, V2Palette.muted(c), false, false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(c, 2);
        mid.addView(sub, slp);

        LinearLayout dots = new LinearLayout(c);
        dots.setOrientation(LinearLayout.HORIZONTAL);
        int[] colors = V2Palette.accentColors(c);
        for (int i = 0; i < colors.length; i++) {
            View dot = new View(c);
            dot.setBackground(Ui.circle(c, colors[i]));
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(Ui.dp(c, 10), Ui.dp(c, 10));
            if (i > 0) {
                lp.leftMargin = Ui.dp(c, 4);
            }
            dots.addView(dot, lp);
        }
        row.addView(dots);
        row.setMinimumHeight(Ui.dp(c, 54));
        return row;
    }

    private void showAbout() {
        String version = "2.0";
        try {
            version = getPackageManager().getPackageInfo(getPackageName(), 0).versionName;
        } catch (Throwable ignored) {
        }
        LinearLayout box = new LinearLayout(this);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(Ui.dp(this, 22), Ui.dp(this, 8), Ui.dp(this, 22), 0);
        TextView title = Ui.tv(this, "彩阅", 22f, V2Palette.ink(this), false, true);
        box.addView(title);
        TextView body = Ui.tv(this, "版本 " + version
                + "\n\n阅读字体：霞鹜文楷（内置），SIL OFL 1.1"
                + "\n\n项目地址：\nhttps://github.com/Meiehdh/caiyue", 12f,
                V2Palette.ink2(this), false, false);
        body.setLineSpacing(0f, 1.55f);
        body.setTextIsSelectable(true);
        LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        blp.topMargin = Ui.dp(this, 8);
        box.addView(body, blp);
        new AlertDialog.Builder(this)
                .setView(box)
                .setPositiveButton("打开 GitHub", new DialogInterface.OnClickListener() {
                    @Override
                    public void onClick(DialogInterface dialog, int which) {
                        try {
                            Intent i = new Intent(Intent.ACTION_VIEW,
                                    Uri.parse("https://github.com/Meiehdh/caiyue"));
                            startActivity(i);
                        } catch (Throwable t) {
                            Toast.makeText(SettingsActivity.this, "没有可用的浏览器",
                                    Toast.LENGTH_SHORT).show();
                        }
                    }
                })
                .setNegativeButton("关闭", null)
                .show();
    }

    private void exportBackup() {
        String name = "CaiYue-backup-"
                + new SimpleDateFormat("yyyyMMdd-HHmm", Locale.US).format(new Date()) + ".zip";
        Intent i = new Intent(Intent.ACTION_CREATE_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("application/zip");
        i.putExtra(Intent.EXTRA_TITLE, name);
        startActivityForResult(i, REQ_EXPORT);
    }

    private void importBackup() {
        Intent i = new Intent(Intent.ACTION_OPEN_DOCUMENT);
        i.addCategory(Intent.CATEGORY_OPENABLE);
        i.setType("*/*");
        i.putExtra(Intent.EXTRA_MIME_TYPES, new String[]{
                "application/zip", "application/x-zip-compressed", "application/octet-stream"
        });
        startActivityForResult(i, REQ_IMPORT_BACKUP);
    }

    @Override
    protected void onActivityResult(int requestCode, int resultCode, Intent data) {
        super.onActivityResult(requestCode, resultCode, data);
        if (resultCode != RESULT_OK || data == null || data.getData() == null) {
            return;
        }
        AppBridge.Outcome out = null;
        if (requestCode == REQ_EXPORT) {
            out = AppBridge.exportBackup(this, data.getData());
        } else if (requestCode == REQ_IMPORT_BACKUP) {
            out = AppBridge.importBackup(this, data.getData());
        }
        if (out != null) {
            Toast.makeText(this, out.message == null || out.message.length() == 0
                    ? (out.ok ? "操作成功" : "操作失败") : out.message, Toast.LENGTH_LONG).show();
            if (requestCode == REQ_IMPORT_BACKUP) {
                reload();
            }
        }
    }

    private static void invalidateOverlays(View v) {
        if (v == null) {
            return;
        }
        if (v instanceof TextureOverlayView) {
            v.invalidate();
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                invalidateOverlays(g.getChildAt(i));
            }
        }
    }
}
