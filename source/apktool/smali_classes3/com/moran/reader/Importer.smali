.class public final Lcom/moran/reader/Importer;
.super Ljava/lang/Object;
.source "Importer.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nImporter.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Importer.kt\ncom/moran/reader/Importer\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,92:1\n1#2:93\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0018\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u0008J \u0010\t\u001a\u00020\n2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0008\u0010\u000b\u001a\u0004\u0018\u00010\u0004J\u0018\u0010\u000c\u001a\u00020\r2\u0006\u0010\u000e\u001a\u00020\u000f2\u0006\u0010\u0010\u001a\u00020\u000fH\u0002\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/moran/reader/Importer;",
        "",
        "()V",
        "displayName",
        "",
        "ctx",
        "Landroid/content/Context;",
        "uri",
        "Landroid/net/Uri;",
        "import",
        "",
        "folderId",
        "unzip",
        "",
        "zip",
        "Ljava/io/File;",
        "outDir",
        "app_debug"
    }
    k = 0x1
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final INSTANCE:Lcom/moran/reader/Importer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moran/reader/Importer;

    invoke-direct {v0}, Lcom/moran/reader/Importer;-><init>()V

    sput-object v0, Lcom/moran/reader/Importer;->INSTANCE:Lcom/moran/reader/Importer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final unzip(Ljava/io/File;Ljava/io/File;)V
    .locals 16
    .param p1, "zip"    # Ljava/io/File;
    .param p2, "outDir"    # Ljava/io/File;

    .line 73
    const-string v0, "getCanonicalPath(...)"

    new-instance v1, Ljava/util/zip/ZipInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    move-object/from16 v3, p1

    invoke-direct {v2, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v2, Ljava/io/InputStream;

    instance-of v4, v2, Ljava/io/BufferedInputStream;

    if-eqz v4, :cond_0

    check-cast v2, Ljava/io/BufferedInputStream;

    goto :goto_0

    :cond_0
    new-instance v4, Ljava/io/BufferedInputStream;

    const/16 v5, 0x2000

    invoke-direct {v4, v2, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    move-object v2, v4

    :goto_0
    check-cast v2, Ljava/io/InputStream;

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v1, Ljava/io/Closeable;

    :try_start_0
    move-object v2, v1

    check-cast v2, Ljava/util/zip/ZipInputStream;

    .local v2, "zis":Ljava/util/zip/ZipInputStream;
    const/4 v4, 0x0

    .line 74
    .local v4, "$i$a$-use-Importer$unzip$1":I
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v5

    .line 75
    .local v5, "entry":Ljava/util/zip/ZipEntry;
    :goto_1
    const/4 v6, 0x0

    if-eqz v5, :cond_4

    .line 76
    new-instance v7, Ljava/io/File;

    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    move-object/from16 v9, p2

    :try_start_1
    invoke-direct {v7, v9, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 77
    .local v7, "target":Ljava/io/File;
    invoke-virtual {v7}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v11, 0x2

    const/4 v12, 0x0

    invoke-static {v8, v10, v12, v11, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1

    .line 78
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v6

    move-object v5, v6

    .line 79
    goto :goto_1

    .line 81
    :cond_1
    invoke-virtual {v5}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_2

    .line 82
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    goto :goto_2

    .line 84
    :cond_2
    invoke-virtual {v7}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ljava/io/File;->mkdirs()Z

    :cond_3
    new-instance v8, Ljava/io/FileOutputStream;

    .line 85
    invoke-direct {v8, v7}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v8, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    move-object v10, v8

    check-cast v10, Ljava/io/FileOutputStream;

    .line 93
    .local v10, "out":Ljava/io/FileOutputStream;
    const/4 v13, 0x0

    .line 85
    .local v13, "$i$a$-use-Importer$unzip$1$1":I
    move-object v14, v2

    check-cast v14, Ljava/io/InputStream;

    move-object v15, v10

    check-cast v15, Ljava/io/OutputStream;

    invoke-static {v14, v15, v12, v11, v6}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .end local v10    # "out":Ljava/io/FileOutputStream;
    .end local v13    # "$i$a$-use-Importer$unzip$1$1":I
    :try_start_3
    invoke-static {v8, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 87
    :goto_2
    invoke-virtual {v2}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v6
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move-object v5, v6

    .end local v7    # "target":Ljava/io/File;
    goto :goto_1

    .line 85
    .restart local v7    # "target":Ljava/io/File;
    :catchall_0
    move-exception v0

    move-object v6, v0

    .end local v2    # "zis":Ljava/util/zip/ZipInputStream;
    .end local v4    # "$i$a$-use-Importer$unzip$1":I
    .end local v5    # "entry":Ljava/util/zip/ZipEntry;
    .end local v7    # "target":Ljava/io/File;
    .end local p1    # "zip":Ljava/io/File;
    .end local p2    # "outDir":Ljava/io/File;
    :try_start_4
    throw v6
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .restart local v2    # "zis":Ljava/util/zip/ZipInputStream;
    .restart local v4    # "$i$a$-use-Importer$unzip$1":I
    .restart local v5    # "entry":Ljava/util/zip/ZipEntry;
    .restart local v7    # "target":Ljava/io/File;
    .restart local p1    # "zip":Ljava/io/File;
    .restart local p2    # "outDir":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object v10, v0

    :try_start_5
    invoke-static {v8, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "zip":Ljava/io/File;
    .end local p2    # "outDir":Ljava/io/File;
    throw v10

    .line 89
    .end local v7    # "target":Ljava/io/File;
    .restart local p1    # "zip":Ljava/io/File;
    .restart local p2    # "outDir":Ljava/io/File;
    :cond_4
    move-object/from16 v9, p2

    .end local v2    # "zis":Ljava/util/zip/ZipInputStream;
    .end local v4    # "$i$a$-use-Importer$unzip$1":I
    .end local v5    # "entry":Ljava/util/zip/ZipEntry;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 73
    invoke-static {v1, v6}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 90
    return-void

    .line 73
    :catchall_2
    move-exception v0

    goto :goto_3

    :catchall_3
    move-exception v0

    move-object/from16 v9, p2

    :goto_3
    move-object v2, v0

    .end local p1    # "zip":Ljava/io/File;
    .end local p2    # "outDir":Ljava/io/File;
    :try_start_6
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    .restart local p1    # "zip":Ljava/io/File;
    .restart local p2    # "outDir":Ljava/io/File;
    :catchall_4
    move-exception v0

    move-object v4, v0

    invoke-static {v1, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
.end method


# virtual methods
.method public final displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;
    .locals 7
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    invoke-virtual {p2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 14
    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p2

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    if-eqz v0, :cond_1

    check-cast v0, Ljava/io/Closeable;

    :try_start_0
    move-object v1, v0

    check-cast v1, Landroid/database/Cursor;

    .local v1, "c":Landroid/database/Cursor;
    const/4 v2, 0x0

    .line 15
    .local v2, "$i$a$-use-Importer$displayName$1":I
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    .line 16
    const-string v3, "_display_name"

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v3

    .line 17
    .local v3, "idx":I
    if-ltz v3, :cond_0

    invoke-interface {v1, v3}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "c":Landroid/database/Cursor;
    .end local v2    # "$i$a$-use-Importer$displayName$1":I
    .end local v3    # "idx":I
    invoke-static {v0, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    return-object v5

    .line 19
    .restart local v1    # "c":Landroid/database/Cursor;
    .restart local v2    # "$i$a$-use-Importer$displayName$1":I
    :cond_0
    nop

    .end local v1    # "c":Landroid/database/Cursor;
    .end local v2    # "$i$a$-use-Importer$displayName$1":I
    :try_start_1
    sget-object v1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 14
    invoke-static {v0, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :try_start_2
    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2

    .line 21
    :cond_1
    :goto_0
    invoke-virtual {p2}, Landroid/net/Uri;->getLastPathSegment()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final import(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Z
    .locals 23
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;
    .param p3, "folderId"    # Ljava/lang/String;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v0, "ctx"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "uri"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 24
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p0

    check-cast v0, Lcom/moran/reader/Importer;

    move-object v4, v0

    .local v4, "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    const/4 v5, 0x0

    .line 25
    .local v5, "$i$a$-runCatching-Importer$import$1":I
    invoke-virtual {v4, v1, v2}, Lcom/moran/reader/Importer;->displayName(Landroid/content/Context;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "book"

    :cond_0
    move-object v6, v0

    .line 26
    .local v6, "name":Ljava/lang/String;
    const-string v0, ""

    const/16 v7, 0x2e

    invoke-static {v6, v7, v0}, Lkotlin/text/StringsKt;->substringAfterLast(Ljava/lang/String;CLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "toLowerCase(...)"

    invoke-static {v0, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v8, v0

    .line 27
    .local v8, "ext":Ljava/lang/String;
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v9

    const-string v0, "toString(...)"

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v10, "-"

    const-string v11, ""

    const/4 v13, 0x4

    const/4 v14, 0x0

    const/4 v12, 0x0

    invoke-static/range {v9 .. v14}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v0

    .line 28
    .local v15, "id":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v9

    const-string v10, "books"

    invoke-direct {v0, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v9, v0

    .line 93
    .local v9, "$this$import_u24lambda_u248_u24lambda_u241":Ljava/io/File;
    const/4 v10, 0x0

    .line 28
    .local v10, "$i$a$-apply-Importer$import$1$base$1":I
    invoke-virtual {v9}, Ljava/io/File;->mkdirs()Z

    .end local v9    # "$this$import_u24lambda_u248_u24lambda_u241":Ljava/io/File;
    .end local v10    # "$i$a$-apply-Importer$import$1$base$1":I
    move-object v14, v0

    .line 30
    .local v14, "base":Ljava/io/File;
    const-string v0, "epub"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_f

    const/16 v19, 0x1

    const-string v9, "getAbsolutePath(...)"

    const/4 v10, 0x2

    const/4 v11, 0x0

    if-eqz v0, :cond_4

    .line 31
    :try_start_1
    new-instance v0, Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ".epub"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v14, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v13, v0

    .line 32
    .local v13, "zip":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_3

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_e

    :try_start_2
    move-object v0, v12

    check-cast v0, Ljava/io/InputStream;

    move-object/from16 v16, v0

    .local v16, "input":Ljava/io/InputStream;
    const/16 v17, 0x0

    .local v17, "$i$a$-use-Importer$import$1$1":I
    new-instance v0, Ljava/io/FileOutputStream;

    .line 33
    invoke-direct {v0, v13}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v7, v0

    check-cast v7, Ljava/io/Closeable;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_5

    :try_start_3
    move-object v0, v7

    check-cast v0, Ljava/io/FileOutputStream;

    .line 93
    .local v0, "it":Ljava/io/FileOutputStream;
    const/16 v20, 0x0

    .line 33
    .local v20, "$i$a$-use-Importer$import$1$1$1":I
    invoke-static/range {v16 .. v16}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v3, v0

    check-cast v3, Ljava/io/OutputStream;
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move/from16 v21, v5

    move-object/from16 v5, v16

    const/4 v2, 0x0

    .end local v16    # "input":Ljava/io/InputStream;
    .local v5, "input":Ljava/io/InputStream;
    .local v21, "$i$a$-runCatching-Importer$import$1":I
    :try_start_4
    invoke-static {v5, v3, v2, v10, v11}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .end local v0    # "it":Ljava/io/FileOutputStream;
    .end local v20    # "$i$a$-use-Importer$import$1$1$1":I
    :try_start_5
    invoke-static {v7, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 32
    .end local v5    # "input":Ljava/io/InputStream;
    .end local v17    # "$i$a$-use-Importer$import$1$1":I
    :try_start_6
    invoke-static {v12, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 35
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v14, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 36
    .local v0, "dir":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 37
    invoke-direct {v4, v13, v0}, Lcom/moran/reader/Importer;->unzip(Ljava/io/File;Ljava/io/File;)V

    .line 38
    invoke-virtual {v13}, Ljava/io/File;->delete()Z

    .line 39
    sget-object v2, Lcom/moran/reader/EpubParser;->INSTANCE:Lcom/moran/reader/EpubParser;

    invoke-virtual {v2, v0}, Lcom/moran/reader/EpubParser;->parse(Ljava/io/File;)Lcom/moran/reader/EpubParser$Epub;

    move-result-object v2

    if-nez v2, :cond_1

    const/4 v2, 0x0

    return v2

    .line 40
    .local v2, "parsed":Lcom/moran/reader/EpubParser$Epub;
    :cond_1
    nop

    .line 41
    nop

    .line 42
    invoke-virtual {v2}, Lcom/moran/reader/EpubParser$Epub;->getTitle()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 93
    const/4 v3, 0x0

    .line 42
    .local v3, "$i$a$-ifBlank-Importer$import$1$book$1":I
    const/16 v5, 0x2e

    invoke-static {v6, v5, v11, v10, v11}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    move-object v3, v5

    .end local v3    # "$i$a$-ifBlank-Importer$import$1$book$1":I
    :cond_2
    move-object v11, v3

    check-cast v11, Ljava/lang/String;

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    const-string v3, "epub"

    .line 40
    nop

    .line 45
    nop

    .line 40
    new-instance v5, Lcom/moran/reader/Book;

    const/4 v7, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x30

    const/16 v18, 0x0

    move-object v9, v5

    move-object v10, v15

    move-object/from16 v20, v13

    .end local v13    # "zip":Ljava/io/File;
    .local v20, "zip":Ljava/io/File;
    move-object v13, v3

    move-object v3, v14

    .end local v14    # "base":Ljava/io/File;
    .local v3, "base":Ljava/io/File;
    move v14, v7

    move-object v7, v15

    .end local v15    # "id":Ljava/lang/String;
    .local v7, "id":Ljava/lang/String;
    move/from16 v15, v16

    move-object/from16 v16, p3

    invoke-direct/range {v9 .. v18}, Lcom/moran/reader/Book;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 47
    .local v5, "book":Lcom/moran/reader/Book;
    sget-object v9, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v9, v1}, Lcom/moran/reader/Store;->loadBooks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v9

    .line 48
    .local v9, "all":Ljava/util/List;
    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 49
    sget-object v10, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v10, v1, v9}, Lcom/moran/reader/Store;->saveBooks(Landroid/content/Context;Ljava/util/List;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_e

    .line 50
    move-object/from16 v22, v3

    move-object v2, v7

    move-object/from16 v7, p2

    .end local v0    # "dir":Ljava/io/File;
    .end local v2    # "parsed":Lcom/moran/reader/EpubParser$Epub;
    .end local v5    # "book":Lcom/moran/reader/Book;
    .end local v9    # "all":Ljava/util/List;
    .end local v20    # "zip":Ljava/io/File;
    goto/16 :goto_4

    .line 32
    .end local v3    # "base":Ljava/io/File;
    .end local v7    # "id":Ljava/lang/String;
    .restart local v13    # "zip":Ljava/io/File;
    .restart local v14    # "base":Ljava/io/File;
    .restart local v15    # "id":Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 v20, v13

    move-object v3, v14

    move-object v7, v15

    move-object v5, v0

    move-object v2, v7

    .end local v13    # "zip":Ljava/io/File;
    .end local v14    # "base":Ljava/io/File;
    .end local v15    # "id":Ljava/lang/String;
    .restart local v3    # "base":Ljava/io/File;
    .restart local v7    # "id":Ljava/lang/String;
    .restart local v20    # "zip":Ljava/io/File;
    goto :goto_1

    .line 33
    .end local v3    # "base":Ljava/io/File;
    .end local v7    # "id":Ljava/lang/String;
    .end local v20    # "zip":Ljava/io/File;
    .local v5, "input":Ljava/io/InputStream;
    .restart local v13    # "zip":Ljava/io/File;
    .restart local v14    # "base":Ljava/io/File;
    .restart local v15    # "id":Ljava/lang/String;
    .restart local v17    # "$i$a$-use-Importer$import$1$1":I
    :catchall_1
    move-exception v0

    move-object/from16 v20, v13

    move-object v3, v14

    move-object v2, v15

    move-object v9, v0

    .end local v13    # "zip":Ljava/io/File;
    .end local v14    # "base":Ljava/io/File;
    .end local v15    # "id":Ljava/lang/String;
    .local v2, "id":Ljava/lang/String;
    .restart local v3    # "base":Ljava/io/File;
    .restart local v20    # "zip":Ljava/io/File;
    goto :goto_0

    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "base":Ljava/io/File;
    .end local v20    # "zip":Ljava/io/File;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .local v5, "$i$a$-runCatching-Importer$import$1":I
    .restart local v13    # "zip":Ljava/io/File;
    .restart local v14    # "base":Ljava/io/File;
    .restart local v15    # "id":Ljava/lang/String;
    .restart local v16    # "input":Ljava/io/InputStream;
    :catchall_2
    move-exception v0

    move/from16 v21, v5

    move-object/from16 v20, v13

    move-object v3, v14

    move-object v2, v15

    move-object/from16 v5, v16

    move-object v9, v0

    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v5    # "$i$a$-runCatching-Importer$import$1":I
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v13    # "zip":Ljava/io/File;
    .end local v14    # "base":Ljava/io/File;
    .end local v15    # "id":Ljava/lang/String;
    .end local v16    # "input":Ljava/io/InputStream;
    .end local v17    # "$i$a$-use-Importer$import$1$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    :goto_0
    :try_start_7
    throw v9
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    .restart local v2    # "id":Ljava/lang/String;
    .restart local v3    # "base":Ljava/io/File;
    .restart local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .local v5, "input":Ljava/io/InputStream;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "ext":Ljava/lang/String;
    .restart local v17    # "$i$a$-use-Importer$import$1$1":I
    .restart local v20    # "zip":Ljava/io/File;
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :catchall_3
    move-exception v0

    move-object v10, v0

    :try_start_8
    invoke-static {v7, v9}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "base":Ljava/io/File;
    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v20    # "zip":Ljava/io/File;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    throw v10
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    .line 32
    .end local v5    # "input":Ljava/io/InputStream;
    .end local v17    # "$i$a$-use-Importer$import$1$1":I
    .restart local v2    # "id":Ljava/lang/String;
    .restart local v3    # "base":Ljava/io/File;
    .restart local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "ext":Ljava/lang/String;
    .restart local v20    # "zip":Ljava/io/File;
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :catchall_4
    move-exception v0

    move-object v5, v0

    goto :goto_1

    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "base":Ljava/io/File;
    .end local v20    # "zip":Ljava/io/File;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .local v5, "$i$a$-runCatching-Importer$import$1":I
    .restart local v13    # "zip":Ljava/io/File;
    .restart local v14    # "base":Ljava/io/File;
    .restart local v15    # "id":Ljava/lang/String;
    :catchall_5
    move-exception v0

    move/from16 v21, v5

    move-object/from16 v20, v13

    move-object v3, v14

    move-object v2, v15

    move-object v5, v0

    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v5    # "$i$a$-runCatching-Importer$import$1":I
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v13    # "zip":Ljava/io/File;
    .end local v14    # "base":Ljava/io/File;
    .end local v15    # "id":Ljava/lang/String;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    :goto_1
    :try_start_9
    throw v5
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .restart local v2    # "id":Ljava/lang/String;
    .restart local v3    # "base":Ljava/io/File;
    .restart local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "ext":Ljava/lang/String;
    .restart local v20    # "zip":Ljava/io/File;
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :catchall_6
    move-exception v0

    move-object v7, v0

    :try_start_a
    invoke-static {v12, v5}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    throw v7

    .line 34
    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "base":Ljava/io/File;
    .end local v20    # "zip":Ljava/io/File;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v5    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v13    # "zip":Ljava/io/File;
    .restart local v14    # "base":Ljava/io/File;
    .restart local v15    # "id":Ljava/lang/String;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :cond_3
    move/from16 v21, v5

    .end local v5    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    const/4 v5, 0x0

    return v5

    .line 51
    .end local v13    # "zip":Ljava/io/File;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v5    # "$i$a$-runCatching-Importer$import$1":I
    :cond_4
    move/from16 v21, v5

    move-object v3, v14

    move-object v2, v15

    .end local v5    # "$i$a$-runCatching-Importer$import$1":I
    .end local v14    # "base":Ljava/io/File;
    .end local v15    # "id":Ljava/lang/String;
    .restart local v2    # "id":Ljava/lang/String;
    .restart local v3    # "base":Ljava/io/File;
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    const-string v0, "txt"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    .line 52
    new-instance v0, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, ".txt"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v3, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v5, v0

    .line 53
    .local v5, "out":Ljava/io/File;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_e

    move-object/from16 v7, p2

    :try_start_b
    invoke-virtual {v0, v7}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_6

    move-object v12, v0

    check-cast v12, Ljava/io/Closeable;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_d

    :try_start_c
    move-object v0, v12

    check-cast v0, Ljava/io/InputStream;

    move-object v13, v0

    .local v13, "input":Ljava/io/InputStream;
    const/4 v14, 0x0

    .local v14, "$i$a$-use-Importer$import$1$2":I
    new-instance v0, Ljava/io/FileOutputStream;

    .line 54
    invoke-direct {v0, v5}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    move-object v15, v0

    check-cast v15, Ljava/io/Closeable;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_b

    :try_start_d
    move-object v0, v15

    check-cast v0, Ljava/io/FileOutputStream;

    .line 93
    .local v0, "it":Ljava/io/FileOutputStream;
    const/16 v16, 0x0

    .line 54
    .local v16, "$i$a$-use-Importer$import$1$2$1":I
    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v10, v0

    check-cast v10, Ljava/io/OutputStream;
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_8

    move-object/from16 v20, v0

    move-object/from16 v22, v3

    const/4 v0, 0x2

    const/4 v3, 0x0

    .end local v0    # "it":Ljava/io/FileOutputStream;
    .end local v3    # "base":Ljava/io/File;
    .local v20, "it":Ljava/io/FileOutputStream;
    .local v22, "base":Ljava/io/File;
    :try_start_e
    invoke-static {v13, v10, v3, v0, v11}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .end local v16    # "$i$a$-use-Importer$import$1$2$1":I
    .end local v20    # "it":Ljava/io/FileOutputStream;
    :try_start_f
    invoke-static {v15, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_a

    .line 53
    .end local v13    # "input":Ljava/io/InputStream;
    .end local v14    # "$i$a$-use-Importer$import$1$2":I
    :try_start_10
    invoke-static {v12, v11}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 56
    nop

    .line 57
    nop

    .line 58
    const/16 v0, 0x2e

    const/4 v3, 0x2

    invoke-static {v6, v0, v11, v3, v11}, Lkotlin/text/StringsKt;->substringBeforeLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 93
    const/4 v0, 0x0

    .line 58
    .local v0, "$i$a$-ifBlank-Importer$import$1$book$2":I
    const-string v3, "\u672a\u547d\u540d"

    move-object v0, v3

    .end local v0    # "$i$a$-ifBlank-Importer$import$1$book$2":I
    :cond_5
    move-object v11, v0

    check-cast v11, Ljava/lang/String;

    .line 59
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    const-string v13, "txt"

    .line 56
    nop

    .line 61
    nop

    .line 56
    new-instance v0, Lcom/moran/reader/Book;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x30

    const/16 v18, 0x0

    move-object v9, v0

    move-object v10, v2

    move-object/from16 v16, p3

    invoke-direct/range {v9 .. v18}, Lcom/moran/reader/Book;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 63
    .local v0, "book":Lcom/moran/reader/Book;
    sget-object v3, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v3, v1}, Lcom/moran/reader/Store;->loadBooks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v3

    .line 64
    .local v3, "all":Ljava/util/List;
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 65
    sget-object v9, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v9, v1, v3}, Lcom/moran/reader/Store;->saveBooks(Landroid/content/Context;Ljava/util/List;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_d

    .line 66
    nop

    .end local v0    # "book":Lcom/moran/reader/Book;
    .end local v3    # "all":Ljava/util/List;
    .end local v5    # "out":Ljava/io/File;
    goto :goto_4

    .line 54
    .restart local v5    # "out":Ljava/io/File;
    .restart local v13    # "input":Ljava/io/InputStream;
    .restart local v14    # "$i$a$-use-Importer$import$1$2":I
    :catchall_7
    move-exception v0

    move-object v3, v0

    goto :goto_2

    .end local v22    # "base":Ljava/io/File;
    .local v3, "base":Ljava/io/File;
    :catchall_8
    move-exception v0

    move-object/from16 v22, v3

    move-object v3, v0

    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "base":Ljava/io/File;
    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v5    # "out":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v13    # "input":Ljava/io/InputStream;
    .end local v14    # "$i$a$-use-Importer$import$1$2":I
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    :goto_2
    :try_start_11
    throw v3
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    .restart local v2    # "id":Ljava/lang/String;
    .restart local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .restart local v5    # "out":Ljava/io/File;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "ext":Ljava/lang/String;
    .restart local v13    # "input":Ljava/io/InputStream;
    .restart local v14    # "$i$a$-use-Importer$import$1$2":I
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v22    # "base":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :catchall_9
    move-exception v0

    move-object v9, v0

    :try_start_12
    invoke-static {v15, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v2    # "id":Ljava/lang/String;
    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v5    # "out":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .end local v22    # "base":Ljava/io/File;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    throw v9
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    .line 53
    .end local v13    # "input":Ljava/io/InputStream;
    .end local v14    # "$i$a$-use-Importer$import$1$2":I
    .restart local v2    # "id":Ljava/lang/String;
    .restart local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .restart local v5    # "out":Ljava/io/File;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "ext":Ljava/lang/String;
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v22    # "base":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :catchall_a
    move-exception v0

    move-object v3, v0

    goto :goto_3

    .end local v22    # "base":Ljava/io/File;
    .restart local v3    # "base":Ljava/io/File;
    :catchall_b
    move-exception v0

    move-object/from16 v22, v3

    move-object v3, v0

    .end local v2    # "id":Ljava/lang/String;
    .end local v3    # "base":Ljava/io/File;
    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v5    # "out":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    :goto_3
    :try_start_13
    throw v3
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_c

    .restart local v2    # "id":Ljava/lang/String;
    .restart local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .restart local v5    # "out":Ljava/io/File;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "ext":Ljava/lang/String;
    .restart local v21    # "$i$a$-runCatching-Importer$import$1":I
    .restart local v22    # "base":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :catchall_c
    move-exception v0

    move-object v9, v0

    :try_start_14
    invoke-static {v12, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    .end local p3    # "folderId":Ljava/lang/String;
    throw v9

    .line 55
    .end local v22    # "base":Ljava/io/File;
    .restart local v3    # "base":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    .restart local p3    # "folderId":Ljava/lang/String;
    :cond_6
    move-object/from16 v22, v3

    .end local v3    # "base":Ljava/io/File;
    .restart local v22    # "base":Ljava/io/File;
    const/4 v3, 0x0

    return v3

    .line 68
    .end local v5    # "out":Ljava/io/File;
    .end local v22    # "base":Ljava/io/File;
    .restart local v3    # "base":Ljava/io/File;
    :cond_7
    move-object/from16 v7, p2

    move-object/from16 v22, v3

    .end local v3    # "base":Ljava/io/File;
    .restart local v22    # "base":Ljava/io/File;
    const/16 v19, 0x0

    .line 30
    :goto_4
    nop

    .end local v2    # "id":Ljava/lang/String;
    .end local v4    # "$this$import_u24lambda_u248":Lcom/moran/reader/Importer;
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "ext":Ljava/lang/String;
    .end local v21    # "$i$a$-runCatching-Importer$import$1":I
    .end local v22    # "base":Ljava/io/File;
    invoke-static/range {v19 .. v19}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 24
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_d

    goto :goto_6

    :catchall_d
    move-exception v0

    goto :goto_5

    :catchall_e
    move-exception v0

    move-object/from16 v7, p2

    goto :goto_5

    :catchall_f
    move-exception v0

    move-object v7, v2

    :goto_5
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 70
    :goto_6
    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    move-object v0, v2

    :cond_8
    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method
