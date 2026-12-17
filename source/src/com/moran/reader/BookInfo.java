package com.moran.reader;

import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Extracts a clean display title and a real author from the imported title text. */
public final class BookInfo {
    private static final Pattern P_AUTHOR = Pattern.compile("作者[：:]\\s*([^\\s（(【]+)");
    private static final Pattern P_DELIM_AUTHOR = Pattern.compile("[⊙￥]([^⊙￥]+)[⊙￥]");
    private static final Pattern P_SPACE_AUTHOR = Pattern.compile("^(.{4,})\\s+([\\u4e00-\\u9fa5·]{2,6})$");

    private BookInfo() {
    }

    public static String title(String raw) {
        if (raw == null) {
            return "";
        }
        String t = raw.trim();
        int a = t.indexOf('《');
        int b = t.lastIndexOf('》');
        if (a >= 0 && b > a) {
            t = t.substring(a + 1, b);
        } else {
            int idx = t.indexOf("作者");
            if (idx > 0) {
                t = t.substring(0, idx);
            }
            int d = firstDelimiter(t);
            if (d > 0) {
                t = t.substring(0, d);
            }
        }
        Matcher sm = P_SPACE_AUTHOR.matcher(t.trim());
        if (sm.matches()) {
            t = sm.group(1);
        }
        // Remove decorative suffixes often appended by download sites.
        t = t.replaceAll("[（(【\\[][^（(【\\[）)】\\]]{0,24}[）)】\\]]", " ");
        t = t.replaceAll("(?i)\\s*txt\\s*下载\\s*$", " ");
        t = t.replaceAll("[_\\-\\s]*(完结|完本|全本|全书完|粗校)\\s*$", " ");
        t = t.replaceAll("\\s+", " ").trim();
        if (t.length() == 0) {
            return raw.trim();
        }
        return t;
    }

    public static String author(String raw) {
        if (raw == null) {
            return "";
        }
        Matcher m = P_AUTHOR.matcher(raw);
        if (m.find()) {
            return cleanAuthor(m.group(1));
        }
        Matcher dm = P_DELIM_AUTHOR.matcher(raw);
        if (dm.find()) {
            return cleanAuthor(dm.group(1));
        }
        String t = title(raw);
        Matcher sm = P_SPACE_AUTHOR.matcher(t);
        if (sm.find()) {
            return cleanAuthor(sm.group(2));
        }
        return "";
    }

    private static int firstDelimiter(String s) {
        int p1 = s.indexOf('⊙');
        int p2 = s.indexOf('￥');
        if (p1 < 0) {
            return p2;
        }
        if (p2 < 0) {
            return p1;
        }
        return Math.min(p1, p2);
    }

    private static String cleanAuthor(String s) {
        if (s == null) {
            return "";
        }
        s = s.trim();
        s = s.replaceAll("[，,。.;；、]+$", "").trim();
        return s;
    }
}
