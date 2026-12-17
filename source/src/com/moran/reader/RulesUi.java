package com.moran.reader;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.graphics.Color;
import android.text.Editable;
import android.text.InputType;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

import java.util.ArrayList;
import java.util.List;
import java.util.Locale;
import java.util.Random;
import java.util.UUID;

import kotlin.Unit;
import kotlin.jvm.functions.Function0;

/** v2.0 rule manager: M3 colored sections and a random color picker. */
public final class RulesUi {
    public static final RulesUi INSTANCE = new RulesUi();
    private static final String[] PRESETS = new String[]{
            "#D32F2F", "#1976D2", "#388E3C", "#F57C00",
            "#7B1FA2", "#0097A7", "#5D4037", "#000000"
    };
    private static final Random RND = new Random();

    private RulesUi() {
    }

    public void show(final Activity activity, final String bookId, final Function0<Unit> onChanged) {
        List<Rule> all = Store.INSTANCE.loadRules(activity);
        if (all == null) {
            all = new ArrayList<>();
        }
        final List<Rule> visible = new ArrayList<>();
        for (Rule r : all) {
            if (r == null) {
                continue;
            }
            if (r.getBookId() == null || r.getBookId().equals(bookId)) {
                visible.add(r);
            }
        }
        Context c = activity;
        LinearLayout box = new LinearLayout(c);
        box.setOrientation(LinearLayout.VERTICAL);
        box.setPadding(Ui.dp(c, 18), Ui.dp(c, 8), Ui.dp(c, 18), 0);
        final AlertDialog[] dialogRef = new AlertDialog[1];
        if (visible.isEmpty()) {
            TextView empty = Ui.tv(c, "还没有染色规则，点「新增」创建第一条。", 12f,
                    V2Palette.ink2(c), false, false);
            empty.setPadding(Ui.dp(c, 4), Ui.dp(c, 18), Ui.dp(c, 4), Ui.dp(c, 18));
            box.addView(empty);
        } else {
            for (final Rule r : visible) {
                box.addView(ruleRow(c, r, new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (dialogRef[0] != null) {
                            dialogRef[0].dismiss();
                        }
                        edit(activity, r, bookId, onChanged);
                    }
                }));
            }
        }
        ScrollView scroll = new ScrollView(c);
        scroll.addView(box);
        final AlertDialog dlg = new AlertDialog.Builder(c)
                .setTitle("染色规则（点一条可编辑）")
                .setView(scroll)
                .setPositiveButton("新增", null)
                .setNegativeButton("关闭", null)
                .create();
        dialogRef[0] = dlg;
        dlg.setOnShowListener(new DialogInterface.OnShowListener() {
            @Override
            public void onShow(DialogInterface dialogInterface) {
                dlg.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        dlg.dismiss();
                        edit(activity, null, bookId, onChanged);
                    }
                });
            }
        });
        dlg.show();
    }

    private View ruleRow(Context c, final Rule r, View.OnClickListener click) {
        LinearLayout row = new LinearLayout(c);
        row.setOrientation(LinearLayout.HORIZONTAL);
        row.setGravity(Gravity.CENTER_VERTICAL);
        row.setPadding(Ui.dp(c, 12), Ui.dp(c, 10), Ui.dp(c, 12), Ui.dp(c, 10));
        row.setBackground(Ui.ripple(c, V2Palette.card(c),
                V2Palette.alpha(V2Palette.teal(c), 0.10f), 16f, V2Palette.line(c), 1f));
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.topMargin = Ui.dp(c, 8);
        row.setLayoutParams(rlp);
        row.setClickable(true);
        row.setFocusable(true);
        row.setOnClickListener(click);

        int color = parse(r.getColor(), V2Palette.coral(c));
        View swatch = new View(c);
        swatch.setBackground(Ui.rounded(c, color, 8f, V2Palette.line(c), 1f));
        row.addView(swatch, new LinearLayout.LayoutParams(Ui.dp(c, 28), Ui.dp(c, 28)));

        LinearLayout mid = new LinearLayout(c);
        mid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams mlp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        mlp.leftMargin = Ui.dp(c, 10);
        row.addView(mid, mlp);
        TextView pattern = Ui.tv(c, r.getPattern() == null ? "" : r.getPattern(), 13f,
                V2Palette.ink(c), true, false);
        pattern.setMaxLines(1);
        pattern.setEllipsize(TextUtils.TruncateAt.END);
        mid.addView(pattern);
        String scope = r.getBookId() == null ? "全部书籍" : "仅当前书籍";
        String state = r.getEnabled() ? "已启用" : "已停用";
        TextView sub = Ui.tv(c, state + " · " + scope + " · " + (r.getColor() == null ? "" : r.getColor()),
                10.5f, V2Palette.muted(c), false, false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(c, 2);
        mid.addView(sub, slp);

        row.addView(Ui.icon(c, "v2_ic_chevron", 16f, V2Palette.muted(c), "编辑"),
                new LinearLayout.LayoutParams(Ui.dp(c, 16), Ui.dp(c, 16)));
        return row;
    }

    private void edit(final Activity activity, final Rule rule, final String bookId,
            final Function0<Unit> onChanged) {
        final Context c = activity;
        LinearLayout content = new LinearLayout(c);
        content.setOrientation(LinearLayout.VERTICAL);
        content.setPadding(Ui.dp(c, 18), Ui.dp(c, 8), Ui.dp(c, 18), 0);

        // pattern
        LinearLayout patternCard = section(c, "匹配规则", V2Palette.teal(c),
                V2Palette.tealContainer(c));
        final EditText pattern = input(c, "关键词或正则，例如：魔法少女 或 (鲁智深|林冲)");
        pattern.setSingleLine(true);
        pattern.setText(rule == null || rule.getPattern() == null ? "" : rule.getPattern());
        patternCard.addView(pattern, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        TextView helper = Ui.tv(c, "支持正则；一条规则里可用 (甲|乙|丙) 同时匹配多个词。重叠时以最长匹配优先。",
                10.5f, V2Palette.ink2(c), false, false);
        helper.setLineSpacing(0f, 1.4f);
        LinearLayout.LayoutParams hlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        hlp.topMargin = Ui.dp(c, 6);
        patternCard.addView(helper, hlp);
        content.addView(patternCard);

        // color
        int initial = parse(rule == null ? PRESETS[0] : (rule.getColor() == null ? PRESETS[0] : rule.getColor()),
                V2Palette.coral(c));
        LinearLayout colorCard = section(c, "文字颜色", V2Palette.mustard(c),
                V2Palette.mustardContainer(c));
        final View preview = new View(c);
        preview.setBackground(Ui.rounded(c, initial, 12f, V2Palette.line(c), 1f));
        LinearLayout topRow = new LinearLayout(c);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        topRow.setGravity(Gravity.CENTER_VERTICAL);
        colorCard.addView(topRow, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        topRow.addView(preview, new LinearLayout.LayoutParams(Ui.dp(c, 36), Ui.dp(c, 36)));
        final EditText hex = input(c, "#RRGGBB 或 #RGB");
        hex.setSingleLine(true);
        hex.setText(rule == null || rule.getColor() == null ? PRESETS[0] : rule.getColor());
        LinearLayout.LayoutParams hxlp = new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        hxlp.leftMargin = Ui.dp(c, 10);
        topRow.addView(hex, hxlp);

        TextView presetLabel = Ui.tv(c, "常用颜色", 11f, V2Palette.ink2(c), true, false);
        LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        plp.topMargin = Ui.dp(c, 10);
        colorCard.addView(presetLabel, plp);
        LinearLayout presets = new LinearLayout(c);
        presets.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams prlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        prlp.topMargin = Ui.dp(c, 6);
        colorCard.addView(presets, prlp);
        for (final String p : PRESETS) {
            View dot = new View(c);
            dot.setBackground(Ui.circle(c, parse(p, V2Palette.coral(c))));
            dot.setClickable(true);
            dot.setFocusable(true);
            dot.setContentDescription("使用颜色 " + p);
            dot.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    hex.setText(p);
                    hex.setSelection(hex.getText().length());
                }
            });
            LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(Ui.dp(c, 28), Ui.dp(c, 28));
            dlp.rightMargin = Ui.dp(c, 6);
            presets.addView(dot, dlp);
        }

        TextView randomLabel = Ui.tv(c, "随机取色（点击色块填入）", 11f, V2Palette.ink2(c), true, false);
        LinearLayout.LayoutParams rllp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rllp.topMargin = Ui.dp(c, 12);
        colorCard.addView(randomLabel, rllp);
        final LinearLayout randomGrid = new LinearLayout(c);
        randomGrid.setOrientation(LinearLayout.VERTICAL);
        LinearLayout.LayoutParams rglp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rglp.topMargin = Ui.dp(c, 4);
        colorCard.addView(randomGrid, rglp);
        fillRandomPalette(c, randomGrid, hex);
        TextView shuffle = textButton(c, "换一批", V2Palette.coral(c));
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = Ui.dp(c, 4);
        colorCard.addView(shuffle, slp);
        final Runnable refresh = new Runnable() {
            @Override
            public void run() {
                fillRandomPalette(c, randomGrid, hex);
            }
        };
        shuffle.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                refresh.run();
            }
        });
        content.addView(colorCard);

        hex.addTextChangedListener(new TextWatcher() {
            @Override
            public void beforeTextChanged(CharSequence s, int start, int count, int after) {
            }

            @Override
            public void onTextChanged(CharSequence s, int start, int before, int count) {
            }

            @Override
            public void afterTextChanged(Editable s) {
                String h = normalizeHex(s.toString());
                if (h != null) {
                    preview.setBackground(Ui.rounded(c, Color.parseColor(h), 12f,
                            V2Palette.line(c), 1f));
                }
            }
        });

        // scope
        LinearLayout scopeCard = section(c, "范围", V2Palette.lavender(c),
                V2Palette.lavenderContainer(c));
        final CheckBox bold = new CheckBox(c);
        bold.setText("加粗");
        bold.setTextColor(V2Palette.ink(c));
        bold.setChecked(rule != null && rule.getBold());
        scopeCard.addView(bold);
        final CheckBox onlyThis = new CheckBox(c);
        onlyThis.setText("只在当前这本书生效（不勾选 = 全部书籍）");
        onlyThis.setTextColor(V2Palette.ink(c));
        onlyThis.setChecked(rule != null && rule.getBookId() != null);
        scopeCard.addView(onlyThis);
        content.addView(scopeCard);

        ScrollView scroll = new ScrollView(c);
        scroll.addView(content);
        final AlertDialog dlg = new AlertDialog.Builder(c)
                .setTitle(rule == null ? "新增染色规则" : "编辑规则")
                .setView(scroll)
                .setPositiveButton("保存", null)
                .setNegativeButton("取消", null)
                .setNeutralButton(rule == null ? null : "删除", null)
                .create();
        if (rule != null) {
            dlg.setOnShowListener(new DialogInterface.OnShowListener() {
                @Override
                public void onShow(DialogInterface dialogInterface) {
                    Button del = dlg.getButton(AlertDialog.BUTTON_NEUTRAL);
                    if (del != null) {
                        del.setOnClickListener(new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                try {
                                    List<Rule> all = Store.INSTANCE.loadRules(c);
                                    if (all != null) {
                                        List<Rule> out = new ArrayList<>();
                                        for (Rule x : all) {
                                            if (rule.getId() == null || !rule.getId().equals(x.getId())) {
                                                out.add(x);
                                            }
                                        }
                                        Store.INSTANCE.saveRules(c, out);
                                    }
                                    dlg.dismiss();
                                    if (onChanged != null) {
                                        onChanged.invoke();
                                    }
                                } catch (Throwable t) {
                                    Toast.makeText(c, "删除失败：" + t.getMessage(),
                                            Toast.LENGTH_SHORT).show();
                                }
                            }
                        });
                    }
                    Button save = dlg.getButton(AlertDialog.BUTTON_POSITIVE);
                    if (save != null) {
                        save.setOnClickListener(new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                String p = pattern.getText().toString().trim();
                                if (p.length() == 0) {
                                    pattern.setError("请输入关键词或正则");
                                    return;
                                }
                                String color = normalizeHex(hex.getText().toString());
                                if (color == null) {
                                    hex.setError("请输入 #RRGGBB 或 #RGB");
                                    return;
                                }
                                try {
                                    List<Rule> all = Store.INSTANCE.loadRules(c);
                                    if (all == null) {
                                        all = new ArrayList<>();
                                    }
                                    if (rule == null) {
                                        all.add(new Rule(UUID.randomUUID().toString().replace("-", ""),
                                                p, color, "", bold.isChecked(),
                                                onlyThis.isChecked() ? bookId : null, true));
                                    } else {
                                        for (Rule x : all) {
                                            if (rule.getId() != null && rule.getId().equals(x.getId())) {
                                                x.setPattern(p);
                                                x.setColor(color);
                                                x.setBold(bold.isChecked());
                                                x.setBookId(onlyThis.isChecked() ? bookId : null);
                                                break;
                                            }
                                        }
                                    }
                                    Store.INSTANCE.saveRules(c, all);
                                    dlg.dismiss();
                                    if (onChanged != null) {
                                        onChanged.invoke();
                                    }
                                } catch (Throwable t) {
                                    Toast.makeText(c, "保存失败：" + t.getMessage(),
                                            Toast.LENGTH_SHORT).show();
                                }
                            }
                        });
                    }
                }
            });
        } else {
            dlg.setOnShowListener(new DialogInterface.OnShowListener() {
                @Override
                public void onShow(DialogInterface dialogInterface) {
                    Button save = dlg.getButton(AlertDialog.BUTTON_POSITIVE);
                    if (save != null) {
                        save.setOnClickListener(new View.OnClickListener() {
                            @Override
                            public void onClick(View v) {
                                String p = pattern.getText().toString().trim();
                                if (p.length() == 0) {
                                    pattern.setError("请输入关键词或正则");
                                    return;
                                }
                                String color = normalizeHex(hex.getText().toString());
                                if (color == null) {
                                    hex.setError("请输入 #RRGGBB 或 #RGB");
                                    return;
                                }
                                try {
                                    List<Rule> all = Store.INSTANCE.loadRules(c);
                                    if (all == null) {
                                        all = new ArrayList<>();
                                    }
                                    all.add(new Rule(UUID.randomUUID().toString().replace("-", ""),
                                            p, color, "", bold.isChecked(),
                                            onlyThis.isChecked() ? bookId : null, true));
                                    Store.INSTANCE.saveRules(c, all);
                                    dlg.dismiss();
                                    if (onChanged != null) {
                                        onChanged.invoke();
                                    }
                                } catch (Throwable t) {
                                    Toast.makeText(c, "保存失败：" + t.getMessage(),
                                            Toast.LENGTH_SHORT).show();
                                }
                            }
                        });
                    }
                }
            });
        }
        dlg.show();
    }

    private static void fillRandomPalette(Context c, LinearLayout grid, final EditText hexInput) {
        grid.removeAllViews();
        for (int rowIndex = 0; rowIndex < 2; rowIndex++) {
            LinearLayout row = new LinearLayout(c);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
            for (int col = 0; col < 4; col++) {
                final String color = randomHex();
                LinearLayout cell = new LinearLayout(c);
                cell.setOrientation(LinearLayout.VERTICAL);
                cell.setGravity(Gravity.CENTER_HORIZONTAL);
                cell.setPadding(Ui.dp(c, 3), Ui.dp(c, 4), Ui.dp(c, 3), Ui.dp(c, 4));
                cell.setClickable(true);
                cell.setFocusable(true);
                cell.setContentDescription("随机颜色 " + color);
                cell.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        hexInput.setText(color);
                        hexInput.setSelection(hexInput.getText().length());
                    }
                });
                View swatch = new View(c);
                swatch.setBackground(Ui.rounded(c, Color.parseColor(color), 10f,
                        V2Palette.line(c), 1f));
                cell.addView(swatch, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, Ui.dp(c, 32)));
                TextView tv = Ui.tv(c, color, 9f, V2Palette.ink2(c), false, false);
                tv.setGravity(Gravity.CENTER);
                LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                tlp.topMargin = Ui.dp(c, 3);
                cell.addView(tv, tlp);
                LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
                row.addView(cell, clp);
            }
            grid.addView(row);
        }
    }

    private static String randomHex() {
        float h = RND.nextFloat() * 360f;
        float s = 0.55f + RND.nextFloat() * 0.30f;
        float v = 0.45f + RND.nextFloat() * 0.35f;
        int color = Color.HSVToColor(new float[]{h, s, v});
        return String.format(Locale.US, "#%06X", color & 0xFFFFFF);
    }

    private static String normalizeHex(String s) {
        if (s == null) {
            return null;
        }
        String x = s.trim();
        if (x.length() == 0) {
            return null;
        }
        if (!x.startsWith("#")) {
            x = "#" + x;
        }
        if (x.length() == 4) {
            char a = x.charAt(1);
            char b = x.charAt(2);
            char c = x.charAt(3);
            x = new String(new char[]{'#', a, a, b, b, c, c});
        }
        if (x.length() != 7 || !x.matches("#[0-9a-fA-F]{6}")) {
            return null;
        }
        return x.toUpperCase(Locale.US);
    }

    private static LinearLayout section(Context c, String title, int accent, int background) {
        LinearLayout card = new LinearLayout(c);
        card.setOrientation(LinearLayout.VERTICAL);
        card.setPadding(Ui.dp(c, 12), Ui.dp(c, 10), Ui.dp(c, 12), Ui.dp(c, 12));
        card.setBackground(Ui.rounded(c, background, 18f, V2Palette.line(c), 1f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.topMargin = Ui.dp(c, 10);
        card.setLayoutParams(lp);
        LinearLayout head = new LinearLayout(c);
        head.setOrientation(LinearLayout.HORIZONTAL);
        head.setGravity(Gravity.CENTER_VERTICAL);
        View bar = new View(c);
        bar.setBackground(Ui.rounded(c, accent, 2f, 0, 0));
        head.addView(bar, new LinearLayout.LayoutParams(Ui.dp(c, 4), Ui.dp(c, 18)));
        TextView tv = Ui.tv(c, title, 13f, V2Palette.ink(c), true, false);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.leftMargin = Ui.dp(c, 7);
        head.addView(tv, tlp);
        card.addView(head);
        return card;
    }

    private static EditText input(Context c, String hint) {
        EditText e = new EditText(c);
        e.setHint(hint);
        e.setTextColor(V2Palette.ink(c));
        e.setHintTextColor(V2Palette.muted(c));
        e.setTextSize(14f);
        e.setBackground(Ui.rounded(c, V2Palette.card(c), 12f, V2Palette.line(c), 1f));
        e.setPadding(Ui.dp(c, 10), Ui.dp(c, 9), Ui.dp(c, 10), Ui.dp(c, 9));
        e.setInputType(InputType.TYPE_CLASS_TEXT);
        return e;
    }

    private static TextView textButton(Context c, String text, int color) {
        TextView t = Ui.tv(c, text, 12f, color, true, false);
        t.setPadding(Ui.dp(c, 6), Ui.dp(c, 6), Ui.dp(c, 6), Ui.dp(c, 6));
        t.setClickable(true);
        t.setFocusable(true);
        t.setBackground(Ui.ripple(c, Color.TRANSPARENT,
                V2Palette.alpha(color, 0.20f), 12f));
        return t;
    }

    private static int parse(String s, int fallback) {
        try {
            return Color.parseColor(s);
        } catch (Throwable t) {
            return fallback;
        }
    }
}
