package com.moran.reader;

import android.content.Context;
import android.net.Uri;
import java.lang.reflect.Field;
import java.lang.reflect.Method;

/** Reflection bridge to the v1.9 Kotlin singletons whose method is named "import". */
public final class AppBridge {
    public static final class Outcome {
        public final boolean ok;
        public final String message;

        Outcome(boolean ok, String message) {
            this.ok = ok;
            this.message = message;
        }
    }

    private AppBridge() {
    }

    public static boolean importBook(Context ctx, Uri uri, String folderId) {
        try {
            Class<?> c = Class.forName("com.moran.reader.Importer");
            Object inst = c.getField("INSTANCE").get(null);
            Method m = c.getMethod("import", Context.class, Uri.class, String.class);
            Object r = m.invoke(inst, ctx, uri, folderId);
            return r instanceof Boolean && ((Boolean) r).booleanValue();
        } catch (Throwable t) {
            return false;
        }
    }

    public static Outcome exportBackup(Context ctx, Uri uri) {
        return callBackup("export", ctx, uri);
    }

    public static Outcome importBackup(Context ctx, Uri uri) {
        return callBackup("import", ctx, uri);
    }

    private static Outcome callBackup(String method, Context ctx, Uri uri) {
        try {
            Class<?> c = Class.forName("com.moran.reader.Backup");
            Object inst = c.getField("INSTANCE").get(null);
            Method m = c.getMethod(method, Context.class, Uri.class);
            Object r = m.invoke(inst, ctx, uri);
            if (r == null) {
                return new Outcome(false, "备份服务没有返回结果");
            }
            Class<?> rc = r.getClass();
            boolean ok = false;
            String msg = "";
            try {
                ok = ((Boolean) rc.getMethod("getOk").invoke(r)).booleanValue();
            } catch (Throwable ignored) {
            }
            try {
                Object o = rc.getMethod("getMessage").invoke(r);
                msg = o == null ? "" : String.valueOf(o);
            } catch (Throwable ignored) {
            }
            return new Outcome(ok, msg);
        } catch (Throwable t) {
            return new Outcome(false, "操作失败：" + t.getMessage());
        }
    }
}
