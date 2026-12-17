.class public final Lcom/moran/reader/Backup;
.super Ljava/lang/Object;
.source "Backup.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moran/reader/Backup$Result;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nBackup.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Backup.kt\ncom/moran/reader/Backup\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 _Maps.kt\nkotlin/collections/MapsKt___MapsKt\n+ 4 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,290:1\n1855#2,2:291\n1855#2,2:295\n1549#2:298\n1620#2,3:299\n1194#2,2:302\n1222#2,4:304\n350#2,7:308\n1549#2:315\n1620#2,3:316\n1549#2:319\n1620#2,3:320\n1549#2:323\n1620#2,3:324\n1549#2:327\n1620#2,3:328\n215#3,2:293\n1#4:297\n*S KotlinDebug\n*F\n+ 1 Backup.kt\ncom/moran/reader/Backup\n*L\n57#1:291,2\n70#1:295,2\n127#1:298\n127#1:299,3\n150#1:302,2\n150#1:304,4\n173#1:308,7\n183#1:315\n183#1:316,3\n208#1:319\n208#1:320,3\n209#1:323\n209#1:324,3\n238#1:327\n238#1:328,3\n64#1:293,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000&\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\u000cB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0016\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nJ\u0016\u0010\u000b\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nR\u000e\u0010\u0003\u001a\u00020\u0004X\u0082T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\r"
    }
    d2 = {
        "Lcom/moran/reader/Backup;",
        "",
        "()V",
        "META",
        "",
        "export",
        "Lcom/moran/reader/Backup$Result;",
        "ctx",
        "Landroid/content/Context;",
        "uri",
        "Landroid/net/Uri;",
        "import",
        "Result",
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
.field public static final INSTANCE:Lcom/moran/reader/Backup;

.field private static final META:Ljava/lang/String; = "backup.json"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moran/reader/Backup;

    invoke-direct {v0}, Lcom/moran/reader/Backup;-><init>()V

    sput-object v0, Lcom/moran/reader/Backup;->INSTANCE:Lcom/moran/reader/Backup;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static final export$lambda$7$lambda$6$lambda$5$putFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V
    .locals 8
    .param p0, "$zip"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "f"    # Ljava/io/File;

    .line 42
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance v0, Ljava/io/FileInputStream;

    .line 43
    invoke-direct {v0, p2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    check-cast v0, Ljava/io/Closeable;

    :try_start_0
    move-object v1, v0

    check-cast v1, Ljava/io/FileInputStream;

    .line 297
    .local v1, "it":Ljava/io/FileInputStream;
    const/4 v2, 0x0

    .line 43
    .local v2, "$i$a$-use-Backup$export$1$1$1$putFile$1":I
    move-object v3, v1

    check-cast v3, Ljava/io/InputStream;

    move-object v4, p0

    check-cast v4, Ljava/io/OutputStream;

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x0

    invoke-static {v3, v4, v5, v6, v7}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .end local v1    # "it":Ljava/io/FileInputStream;
    .end local v2    # "$i$a$-use-Backup$export$1$1$1$putFile$1":I
    invoke-static {v0, v7}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 44
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 45
    return-void

    .line 43
    :catchall_0
    move-exception v1

    .end local p0    # "$zip":Ljava/util/zip/ZipOutputStream;
    .end local p1    # "name":Ljava/lang/String;
    .end local p2    # "f":Ljava/io/File;
    :try_start_1
    throw v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .restart local p0    # "$zip":Ljava/util/zip/ZipOutputStream;
    .restart local p1    # "name":Ljava/lang/String;
    .restart local p2    # "f":Ljava/io/File;
    :catchall_1
    move-exception v2

    invoke-static {v0, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v2
.end method

.method private static final export$lambda$7$lambda$6$lambda$5$putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p0, "$zip"    # Ljava/util/zip/ZipOutputStream;
    .param p1, "name"    # Ljava/lang/String;
    .param p2, "text"    # Ljava/lang/String;

    .line 36
    new-instance v0, Ljava/util/zip/ZipEntry;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 37
    sget-object v0, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    const-string v1, "getBytes(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/zip/ZipOutputStream;->write([B)V

    .line 38
    invoke-virtual {p0}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    .line 39
    return-void
.end method


# virtual methods
.method public final export(Landroid/content/Context;Landroid/net/Uri;)Lcom/moran/reader/Backup$Result;
    .locals 26
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v0, ".json"

    const-string v3, "toString(...)"

    const-string v4, "rules"

    const-string v5, "favorites"

    const-string v6, "books"

    const-string v7, "ctx"

    invoke-static {v1, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v7, "uri"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 29
    :try_start_0
    sget-object v8, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v8, p0

    check-cast v8, Lcom/moran/reader/Backup;

    .local v8, "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    const/4 v9, 0x0

    .line 30
    .local v9, "$i$a$-runCatching-Backup$export$1":I
    sget-object v10, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v10, v1}, Lcom/moran/reader/Store;->loadBooks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v10

    .line 31
    .local v10, "books":Ljava/util/List;
    sget-object v11, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v11, v1}, Lcom/moran/reader/Store;->loadFavorites(Landroid/content/Context;)Ljava/util/List;

    move-result-object v11

    .line 32
    .local v11, "favorites":Ljava/util/List;
    sget-object v12, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v12, v1}, Lcom/moran/reader/Store;->loadRules(Landroid/content/Context;)Ljava/util/List;

    move-result-object v12

    .line 33
    .local v12, "rules":Ljava/util/List;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v13

    invoke-virtual {v13, v2}, Landroid/content/ContentResolver;->openOutputStream(Landroid/net/Uri;)Ljava/io/OutputStream;

    move-result-object v13

    if-eqz v13, :cond_7

    check-cast v13, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    :try_start_1
    move-object v14, v13

    check-cast v14, Ljava/io/OutputStream;

    .local v14, "os":Ljava/io/OutputStream;
    const/4 v15, 0x0

    .line 34
    .local v15, "$i$a$-use-Backup$export$1$1":I
    new-instance v7, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    invoke-direct {v2, v14}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v2, Ljava/io/OutputStream;

    invoke-direct {v7, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    check-cast v7, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    :try_start_2
    move-object v2, v7

    check-cast v2, Ljava/util/zip/ZipOutputStream;

    .local v2, "zip":Ljava/util/zip/ZipOutputStream;
    const/16 v16, 0x0

    .line 47
    .local v16, "$i$a$-use-Backup$export$1$1$1":I
    new-instance v17, Lorg/json/JSONObject;

    invoke-direct/range {v17 .. v17}, Lorg/json/JSONObject;-><init>()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    move-object/from16 v18, v17

    .local v18, "$this$export_u24lambda_u247_u24lambda_u246_u24lambda_u245_u24lambda_u241":Lorg/json/JSONObject;
    const/16 v19, 0x0

    .line 48
    .local v19, "$i$a$-apply-Backup$export$1$1$1$meta$1":I
    move-object/from16 v20, v8

    .end local v8    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .local v20, "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    :try_start_3
    const-string v8, "app"
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    move/from16 v21, v9

    .end local v9    # "$i$a$-runCatching-Backup$export$1":I
    .local v21, "$i$a$-runCatching-Backup$export$1":I
    :try_start_4
    const-string v9, "CaiYue"
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    move-object/from16 v22, v14

    move-object/from16 v14, v18

    .end local v18    # "$this$export_u24lambda_u247_u24lambda_u246_u24lambda_u245_u24lambda_u241":Lorg/json/JSONObject;
    .local v14, "$this$export_u24lambda_u247_u24lambda_u246_u24lambda_u245_u24lambda_u241":Lorg/json/JSONObject;
    .local v22, "os":Ljava/io/OutputStream;
    :try_start_5
    invoke-virtual {v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 49
    const-string v8, "format"

    const/4 v9, 0x1

    invoke-virtual {v14, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 50
    const-string v8, "exportedAt"
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-object/from16 v18, v10

    .end local v10    # "books":Ljava/util/List;
    .local v18, "books":Ljava/util/List;
    :try_start_6
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    invoke-virtual {v14, v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 51
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v14, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 52
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v14, v5, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 53
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v8

    invoke-virtual {v14, v4, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 54
    nop

    .line 47
    .end local v14    # "$this$export_u24lambda_u247_u24lambda_u246_u24lambda_u245_u24lambda_u241":Lorg/json/JSONObject;
    .end local v19    # "$i$a$-apply-Backup$export$1$1$1$meta$1":I
    move-object/from16 v8, v17

    .line 55
    .local v8, "meta":Lorg/json/JSONObject;
    const-string v9, "backup.json"

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v9, v10}, Lcom/moran/reader/Backup;->export$lambda$7$lambda$6$lambda$5$putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 57
    const/4 v9, 0x5

    new-array v9, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    aput-object v6, v9, v10

    const/4 v6, 0x1

    aput-object v5, v9, v6

    const/4 v5, 0x2

    aput-object v4, v9, v5

    const-string v4, "folders"

    const/4 v6, 0x3

    aput-object v4, v9, v6

    const-string v4, "bookmarks"

    const/4 v6, 0x4

    aput-object v4, v9, v6

    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 291
    .local v6, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object/from16 v17, v10

    check-cast v17, Ljava/lang/String;

    move-object/from16 v19, v17

    .local v19, "name":Ljava/lang/String;
    const/16 v17, 0x0

    .line 58
    .local v17, "$i$a$-forEach-Backup$export$1$1$1$1":I
    new-instance v5, Ljava/io/File;

    new-instance v14, Ljava/io/File;

    move-object/from16 v24, v4

    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v24, "$this$forEach$iv":Ljava/lang/Iterable;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    move/from16 v25, v6

    .end local v6    # "$i$f$forEach":I
    .local v25, "$i$f$forEach":I
    const-string v6, "data"

    invoke-direct {v14, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, v19

    .end local v19    # "name":Ljava/lang/String;
    .local v6, "name":Ljava/lang/String;
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v5, v14, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v4, v5

    .line 59
    .local v4, "f":Ljava/io/File;
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "data/"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object/from16 v19, v0

    const/4 v0, 0x0

    const/4 v14, 0x1

    invoke-static {v4, v0, v14, v0}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v5, v0}, Lcom/moran/reader/Backup;->export$lambda$7$lambda$6$lambda$5$putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    move-object/from16 v19, v0

    .line 60
    :goto_1
    nop

    .line 291
    .end local v4    # "f":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v17    # "$i$a$-forEach-Backup$export$1$1$1$1":I
    move-object/from16 v0, v19

    move-object/from16 v4, v24

    move/from16 v6, v25

    const/4 v5, 0x2

    .end local v10    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 292
    .end local v24    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v25    # "$i$f$forEach":I
    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    .local v6, "$i$f$forEach":I
    :cond_1
    move-object/from16 v24, v4

    move/from16 v25, v6

    .line 62
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$forEach":I
    const-string v0, "reader"

    const/4 v4, 0x0

    invoke-virtual {v1, v0, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    .line 63
    .local v0, "prefs":Ljava/util/Map;
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    .line 64
    .local v4, "cfg":Lorg/json/JSONObject;
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v5, v0

    .local v5, "$this$forEach$iv":Ljava/util/Map;
    const/4 v6, 0x0

    .line 293
    .restart local v6    # "$i$f$forEach":I
    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_2
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .local v10, "element$iv":Ljava/util/Map$Entry;
    const/4 v14, 0x0

    .line 64
    .local v14, "$i$a$-forEach-Backup$export$1$1$1$2":I
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Ljava/lang/String;

    move-object/from16 v19, v17

    .local v19, "k":Ljava/lang/String;
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v24, v17

    .line 65
    .local v24, "v":Ljava/lang/Object;
    invoke-static/range {v19 .. v19}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v17, v0

    .end local v0    # "prefs":Ljava/util/Map;
    .local v17, "prefs":Ljava/util/Map;
    const-string v0, "cfg_"

    move/from16 v23, v6

    move-object/from16 v25, v8

    move-object/from16 v1, v19

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object/from16 v19, v5

    const/4 v5, 0x2

    .end local v5    # "$this$forEach$iv":Ljava/util/Map;
    .end local v6    # "$i$f$forEach":I
    .end local v8    # "meta":Lorg/json/JSONObject;
    .local v1, "k":Ljava/lang/String;
    .local v19, "$this$forEach$iv":Ljava/util/Map;
    .local v23, "$i$f$forEach":I
    .local v25, "meta":Lorg/json/JSONObject;
    invoke-static {v1, v0, v8, v5, v6}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    move-object/from16 v0, v24

    .end local v24    # "v":Ljava/lang/Object;
    .local v0, "v":Ljava/lang/Object;
    instance-of v6, v0, Ljava/lang/String;

    if-eqz v6, :cond_3

    invoke-virtual {v4, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    goto :goto_3

    .end local v0    # "v":Ljava/lang/Object;
    .restart local v24    # "v":Ljava/lang/Object;
    :cond_2
    move-object/from16 v0, v24

    .line 66
    .end local v24    # "v":Ljava/lang/Object;
    .restart local v0    # "v":Ljava/lang/Object;
    :cond_3
    :goto_3
    nop

    .line 293
    .end local v0    # "v":Ljava/lang/Object;
    .end local v1    # "k":Ljava/lang/String;
    .end local v14    # "$i$a$-forEach-Backup$export$1$1$1$2":I
    move-object/from16 v1, p1

    move-object/from16 v0, v17

    move-object/from16 v5, v19

    move/from16 v6, v23

    move-object/from16 v8, v25

    .end local v10    # "element$iv":Ljava/util/Map$Entry;
    goto :goto_2

    .line 294
    .end local v17    # "prefs":Ljava/util/Map;
    .end local v19    # "$this$forEach$iv":Ljava/util/Map;
    .end local v23    # "$i$f$forEach":I
    .end local v25    # "meta":Lorg/json/JSONObject;
    .local v0, "prefs":Ljava/util/Map;
    .restart local v5    # "$this$forEach$iv":Ljava/util/Map;
    .restart local v6    # "$i$f$forEach":I
    .restart local v8    # "meta":Lorg/json/JSONObject;
    :cond_4
    move-object/from16 v17, v0

    move-object/from16 v19, v5

    move/from16 v23, v6

    move-object/from16 v25, v8

    .line 67
    .end local v0    # "prefs":Ljava/util/Map;
    .end local v5    # "$this$forEach$iv":Ljava/util/Map;
    .end local v6    # "$i$f$forEach":I
    .end local v8    # "meta":Lorg/json/JSONObject;
    .restart local v17    # "prefs":Ljava/util/Map;
    .restart local v25    # "meta":Lorg/json/JSONObject;
    const-string v0, "prefs.json"

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v2, v0, v1}, Lcom/moran/reader/Backup;->export$lambda$7$lambda$6$lambda$5$putText(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    const/4 v0, 0x0

    .line 70
    .local v0, "files":I
    move-object/from16 v1, v18

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 295
    .local v3, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv":Ljava/lang/Object;
    move-object v8, v6

    check-cast v8, Lcom/moran/reader/Book;

    .local v8, "b":Lcom/moran/reader/Book;
    const/4 v9, 0x0

    .line 71
    .local v9, "$i$a$-forEach-Backup$export$1$1$1$3":I
    new-instance v10, Ljava/io/File;

    invoke-virtual {v8}, Lcom/moran/reader/Book;->getFile()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v10, v14}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 72
    .local v10, "f":Ljava/io/File;
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v14

    if-eqz v14, :cond_5

    .line 73
    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    move-object/from16 v19, v1

    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v19, "$this$forEach$iv":Ljava/lang/Iterable;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v23, v3

    .end local v3    # "$i$f$forEach":I
    .restart local v23    # "$i$f$forEach":I
    const-string v3, "books/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v10}, Lcom/moran/reader/Backup;->export$lambda$7$lambda$6$lambda$5$putFile(Ljava/util/zip/ZipOutputStream;Ljava/lang/String;Ljava/io/File;)V

    .line 74
    add-int/lit8 v0, v0, 0x1

    goto :goto_5

    .line 72
    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$forEach":I
    :cond_5
    move-object/from16 v19, v1

    move/from16 v23, v3

    .line 76
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    .restart local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v23    # "$i$f$forEach":I
    :goto_5
    nop

    .line 295
    .end local v8    # "b":Lcom/moran/reader/Book;
    .end local v9    # "$i$a$-forEach-Backup$export$1$1$1$3":I
    .end local v10    # "f":Ljava/io/File;
    move-object/from16 v1, v19

    move/from16 v3, v23

    .end local v6    # "element$iv":Ljava/lang/Object;
    goto :goto_4

    .line 296
    .end local v19    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v23    # "$i$f$forEach":I
    .restart local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v3    # "$i$f$forEach":I
    :cond_6
    move-object/from16 v19, v1

    move/from16 v23, v3

    .line 77
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$forEach":I
    new-instance v1, Lcom/moran/reader/Backup$Result;

    .line 78
    nop

    .line 79
    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I

    move-result v3

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v5

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u5df2\u5bfc\u51fa\uff1a"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " \u672c\u4e66\uff08"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v8, " \u4e2a\u6587\u4ef6\uff09\u3001"

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u6761\u6536\u85cf\u3001"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u6761\u89c4\u5219"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 77
    const/4 v5, 0x1

    invoke-direct {v1, v5, v3}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    .line 34
    .end local v0    # "files":I
    .end local v2    # "zip":Ljava/util/zip/ZipOutputStream;
    .end local v4    # "cfg":Lorg/json/JSONObject;
    .end local v16    # "$i$a$-use-Backup$export$1$1$1":I
    .end local v17    # "prefs":Ljava/util/Map;
    .end local v25    # "meta":Lorg/json/JSONObject;
    const/4 v0, 0x0

    :try_start_7
    invoke-static {v7, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 33
    .end local v15    # "$i$a$-use-Backup$export$1$1":I
    .end local v22    # "os":Ljava/io/OutputStream;
    :try_start_8
    invoke-static {v13, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    goto :goto_8

    .line 34
    .restart local v15    # "$i$a$-use-Backup$export$1$1":I
    .restart local v22    # "os":Ljava/io/OutputStream;
    :catchall_0
    move-exception v0

    move-object v1, v0

    goto :goto_6

    .end local v18    # "books":Ljava/util/List;
    .local v10, "books":Ljava/util/List;
    :catchall_1
    move-exception v0

    move-object/from16 v18, v10

    move-object v1, v0

    .end local v10    # "books":Ljava/util/List;
    .restart local v18    # "books":Ljava/util/List;
    goto :goto_6

    .end local v18    # "books":Ljava/util/List;
    .end local v22    # "os":Ljava/io/OutputStream;
    .restart local v10    # "books":Ljava/util/List;
    .local v14, "os":Ljava/io/OutputStream;
    :catchall_2
    move-exception v0

    move-object/from16 v18, v10

    move-object/from16 v22, v14

    move-object v1, v0

    .end local v10    # "books":Ljava/util/List;
    .end local v14    # "os":Ljava/io/OutputStream;
    .restart local v18    # "books":Ljava/util/List;
    .restart local v22    # "os":Ljava/io/OutputStream;
    goto :goto_6

    .end local v18    # "books":Ljava/util/List;
    .end local v21    # "$i$a$-runCatching-Backup$export$1":I
    .end local v22    # "os":Ljava/io/OutputStream;
    .local v9, "$i$a$-runCatching-Backup$export$1":I
    .restart local v10    # "books":Ljava/util/List;
    .restart local v14    # "os":Ljava/io/OutputStream;
    :catchall_3
    move-exception v0

    move/from16 v21, v9

    move-object/from16 v18, v10

    move-object/from16 v22, v14

    move-object v1, v0

    .end local v9    # "$i$a$-runCatching-Backup$export$1":I
    .end local v10    # "books":Ljava/util/List;
    .end local v14    # "os":Ljava/io/OutputStream;
    .restart local v18    # "books":Ljava/util/List;
    .restart local v21    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v22    # "os":Ljava/io/OutputStream;
    goto :goto_6

    .end local v18    # "books":Ljava/util/List;
    .end local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$export$1":I
    .end local v22    # "os":Ljava/io/OutputStream;
    .local v8, "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v9    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v10    # "books":Ljava/util/List;
    .restart local v14    # "os":Ljava/io/OutputStream;
    :catchall_4
    move-exception v0

    move-object/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v18, v10

    move-object/from16 v22, v14

    move-object v1, v0

    .end local v8    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v9    # "$i$a$-runCatching-Backup$export$1":I
    .end local v10    # "books":Ljava/util/List;
    .end local v11    # "favorites":Ljava/util/List;
    .end local v12    # "rules":Ljava/util/List;
    .end local v14    # "os":Ljava/io/OutputStream;
    .end local v15    # "$i$a$-use-Backup$export$1$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :goto_6
    :try_start_9
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    .restart local v11    # "favorites":Ljava/util/List;
    .restart local v12    # "rules":Ljava/util/List;
    .restart local v15    # "$i$a$-use-Backup$export$1$1":I
    .restart local v18    # "books":Ljava/util/List;
    .restart local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v22    # "os":Ljava/io/OutputStream;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_5
    move-exception v0

    move-object v2, v0

    :try_start_a
    invoke-static {v7, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v11    # "favorites":Ljava/util/List;
    .end local v12    # "rules":Ljava/util/List;
    .end local v18    # "books":Ljava/util/List;
    .end local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$export$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    .line 33
    .end local v15    # "$i$a$-use-Backup$export$1$1":I
    .end local v22    # "os":Ljava/io/OutputStream;
    .restart local v11    # "favorites":Ljava/util/List;
    .restart local v12    # "rules":Ljava/util/List;
    .restart local v18    # "books":Ljava/util/List;
    .restart local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$export$1":I
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_6
    move-exception v0

    move-object v1, v0

    goto :goto_7

    .end local v18    # "books":Ljava/util/List;
    .end local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v8    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v9    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v10    # "books":Ljava/util/List;
    :catchall_7
    move-exception v0

    move-object/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v18, v10

    move-object v1, v0

    .end local v8    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v9    # "$i$a$-runCatching-Backup$export$1":I
    .end local v10    # "books":Ljava/util/List;
    .end local v11    # "favorites":Ljava/util/List;
    .end local v12    # "rules":Ljava/util/List;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :goto_7
    :try_start_b
    throw v1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_8

    .restart local v11    # "favorites":Ljava/util/List;
    .restart local v12    # "rules":Ljava/util/List;
    .restart local v18    # "books":Ljava/util/List;
    .restart local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$export$1":I
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_8
    move-exception v0

    move-object v2, v0

    :try_start_c
    invoke-static {v13, v1}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    throw v2

    .end local v18    # "books":Ljava/util/List;
    .end local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v8    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v9    # "$i$a$-runCatching-Backup$export$1":I
    .restart local v10    # "books":Ljava/util/List;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :cond_7
    move-object/from16 v20, v8

    move/from16 v21, v9

    move-object/from16 v18, v10

    .line 83
    .end local v8    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v9    # "$i$a$-runCatching-Backup$export$1":I
    .end local v10    # "books":Ljava/util/List;
    .restart local v18    # "books":Ljava/util/List;
    .restart local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$export$1":I
    :goto_8
    new-instance v0, Lcom/moran/reader/Backup$Result;

    const-string v1, "\u65e0\u6cd5\u5199\u5165\u5907\u4efd\u6587\u4ef6"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V

    .line 29
    .end local v11    # "favorites":Ljava/util/List;
    .end local v12    # "rules":Ljava/util/List;
    .end local v18    # "books":Ljava/util/List;
    .end local v20    # "$this$export_u24lambda_u247":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$export$1":I
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    goto :goto_9

    :catchall_9
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 84
    :goto_9
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v1

    if-nez v1, :cond_8

    goto :goto_a

    :cond_8
    move-object v0, v1

    .line 297
    .local v0, "it":Ljava/lang/Throwable;
    const/4 v1, 0x0

    .line 84
    .local v1, "$i$a$-getOrElse-Backup$export$2":I
    new-instance v2, Lcom/moran/reader/Backup$Result;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_9

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    :cond_9
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5bfc\u51fa\u5931\u8d25\uff1a"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    invoke-direct {v2, v4, v3}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V

    move-object v0, v2

    .end local v0    # "it":Ljava/lang/Throwable;
    .end local v1    # "$i$a$-getOrElse-Backup$export$2":I
    :goto_a
    check-cast v0, Lcom/moran/reader/Backup$Result;

    .line 29
    return-object v0
.end method

.method public final import(Landroid/content/Context;Landroid/net/Uri;)Lcom/moran/reader/Backup$Result;
    .locals 59
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "uri"    # Landroid/net/Uri;

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    const-string v0, "folder"

    const-string v3, "books/"

    const-string v4, "data/books.json"

    const-string v5, "ctx"

    invoke-static {v1, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v5, "uri"

    invoke-static {v2, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 88
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v6, p0

    check-cast v6, Lcom/moran/reader/Backup;

    .local v6, "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    const/4 v7, 0x0

    .line 89
    .local v7, "$i$a$-runCatching-Backup$import$1":I
    new-instance v8, Ljava/util/HashMap;

    invoke-direct {v8}, Ljava/util/HashMap;-><init>()V

    .line 90
    .local v8, "data":Ljava/util/HashMap;
    const/4 v9, 0x0

    .line 91
    .local v9, "prefsJson":Ljava/lang/Object;
    new-instance v10, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v11

    const-string v12, "books"

    invoke-direct {v10, v11, v12}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v11, v10

    .line 297
    .local v11, "it":Ljava/io/File;
    const/4 v12, 0x0

    .line 91
    .local v12, "$i$a$-also-Backup$import$1$booksDir$1":I
    invoke-virtual {v11}, Ljava/io/File;->mkdirs()Z

    .line 92
    .end local v11    # "it":Ljava/io/File;
    .end local v12    # "$i$a$-also-Backup$import$1$booksDir$1":I
    .local v10, "booksDir":Ljava/io/File;
    new-instance v11, Ljava/util/HashMap;

    invoke-direct {v11}, Ljava/util/HashMap;-><init>()V

    .line 94
    .local v11, "importedFiles":Ljava/util/HashMap;
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v12

    invoke-virtual {v12, v2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v12

    if-eqz v12, :cond_6

    check-cast v12, Ljava/io/Closeable;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_11

    :try_start_1
    move-object v14, v12

    check-cast v14, Ljava/io/InputStream;

    .local v14, "ins":Ljava/io/InputStream;
    const/4 v15, 0x0

    .line 95
    .local v15, "$i$a$-use-Backup$import$1$1":I
    new-instance v5, Ljava/util/zip/ZipInputStream;

    new-instance v13, Ljava/io/BufferedInputStream;

    invoke-direct {v13, v14}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v13, Ljava/io/InputStream;

    invoke-direct {v5, v13}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    check-cast v5, Ljava/io/Closeable;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_e

    :try_start_2
    move-object v13, v5

    check-cast v13, Ljava/util/zip/ZipInputStream;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_b

    .local v13, "zip":Ljava/util/zip/ZipInputStream;
    const/16 v18, 0x0

    .line 96
    .local v18, "$i$a$-use-Backup$import$1$1$1":I
    :goto_0
    nop

    .line 97
    :try_start_3
    invoke-virtual {v13}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v19
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    if-nez v19, :cond_0

    .line 111
    nop

    .end local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v18    # "$i$a$-use-Backup$import$1$1$1":I
    :try_start_4
    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 95
    const/4 v3, 0x0

    :try_start_5
    invoke-static {v5, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 112
    nop

    .end local v14    # "ins":Ljava/io/InputStream;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    sget-object v5, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 94
    :try_start_6
    invoke-static {v12, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    sget-object v3, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_11

    move-object v2, v3

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v29, v10

    const/4 v3, 0x0

    goto/16 :goto_8

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v29, v10

    goto/16 :goto_7

    .line 95
    .restart local v14    # "ins":Ljava/io/InputStream;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v29, v10

    move-object/from16 v24, v14

    move/from16 v28, v15

    goto/16 :goto_6

    .line 97
    .restart local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v18    # "$i$a$-use-Backup$import$1$1$1":I
    :cond_0
    :try_start_7
    invoke-static/range {v19 .. v19}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 98
    .local v19, "e":Ljava/util/zip/ZipEntry;
    invoke-virtual/range {v19 .. v19}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v20

    move-object/from16 v21, v20

    .line 99
    .local v21, "name":Ljava/lang/String;
    nop

    .line 100
    invoke-static/range {v21 .. v21}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    const/4 v2, 0x2

    move-object/from16 v20, v6

    move-object/from16 v22, v9

    move-object/from16 v6, v21

    const/4 v9, 0x0

    move/from16 v21, v7

    const/4 v7, 0x0

    .end local v7    # "$i$a$-runCatching-Backup$import$1":I
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .local v6, "name":Ljava/lang/String;
    .local v20, "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .local v21, "$i$a$-runCatching-Backup$import$1":I
    .local v22, "prefsJson":Ljava/lang/Object;
    :try_start_8
    invoke-static {v6, v3, v9, v2, v7}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_3

    const-string v2, "/"
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    move-object/from16 v24, v14

    const/4 v14, 0x2

    .end local v14    # "ins":Ljava/io/InputStream;
    .local v24, "ins":Ljava/io/InputStream;
    :try_start_9
    invoke-static {v6, v2, v9, v14, v7}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 101
    new-instance v2, Ljava/io/File;

    move-object v7, v3

    check-cast v7, Ljava/lang/CharSequence;

    invoke-static {v6, v7}, Lkotlin/text/StringsKt;->removePrefix(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v2, v10, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 102
    .local v2, "f":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v7
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    if-eqz v7, :cond_1

    :try_start_a
    invoke-virtual {v7}, Ljava/io/File;->mkdirs()Z

    move-result v7

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    goto :goto_1

    .line 95
    .end local v2    # "f":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v18    # "$i$a$-use-Backup$import$1$1$1":I
    .end local v19    # "e":Ljava/util/zip/ZipEntry;
    :catchall_2
    move-exception v0

    move-object v2, v0

    move-object/from16 v29, v10

    move/from16 v28, v15

    move-object/from16 v9, v22

    goto/16 :goto_6

    .line 102
    .restart local v2    # "f":Ljava/io/File;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v18    # "$i$a$-use-Backup$import$1$1$1":I
    .restart local v19    # "e":Ljava/util/zip/ZipEntry;
    :cond_1
    :goto_1
    :try_start_b
    new-instance v7, Ljava/io/FileOutputStream;

    .line 103
    invoke-direct {v7, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v7, Ljava/io/Closeable;
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :try_start_c
    move-object v9, v7

    check-cast v9, Ljava/io/FileOutputStream;

    .line 297
    .local v9, "out":Ljava/io/FileOutputStream;
    const/4 v14, 0x0

    .line 103
    .local v14, "$i$a$-use-Backup$import$1$1$1$1":I
    move-object/from16 v25, v3

    move-object v3, v13

    check-cast v3, Ljava/io/InputStream;

    move/from16 v26, v14

    .end local v14    # "$i$a$-use-Backup$import$1$1$1$1":I
    .local v26, "$i$a$-use-Backup$import$1$1$1$1":I
    move-object v14, v9

    check-cast v14, Ljava/io/OutputStream;
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    move-object/from16 v27, v9

    move-object/from16 v29, v10

    move/from16 v28, v15

    const/4 v9, 0x2

    const/4 v10, 0x0

    const/4 v15, 0x0

    .end local v9    # "out":Ljava/io/FileOutputStream;
    .end local v10    # "booksDir":Ljava/io/File;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .local v27, "out":Ljava/io/FileOutputStream;
    .local v28, "$i$a$-use-Backup$import$1$1":I
    .local v29, "booksDir":Ljava/io/File;
    :try_start_d
    invoke-static {v3, v14, v10, v9, v15}, Lkotlin/io/ByteStreamsKt;->copyTo$default(Ljava/io/InputStream;Ljava/io/OutputStream;IILjava/lang/Object;)J
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    .end local v26    # "$i$a$-use-Backup$import$1$1$1$1":I
    .end local v27    # "out":Ljava/io/FileOutputStream;
    :try_start_e
    invoke-static {v7, v15}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 104
    move-object v3, v11

    check-cast v3, Ljava/util/Map;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v9, "getName(...)"

    invoke-static {v7, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v7, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    const/4 v3, 0x0

    goto/16 :goto_4

    .line 103
    :catchall_3
    move-exception v0

    move-object v3, v0

    goto :goto_2

    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    :catchall_4
    move-exception v0

    move-object/from16 v29, v10

    move/from16 v28, v15

    move-object v3, v0

    .end local v2    # "f":Ljava/io/File;
    .end local v6    # "name":Ljava/lang/String;
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v10    # "booksDir":Ljava/io/File;
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .end local v18    # "$i$a$-use-Backup$import$1$1$1":I
    .end local v19    # "e":Ljava/util/zip/ZipEntry;
    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v22    # "prefsJson":Ljava/lang/Object;
    .end local v24    # "ins":Ljava/io/InputStream;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :goto_2
    :try_start_f
    throw v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_5

    .restart local v2    # "f":Ljava/io/File;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v11    # "importedFiles":Ljava/util/HashMap;
    .restart local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .restart local v18    # "$i$a$-use-Backup$import$1$1$1":I
    .restart local v19    # "e":Ljava/util/zip/ZipEntry;
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v22    # "prefsJson":Ljava/lang/Object;
    .restart local v24    # "ins":Ljava/io/InputStream;
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_5
    move-exception v0

    move-object v4, v0

    :try_start_10
    invoke-static {v7, v3}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v8    # "data":Ljava/util/HashMap;
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v22    # "prefsJson":Ljava/lang/Object;
    .end local v24    # "ins":Ljava/io/InputStream;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    throw v4

    .line 100
    .end local v2    # "f":Ljava/io/File;
    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v11    # "importedFiles":Ljava/util/HashMap;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v22    # "prefsJson":Ljava/lang/Object;
    .restart local v24    # "ins":Ljava/io/InputStream;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :cond_2
    move-object/from16 v25, v3

    move-object/from16 v29, v10

    move/from16 v28, v15

    .end local v10    # "booksDir":Ljava/io/File;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    goto :goto_3

    .line 95
    .end local v6    # "name":Ljava/lang/String;
    .end local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v18    # "$i$a$-use-Backup$import$1$1$1":I
    .end local v19    # "e":Ljava/util/zip/ZipEntry;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    :catchall_6
    move-exception v0

    move-object/from16 v29, v10

    move/from16 v28, v15

    move-object v2, v0

    move-object/from16 v9, v22

    .end local v10    # "booksDir":Ljava/io/File;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    goto/16 :goto_6

    .line 100
    .end local v24    # "ins":Ljava/io/InputStream;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v6    # "name":Ljava/lang/String;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .local v14, "ins":Ljava/io/InputStream;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v18    # "$i$a$-use-Backup$import$1$1$1":I
    .restart local v19    # "e":Ljava/util/zip/ZipEntry;
    :cond_3
    move-object/from16 v25, v3

    move-object/from16 v29, v10

    move-object/from16 v24, v14

    move/from16 v28, v15

    .line 106
    .end local v10    # "booksDir":Ljava/io/File;
    .end local v14    # "ins":Ljava/io/InputStream;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v24    # "ins":Ljava/io/InputStream;
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    :goto_3
    const-string v2, "prefs.json"

    invoke-static {v6, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    new-instance v2, Ljava/lang/String;

    move-object v3, v13

    check-cast v3, Ljava/io/InputStream;

    invoke-static {v3}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v3

    sget-object v7, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, v7}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v9, v2

    const/4 v3, 0x0

    .end local v22    # "prefsJson":Ljava/lang/Object;
    .local v9, "prefsJson":Ljava/lang/Object;
    goto :goto_5

    .line 107
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v22    # "prefsJson":Ljava/lang/Object;
    :cond_4
    const-string v2, "data/"

    const/4 v3, 0x0

    const/4 v7, 0x2

    const/4 v9, 0x0

    invoke-static {v6, v2, v9, v7, v3}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    move-object v2, v8

    check-cast v2, Ljava/util/Map;

    new-instance v7, Ljava/lang/String;

    move-object v9, v13

    check-cast v9, Ljava/io/InputStream;

    invoke-static {v9}, Lkotlin/io/ByteStreamsKt;->readBytes(Ljava/io/InputStream;)[B

    move-result-object v9

    sget-object v10, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v7, v9, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-interface {v2, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 109
    :cond_5
    :goto_4
    move-object/from16 v9, v22

    .end local v22    # "prefsJson":Ljava/lang/Object;
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    :goto_5
    :try_start_11
    invoke-virtual {v13}, Ljava/util/zip/ZipInputStream;->closeEntry()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    move-object/from16 v2, p2

    move-object/from16 v6, v20

    move/from16 v7, v21

    move-object/from16 v14, v24

    move-object/from16 v3, v25

    move/from16 v15, v28

    move-object/from16 v10, v29

    .end local v6    # "name":Ljava/lang/String;
    .end local v19    # "e":Ljava/util/zip/ZipEntry;
    goto/16 :goto_0

    .line 95
    .end local v13    # "zip":Ljava/util/zip/ZipInputStream;
    .end local v18    # "$i$a$-use-Backup$import$1$1$1":I
    :catchall_7
    move-exception v0

    move-object v2, v0

    goto :goto_6

    .end local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v22    # "prefsJson":Ljava/lang/Object;
    :catchall_8
    move-exception v0

    move-object v2, v0

    move-object/from16 v9, v22

    goto :goto_6

    .end local v24    # "ins":Ljava/io/InputStream;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v14    # "ins":Ljava/io/InputStream;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    :catchall_9
    move-exception v0

    move-object/from16 v29, v10

    move-object/from16 v24, v14

    move/from16 v28, v15

    move-object v2, v0

    move-object/from16 v9, v22

    .end local v10    # "booksDir":Ljava/io/File;
    .end local v14    # "ins":Ljava/io/InputStream;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v24    # "ins":Ljava/io/InputStream;
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    goto :goto_6

    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v22    # "prefsJson":Ljava/lang/Object;
    .end local v24    # "ins":Ljava/io/InputStream;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .local v6, "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v7    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v14    # "ins":Ljava/io/InputStream;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    :catchall_a
    move-exception v0

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v22, v9

    move-object/from16 v29, v10

    move-object/from16 v24, v14

    move/from16 v28, v15

    move-object v2, v0

    .end local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v7    # "$i$a$-runCatching-Backup$import$1":I
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v10    # "booksDir":Ljava/io/File;
    .end local v14    # "ins":Ljava/io/InputStream;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v22    # "prefsJson":Ljava/lang/Object;
    .restart local v24    # "ins":Ljava/io/InputStream;
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    goto :goto_6

    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v22    # "prefsJson":Ljava/lang/Object;
    .end local v24    # "ins":Ljava/io/InputStream;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v7    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local v14    # "ins":Ljava/io/InputStream;
    .restart local v15    # "$i$a$-use-Backup$import$1$1":I
    :catchall_b
    move-exception v0

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v29, v10

    move-object/from16 v24, v14

    move/from16 v28, v15

    move-object v2, v0

    .end local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v7    # "$i$a$-runCatching-Backup$import$1":I
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v10    # "booksDir":Ljava/io/File;
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local v14    # "ins":Ljava/io/InputStream;
    .end local v15    # "$i$a$-use-Backup$import$1$1":I
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :goto_6
    :try_start_12
    throw v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_c

    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v11    # "importedFiles":Ljava/util/HashMap;
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v24    # "ins":Ljava/io/InputStream;
    .restart local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_c
    move-exception v0

    move-object v3, v0

    :try_start_13
    invoke-static {v5, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local v8    # "data":Ljava/util/HashMap;
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    throw v3
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_d

    .line 94
    .end local v24    # "ins":Ljava/io/InputStream;
    .end local v28    # "$i$a$-use-Backup$import$1$1":I
    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v11    # "importedFiles":Ljava/util/HashMap;
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_d
    move-exception v0

    move-object v2, v0

    goto :goto_7

    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v7    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v10    # "booksDir":Ljava/io/File;
    :catchall_e
    move-exception v0

    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v29, v10

    move-object v2, v0

    .end local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v7    # "$i$a$-runCatching-Backup$import$1":I
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v10    # "booksDir":Ljava/io/File;
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    :goto_7
    :try_start_14
    throw v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_f

    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v11    # "importedFiles":Ljava/util/HashMap;
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :catchall_f
    move-exception v0

    move-object v3, v0

    :try_start_15
    invoke-static {v12, v2}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .end local p1    # "ctx":Landroid/content/Context;
    .end local p2    # "uri":Landroid/net/Uri;
    throw v3

    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v7    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v10    # "booksDir":Ljava/io/File;
    .restart local p1    # "ctx":Landroid/content/Context;
    .restart local p2    # "uri":Landroid/net/Uri;
    :cond_6
    move-object/from16 v20, v6

    move/from16 v21, v7

    move-object/from16 v29, v10

    const/4 v3, 0x0

    .end local v6    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v7    # "$i$a$-runCatching-Backup$import$1":I
    .end local v10    # "booksDir":Ljava/io/File;
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v29    # "booksDir":Ljava/io/File;
    move-object v2, v3

    :goto_8
    if-nez v2, :cond_7

    .line 112
    new-instance v0, Lcom/moran/reader/Backup$Result;

    const-string v2, "\u65e0\u6cd5\u8bfb\u53d6\u5907\u4efd\u6587\u4ef6"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V

    return-object v0

    .line 114
    :cond_7
    invoke-virtual {v8, v4}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v11}, Ljava/util/HashMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    .line 115
    new-instance v0, Lcom/moran/reader/Backup$Result;

    const-string v2, "\u8fd9\u4e0d\u662f\u5f69\u9605\u7684\u5907\u4efd\u6587\u4ef6"

    const/4 v3, 0x0

    invoke-direct {v0, v3, v2}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V

    return-object v0

    .line 118
    :cond_8
    const/4 v2, 0x0

    .line 119
    .local v2, "newBooks":I
    const/4 v5, 0x0

    .line 120
    .local v5, "newFavorites":I
    const/4 v6, 0x0

    .line 121
    .local v6, "newRules":I
    const/4 v7, 0x0

    .line 122
    .local v7, "newFolders":I
    const/4 v10, 0x0

    .line 125
    .local v10, "newMarks":I
    const-string v12, "data/folders.json"

    invoke-virtual {v8, v12}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_11

    const-string v13, "id"

    const-string v15, "optString(...)"

    const-string v3, ""

    if-eqz v12, :cond_c

    .local v12, "txt":Ljava/lang/String;
    const/16 v18, 0x0

    .line 126
    .local v18, "$i$a$-let-Backup$import$1$2":I
    :try_start_16
    sget-object v14, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v14, v1}, Lcom/moran/reader/Store;->loadFolders(Landroid/content/Context;)Ljava/util/List;

    move-result-object v14

    .line 127
    .local v14, "folders":Ljava/util/List;
    move-object/from16 v22, v14

    check-cast v22, Ljava/lang/Iterable;

    move-object/from16 v23, v22

    .local v23, "$this$map$iv":Ljava/lang/Iterable;
    const/16 v22, 0x0

    .line 298
    .local v22, "$i$f$map":I
    move/from16 v24, v2

    .end local v2    # "newBooks":I
    .local v24, "newBooks":I
    new-instance v2, Ljava/util/ArrayList;

    move/from16 v25, v5

    move/from16 v26, v7

    move-object/from16 v5, v23

    move/from16 v23, v6

    const/16 v6, 0xa

    .end local v6    # "newRules":I
    .end local v7    # "newFolders":I
    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    .local v23, "newRules":I
    .local v25, "newFavorites":I
    .local v26, "newFolders":I
    invoke-static {v5, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v2, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v6, v5

    .local v6, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 299
    .local v7, "$i$f$mapTo":I
    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v27

    :goto_9
    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->hasNext()Z

    move-result v28

    if-eqz v28, :cond_9

    invoke-interface/range {v27 .. v27}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v28

    .line 300
    .local v28, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v30, v28

    check-cast v30, Lcom/moran/reader/Folder;

    .local v30, "it":Lcom/moran/reader/Folder;
    const/16 v31, 0x0

    .line 127
    .local v31, "$i$a$-map-Backup$import$1$2$ids$1":I
    move-object/from16 v32, v5

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .local v32, "$this$map$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v30 .. v30}, Lcom/moran/reader/Folder;->getId()Ljava/lang/String;

    move-result-object v5

    .line 300
    .end local v30    # "it":Lcom/moran/reader/Folder;
    .end local v31    # "$i$a$-map-Backup$import$1$2$ids$1":I
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v5, v32

    goto :goto_9

    .line 301
    .end local v28    # "item$iv$iv":Ljava/lang/Object;
    .end local v32    # "$this$map$iv":Ljava/lang/Iterable;
    .restart local v5    # "$this$map$iv":Ljava/lang/Iterable;
    :cond_9
    move-object/from16 v32, v5

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$mapTo":I
    .restart local v32    # "$this$map$iv":Ljava/lang/Iterable;
    check-cast v2, Ljava/util/List;

    .line 298
    nop

    .end local v22    # "$i$f$map":I
    .end local v32    # "$this$map$iv":Ljava/lang/Iterable;
    check-cast v2, Ljava/lang/Iterable;

    .line 127
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toHashSet(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object v2

    .line 128
    .local v2, "ids":Ljava/util/HashSet;
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v12}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 129
    .local v5, "arr":Lorg/json/JSONArray;
    const/4 v6, 0x0

    .local v6, "i":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v7

    :goto_a
    if-ge v6, v7, :cond_b

    .line 130
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v22

    move-object/from16 v27, v22

    .line 131
    .local v27, "o":Lorg/json/JSONObject;
    move-object/from16 v22, v5

    move-object/from16 v5, v27

    .end local v27    # "o":Lorg/json/JSONObject;
    .local v5, "o":Lorg/json/JSONObject;
    .local v22, "arr":Lorg/json/JSONArray;
    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v27

    move-object/from16 v28, v27

    .line 132
    .local v28, "id":Ljava/lang/String;
    move/from16 v27, v7

    move-object/from16 v7, v28

    .end local v28    # "id":Ljava/lang/String;
    .local v7, "id":Ljava/lang/String;
    invoke-virtual {v2, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v28

    if-eqz v28, :cond_a

    .line 133
    nop

    .line 134
    move-object/from16 v28, v2

    .end local v2    # "ids":Ljava/util/HashSet;
    .local v28, "ids":Ljava/util/HashSet;
    new-instance v2, Lcom/moran/reader/Folder;

    .line 135
    invoke-static {v7}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 136
    move/from16 v30, v10

    .end local v10    # "newMarks":I
    .local v30, "newMarks":I
    const-string v10, "name"

    move-object/from16 v31, v12

    .end local v12    # "txt":Ljava/lang/String;
    .local v31, "txt":Ljava/lang/String;
    const-string v12, "\u6587\u4ef6\u5939"

    invoke-virtual {v5, v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 137
    const-string v12, "private"

    move-object/from16 v32, v9

    const/4 v9, 0x0

    .end local v9    # "prefsJson":Ljava/lang/Object;
    .local v32, "prefsJson":Ljava/lang/Object;
    invoke-virtual {v5, v12, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v12

    .line 138
    const-string v9, "passHash"

    invoke-virtual {v5, v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 134
    invoke-direct {v2, v7, v10, v12, v9}, Lcom/moran/reader/Folder;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 133
    invoke-interface {v14, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 141
    add-int/lit8 v26, v26, 0x1

    goto :goto_b

    .line 132
    .end local v28    # "ids":Ljava/util/HashSet;
    .end local v30    # "newMarks":I
    .end local v31    # "txt":Ljava/lang/String;
    .end local v32    # "prefsJson":Ljava/lang/Object;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v10    # "newMarks":I
    .restart local v12    # "txt":Ljava/lang/String;
    :cond_a
    move-object/from16 v28, v2

    move-object/from16 v32, v9

    move/from16 v30, v10

    move-object/from16 v31, v12

    .line 129
    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v5    # "o":Lorg/json/JSONObject;
    .end local v7    # "id":Ljava/lang/String;
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v10    # "newMarks":I
    .end local v12    # "txt":Ljava/lang/String;
    .restart local v28    # "ids":Ljava/util/HashSet;
    .restart local v30    # "newMarks":I
    .restart local v31    # "txt":Ljava/lang/String;
    .restart local v32    # "prefsJson":Ljava/lang/Object;
    :goto_b
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v5, v22

    move/from16 v7, v27

    move-object/from16 v2, v28

    move/from16 v10, v30

    move-object/from16 v12, v31

    move-object/from16 v9, v32

    goto :goto_a

    .end local v22    # "arr":Lorg/json/JSONArray;
    .end local v28    # "ids":Ljava/util/HashSet;
    .end local v30    # "newMarks":I
    .end local v31    # "txt":Ljava/lang/String;
    .end local v32    # "prefsJson":Ljava/lang/Object;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .local v5, "arr":Lorg/json/JSONArray;
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v10    # "newMarks":I
    .restart local v12    # "txt":Ljava/lang/String;
    :cond_b
    move-object/from16 v28, v2

    move-object/from16 v22, v5

    move-object/from16 v32, v9

    move/from16 v30, v10

    move-object/from16 v31, v12

    .line 144
    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v5    # "arr":Lorg/json/JSONArray;
    .end local v6    # "i":I
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v10    # "newMarks":I
    .end local v12    # "txt":Ljava/lang/String;
    .restart local v22    # "arr":Lorg/json/JSONArray;
    .restart local v28    # "ids":Ljava/util/HashSet;
    .restart local v30    # "newMarks":I
    .restart local v31    # "txt":Ljava/lang/String;
    .restart local v32    # "prefsJson":Ljava/lang/Object;
    sget-object v2, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v2, v1, v14}, Lcom/moran/reader/Store;->saveFolders(Landroid/content/Context;Ljava/util/List;)V

    .line 145
    nop

    .end local v14    # "folders":Ljava/util/List;
    .end local v18    # "$i$a$-let-Backup$import$1$2":I
    .end local v22    # "arr":Lorg/json/JSONArray;
    .end local v28    # "ids":Ljava/util/HashSet;
    .end local v31    # "txt":Ljava/lang/String;
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 125
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_c

    .end local v23    # "newRules":I
    .end local v24    # "newBooks":I
    .end local v25    # "newFavorites":I
    .end local v26    # "newFolders":I
    .end local v30    # "newMarks":I
    .end local v32    # "prefsJson":Ljava/lang/Object;
    .local v2, "newBooks":I
    .local v5, "newFavorites":I
    .local v6, "newRules":I
    .local v7, "newFolders":I
    .restart local v9    # "prefsJson":Ljava/lang/Object;
    .restart local v10    # "newMarks":I
    :cond_c
    move/from16 v24, v2

    move/from16 v25, v5

    move/from16 v23, v6

    move/from16 v26, v7

    move-object/from16 v32, v9

    move/from16 v30, v10

    .end local v2    # "newBooks":I
    .end local v5    # "newFavorites":I
    .end local v6    # "newRules":I
    .end local v7    # "newFolders":I
    .end local v9    # "prefsJson":Ljava/lang/Object;
    .end local v10    # "newMarks":I
    .restart local v23    # "newRules":I
    .restart local v24    # "newBooks":I
    .restart local v25    # "newFavorites":I
    .restart local v26    # "newFolders":I
    .restart local v30    # "newMarks":I
    .restart local v32    # "prefsJson":Ljava/lang/Object;
    :goto_c
    move/from16 v7, v26

    .line 148
    .end local v26    # "newFolders":I
    .restart local v7    # "newFolders":I
    invoke-virtual {v8, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_11

    const-string v6, "chapter"

    if-eqz v2, :cond_16

    .local v2, "txt":Ljava/lang/String;
    const/4 v9, 0x0

    .line 149
    .local v9, "$i$a$-let-Backup$import$1$3":I
    :try_start_17
    sget-object v10, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v10, v1}, Lcom/moran/reader/Store;->loadBooks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v10

    .line 150
    .local v10, "books":Ljava/util/List;
    move-object v12, v10

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$associateBy$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 302
    .local v14, "$i$f$associateBy":I
    const/16 v4, 0xa

    invoke-static {v12, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-static {v5}, Lkotlin/collections/MapsKt;->mapCapacity(I)I

    move-result v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 303
    .local v4, "capacity$iv":I
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5, v4}, Ljava/util/LinkedHashMap;-><init>(I)V

    check-cast v5, Ljava/util/Map;

    .local v5, "destination$iv$iv":Ljava/util/Map;
    move-object/from16 v18, v12

    .local v18, "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    const/16 v22, 0x0

    .line 304
    .local v22, "$i$f$associateByTo":I
    invoke-interface/range {v18 .. v18}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_d
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v31

    if-eqz v31, :cond_d

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v31

    move-object/from16 v33, v31

    .line 305
    .local v33, "element$iv$iv":Ljava/lang/Object;
    move/from16 v31, v4

    move-object/from16 v4, v33

    .end local v33    # "element$iv$iv":Ljava/lang/Object;
    .local v4, "element$iv$iv":Ljava/lang/Object;
    .local v31, "capacity$iv":I
    move-object/from16 v33, v4

    check-cast v33, Lcom/moran/reader/Book;

    .local v33, "it":Lcom/moran/reader/Book;
    const/16 v34, 0x0

    .line 150
    .local v34, "$i$a$-associateBy-Backup$import$1$3$index$1":I
    move/from16 v35, v9

    .end local v9    # "$i$a$-let-Backup$import$1$3":I
    .local v35, "$i$a$-let-Backup$import$1$3":I
    invoke-virtual/range {v33 .. v33}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v9

    .line 305
    .end local v33    # "it":Lcom/moran/reader/Book;
    .end local v34    # "$i$a$-associateBy-Backup$import$1$3$index$1":I
    invoke-interface {v5, v9, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move/from16 v4, v31

    move/from16 v9, v35

    goto :goto_d

    .line 307
    .end local v31    # "capacity$iv":I
    .end local v35    # "$i$a$-let-Backup$import$1$3":I
    .local v4, "capacity$iv":I
    .restart local v9    # "$i$a$-let-Backup$import$1$3":I
    :cond_d
    move/from16 v31, v4

    move/from16 v35, v9

    .line 303
    .end local v4    # "capacity$iv":I
    .end local v5    # "destination$iv$iv":Ljava/util/Map;
    .end local v9    # "$i$a$-let-Backup$import$1$3":I
    .end local v18    # "$this$associateByTo$iv$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$associateByTo":I
    .restart local v31    # "capacity$iv":I
    .restart local v35    # "$i$a$-let-Backup$import$1$3":I
    nop

    .line 150
    .end local v12    # "$this$associateBy$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$associateBy":I
    .end local v31    # "capacity$iv":I
    invoke-static {v5}, Lkotlin/collections/MapsKt;->toMutableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v4

    .line 151
    .local v4, "index":Ljava/util/Map;
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v2}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 152
    .local v5, "arr":Lorg/json/JSONArray;
    const/4 v9, 0x0

    .local v9, "i":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v12
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_11

    :goto_e
    if-ge v9, v12, :cond_15

    .line 153
    :try_start_18
    invoke-virtual {v5, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 154
    .local v14, "o":Lorg/json/JSONObject;
    invoke-virtual {v14, v13}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    move-object/from16 v22, v18

    .line 155
    .local v22, "id":Ljava/lang/String;
    move-object/from16 v18, v2

    .end local v2    # "txt":Ljava/lang/String;
    .local v18, "txt":Ljava/lang/String;
    const-string v2, "file"

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 156
    .local v2, "oldPath":Ljava/lang/String;
    move-object/from16 v28, v5

    .end local v5    # "arr":Lorg/json/JSONArray;
    .local v28, "arr":Lorg/json/JSONArray;
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    .line 157
    .local v5, "name":Ljava/lang/String;
    invoke-virtual {v11, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v31

    check-cast v31, Ljava/io/File;
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_10

    if-nez v31, :cond_e

    move-object/from16 v33, v2

    .end local v2    # "oldPath":Ljava/lang/String;
    .local v33, "oldPath":Ljava/lang/String;
    :try_start_19
    new-instance v2, Ljava/io/File;

    move-object/from16 v34, v11

    move-object/from16 v11, v29

    .end local v29    # "booksDir":Ljava/io/File;
    .local v11, "booksDir":Ljava/io/File;
    .local v34, "importedFiles":Ljava/util/HashMap;
    invoke-direct {v2, v11, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_11

    move-object/from16 v31, v2

    goto :goto_f

    .end local v33    # "oldPath":Ljava/lang/String;
    .end local v34    # "importedFiles":Ljava/util/HashMap;
    .restart local v2    # "oldPath":Ljava/lang/String;
    .local v11, "importedFiles":Ljava/util/HashMap;
    .restart local v29    # "booksDir":Ljava/io/File;
    :cond_e
    move-object/from16 v33, v2

    move-object/from16 v34, v11

    move-object/from16 v11, v29

    .end local v2    # "oldPath":Ljava/lang/String;
    .end local v29    # "booksDir":Ljava/io/File;
    .local v11, "booksDir":Ljava/io/File;
    .restart local v33    # "oldPath":Ljava/lang/String;
    .restart local v34    # "importedFiles":Ljava/util/HashMap;
    :goto_f
    :try_start_1a
    invoke-static/range {v31 .. v31}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v2, v31

    .line 158
    .local v2, "local":Ljava/io/File;
    move-object/from16 v29, v5

    move-object/from16 v5, v22

    .end local v22    # "id":Ljava/lang/String;
    .local v5, "id":Ljava/lang/String;
    .local v29, "name":Ljava/lang/String;
    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v22

    check-cast v22, Lcom/moran/reader/Book;
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_10

    .line 159
    .local v22, "existing":Lcom/moran/reader/Book;
    move-object/from16 v31, v11

    .end local v11    # "booksDir":Ljava/io/File;
    .local v31, "booksDir":Ljava/io/File;
    const-string v11, "getAbsolutePath(...)"

    if-nez v22, :cond_10

    .line 160
    :try_start_1b
    new-instance v44, Lcom/moran/reader/Book;

    .line 161
    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 162
    move/from16 v46, v12

    const-string v12, "title"

    move/from16 v47, v7

    .end local v7    # "newFolders":I
    .local v47, "newFolders":I
    const-string v7, "\u672a\u547d\u540d"

    invoke-virtual {v14, v12, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 163
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 164
    const-string v11, "type"

    move-object/from16 v48, v3

    const-string v3, "txt"

    invoke-virtual {v14, v11, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 165
    const/4 v11, 0x0

    invoke-virtual {v14, v6, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v41

    .line 166
    const-string v11, "progress"

    move-object/from16 v51, v2

    move-object/from16 v49, v8

    move/from16 v50, v9

    const-wide/16 v8, 0x0

    .end local v2    # "local":Ljava/io/File;
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v9    # "i":I
    .local v49, "data":Ljava/util/HashMap;
    .local v50, "i":I
    .local v51, "local":Ljava/io/File;
    invoke-virtual {v14, v11, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 167
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_f

    const/16 v43, 0x0

    goto :goto_10

    :cond_f
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v43, v2

    .line 160
    :goto_10
    move-object/from16 v36, v44

    move-object/from16 v37, v5

    move-object/from16 v38, v7

    move-object/from16 v39, v12

    move-object/from16 v40, v3

    move/from16 v42, v1

    invoke-direct/range {v36 .. v43}, Lcom/moran/reader/Book;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;)V

    move-object/from16 v1, v44

    .line 169
    .local v1, "b":Lcom/moran/reader/Book;
    invoke-interface {v10, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 170
    invoke-interface {v4, v5, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 171
    add-int/lit8 v24, v24, 0x1

    move-object/from16 v52, v0

    .end local v1    # "b":Lcom/moran/reader/Book;
    goto/16 :goto_13

    .line 172
    .end local v47    # "newFolders":I
    .end local v49    # "data":Ljava/util/HashMap;
    .end local v50    # "i":I
    .end local v51    # "local":Ljava/io/File;
    .restart local v2    # "local":Ljava/io/File;
    .restart local v7    # "newFolders":I
    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v9    # "i":I
    :cond_10
    move-object/from16 v51, v2

    move-object/from16 v48, v3

    move/from16 v47, v7

    move-object/from16 v49, v8

    move/from16 v50, v9

    move/from16 v46, v12

    .end local v2    # "local":Ljava/io/File;
    .end local v7    # "newFolders":I
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v9    # "i":I
    .restart local v47    # "newFolders":I
    .restart local v49    # "data":Ljava/util/HashMap;
    .restart local v50    # "i":I
    .restart local v51    # "local":Ljava/io/File;
    new-instance v1, Ljava/io/File;

    invoke-virtual/range {v22 .. v22}, Lcom/moran/reader/Book;->getFile()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_13

    invoke-virtual/range {v51 .. v51}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_13

    .line 173
    move-object v1, v10

    .local v1, "$this$indexOfFirst$iv":Ljava/util/List;
    const/4 v2, 0x0

    .line 308
    .local v2, "$i$f$indexOfFirst":I
    const/4 v3, 0x0

    .line 309
    .local v3, "index$iv":I
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_11
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 310
    .local v8, "item$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/moran/reader/Book;

    .local v9, "it":Lcom/moran/reader/Book;
    const/4 v12, 0x0

    .line 173
    .local v12, "$i$a$-indexOfFirst-Backup$import$1$3$pos$1":I
    move-object/from16 v52, v0

    invoke-virtual {v9}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    .line 310
    .end local v9    # "it":Lcom/moran/reader/Book;
    .end local v12    # "$i$a$-indexOfFirst-Backup$import$1$3$pos$1":I
    if-eqz v0, :cond_11

    .line 311
    goto :goto_12

    .line 312
    :cond_11
    nop

    .end local v8    # "item$iv":Ljava/lang/Object;
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, v52

    goto :goto_11

    .line 314
    :cond_12
    move-object/from16 v52, v0

    const/4 v0, -0x1

    move v3, v0

    .line 173
    .end local v1    # "$this$indexOfFirst$iv":Ljava/util/List;
    .end local v2    # "$i$f$indexOfFirst":I
    .end local v3    # "index$iv":I
    :goto_12
    move v0, v3

    .line 174
    .local v0, "pos":I
    if-ltz v0, :cond_14

    invoke-virtual/range {v51 .. v51}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v44, 0x7b

    const/16 v45, 0x0

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x0

    move-object/from16 v36, v22

    move-object/from16 v39, v1

    invoke-static/range {v36 .. v45}, Lcom/moran/reader/Book;->copy$default(Lcom/moran/reader/Book;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;ILjava/lang/Object;)Lcom/moran/reader/Book;

    move-result-object v1

    invoke-interface {v10, v0, v1}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_13

    .line 172
    .end local v0    # "pos":I
    :cond_13
    move-object/from16 v52, v0

    .line 152
    .end local v5    # "id":Ljava/lang/String;
    .end local v14    # "o":Lorg/json/JSONObject;
    .end local v22    # "existing":Lcom/moran/reader/Book;
    .end local v29    # "name":Ljava/lang/String;
    .end local v33    # "oldPath":Ljava/lang/String;
    .end local v51    # "local":Ljava/io/File;
    :cond_14
    :goto_13
    add-int/lit8 v9, v50, 0x1

    move-object/from16 v1, p1

    move-object/from16 v2, v18

    move-object/from16 v5, v28

    move-object/from16 v29, v31

    move-object/from16 v11, v34

    move/from16 v12, v46

    move/from16 v7, v47

    move-object/from16 v3, v48

    move-object/from16 v8, v49

    move-object/from16 v0, v52

    .end local v50    # "i":I
    .local v9, "i":I
    goto/16 :goto_e

    .end local v18    # "txt":Ljava/lang/String;
    .end local v28    # "arr":Lorg/json/JSONArray;
    .end local v31    # "booksDir":Ljava/io/File;
    .end local v34    # "importedFiles":Ljava/util/HashMap;
    .end local v47    # "newFolders":I
    .end local v49    # "data":Ljava/util/HashMap;
    .local v2, "txt":Ljava/lang/String;
    .local v5, "arr":Lorg/json/JSONArray;
    .restart local v7    # "newFolders":I
    .local v8, "data":Ljava/util/HashMap;
    .local v11, "importedFiles":Ljava/util/HashMap;
    .local v29, "booksDir":Ljava/io/File;
    :cond_15
    move-object/from16 v18, v2

    move-object/from16 v48, v3

    move-object/from16 v28, v5

    move/from16 v47, v7

    move-object/from16 v49, v8

    move/from16 v50, v9

    move-object/from16 v34, v11

    move-object/from16 v31, v29

    .line 177
    .end local v2    # "txt":Ljava/lang/String;
    .end local v5    # "arr":Lorg/json/JSONArray;
    .end local v7    # "newFolders":I
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v9    # "i":I
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v18    # "txt":Ljava/lang/String;
    .restart local v28    # "arr":Lorg/json/JSONArray;
    .restart local v31    # "booksDir":Ljava/io/File;
    .restart local v34    # "importedFiles":Ljava/util/HashMap;
    .restart local v47    # "newFolders":I
    .restart local v49    # "data":Ljava/util/HashMap;
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_10

    move-object/from16 v1, p1

    :try_start_1c
    invoke-virtual {v0, v1, v10}, Lcom/moran/reader/Store;->saveBooks(Landroid/content/Context;Ljava/util/List;)V

    .line 178
    nop

    .end local v4    # "index":Ljava/util/Map;
    .end local v10    # "books":Ljava/util/List;
    .end local v18    # "txt":Ljava/lang/String;
    .end local v28    # "arr":Lorg/json/JSONArray;
    .end local v35    # "$i$a$-let-Backup$import$1$3":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 148
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_14

    .line 88
    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v23    # "newRules":I
    .end local v24    # "newBooks":I
    .end local v25    # "newFavorites":I
    .end local v30    # "newMarks":I
    .end local v31    # "booksDir":Ljava/io/File;
    .end local v32    # "prefsJson":Ljava/lang/Object;
    .end local v34    # "importedFiles":Ljava/util/HashMap;
    .end local v47    # "newFolders":I
    .end local v49    # "data":Ljava/util/HashMap;
    :catchall_10
    move-exception v0

    move-object/from16 v1, p1

    goto/16 :goto_2b

    .line 148
    .restart local v7    # "newFolders":I
    .restart local v8    # "data":Ljava/util/HashMap;
    .restart local v11    # "importedFiles":Ljava/util/HashMap;
    .restart local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .restart local v21    # "$i$a$-runCatching-Backup$import$1":I
    .restart local v23    # "newRules":I
    .restart local v24    # "newBooks":I
    .restart local v25    # "newFavorites":I
    .restart local v29    # "booksDir":Ljava/io/File;
    .restart local v30    # "newMarks":I
    .restart local v32    # "prefsJson":Ljava/lang/Object;
    :cond_16
    move-object/from16 v48, v3

    move/from16 v47, v7

    move-object/from16 v49, v8

    move-object/from16 v34, v11

    move-object/from16 v31, v29

    .end local v7    # "newFolders":I
    .end local v8    # "data":Ljava/util/HashMap;
    .end local v11    # "importedFiles":Ljava/util/HashMap;
    .end local v29    # "booksDir":Ljava/io/File;
    .restart local v31    # "booksDir":Ljava/io/File;
    .restart local v34    # "importedFiles":Ljava/util/HashMap;
    .restart local v47    # "newFolders":I
    .restart local v49    # "data":Ljava/util/HashMap;
    :goto_14
    move/from16 v2, v24

    .line 181
    .end local v24    # "newBooks":I
    .local v2, "newBooks":I
    const-string v0, "data/favorites.json"

    move-object/from16 v3, v49

    .end local v49    # "data":Ljava/util/HashMap;
    .local v3, "data":Ljava/util/HashMap;
    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_11

    const-string v4, "created"

    const-string v5, "text"

    const-string v7, "chapterTitle"

    const-string v8, "bookId"

    if-eqz v0, :cond_1c

    .local v0, "txt":Ljava/lang/String;
    const/4 v10, 0x0

    .line 182
    .local v10, "$i$a$-let-Backup$import$1$4":I
    :try_start_1d
    sget-object v11, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v11, v1}, Lcom/moran/reader/Store;->loadFavorites(Landroid/content/Context;)Ljava/util/List;

    move-result-object v11

    .line 183
    .local v11, "list":Ljava/util/List;
    move-object v12, v11

    check-cast v12, Ljava/lang/Iterable;

    .local v12, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 315
    .local v14, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    move/from16 v22, v10

    move/from16 v24, v14

    const/16 v10, 0xa

    .end local v10    # "$i$a$-let-Backup$import$1$4":I
    .end local v14    # "$i$f$map":I
    .local v22, "$i$a$-let-Backup$import$1$4":I
    .local v24, "$i$f$map":I
    invoke-static {v12, v10}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v14

    invoke-direct {v9, v14}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v12

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v14, 0x0

    .line 316
    .local v14, "$i$f$mapTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v28

    :goto_15
    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->hasNext()Z

    move-result v29

    if-eqz v29, :cond_17

    invoke-interface/range {v28 .. v28}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v29

    .line 317
    .local v29, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v33, v29

    check-cast v33, Lcom/moran/reader/Favorite;

    .local v33, "it":Lcom/moran/reader/Favorite;
    const/16 v35, 0x0

    .line 183
    .local v35, "$i$a$-map-Backup$import$1$4$ids$1":I
    move-object/from16 v36, v10

    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v36, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v33 .. v33}, Lcom/moran/reader/Favorite;->getId()Ljava/lang/String;

    move-result-object v10

    .line 317
    .end local v33    # "it":Lcom/moran/reader/Favorite;
    .end local v35    # "$i$a$-map-Backup$import$1$4$ids$1":I
    invoke-interface {v9, v10}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v10, v36

    goto :goto_15

    .line 318
    .end local v29    # "item$iv$iv":Ljava/lang/Object;
    .end local v36    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    :cond_17
    move-object/from16 v36, v10

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v14    # "$i$f$mapTo":I
    check-cast v9, Ljava/util/List;

    .line 315
    nop

    .end local v12    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v24    # "$i$f$map":I
    check-cast v9, Ljava/lang/Iterable;

    .line 183
    invoke-static {v9}, Lkotlin/collections/CollectionsKt;->toHashSet(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object v9

    .line 184
    .local v9, "ids":Ljava/util/HashSet;
    new-instance v10, Lorg/json/JSONArray;

    invoke-direct {v10, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 185
    .local v10, "arr":Lorg/json/JSONArray;
    const/4 v12, 0x0

    .local v12, "i":I
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v14

    :goto_16
    if-ge v12, v14, :cond_1b

    .line 186
    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v24

    move-object/from16 v28, v24

    .line 187
    .local v28, "o":Lorg/json/JSONObject;
    move-object/from16 v24, v0

    move-object/from16 v0, v28

    move-object/from16 v28, v10

    move-object/from16 v10, v48

    .end local v10    # "arr":Lorg/json/JSONArray;
    .local v0, "o":Lorg/json/JSONObject;
    .local v24, "txt":Ljava/lang/String;
    .local v28, "arr":Lorg/json/JSONArray;
    invoke-virtual {v0, v13, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v29

    move-object/from16 v33, v29

    .line 188
    .local v33, "id":Ljava/lang/String;
    invoke-static/range {v33 .. v33}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move/from16 v29, v14

    move-object/from16 v14, v33

    .end local v33    # "id":Ljava/lang/String;
    .local v14, "id":Ljava/lang/String;
    move-object/from16 v33, v14

    check-cast v33, Ljava/lang/CharSequence;

    invoke-interface/range {v33 .. v33}, Ljava/lang/CharSequence;->length()I

    move-result v33

    if-nez v33, :cond_18

    const/16 v33, 0x1

    goto :goto_17

    :cond_18
    const/16 v33, 0x0

    :goto_17
    if-nez v33, :cond_1a

    invoke-virtual {v9, v14}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v33

    if-nez v33, :cond_19

    move/from16 v44, v2

    move-object/from16 v49, v5

    move-object/from16 v45, v6

    move-object/from16 v48, v7

    move-object/from16 v46, v8

    move-object/from16 v33, v9

    move/from16 v51, v12

    move-object/from16 v50, v13

    goto/16 :goto_18

    .line 189
    :cond_19
    nop

    .line 190
    move-object/from16 v33, v9

    .end local v9    # "ids":Ljava/util/HashSet;
    .local v33, "ids":Ljava/util/HashSet;
    new-instance v9, Lcom/moran/reader/Favorite;

    .line 191
    nop

    .line 192
    move/from16 v44, v2

    .end local v2    # "newBooks":I
    .local v44, "newBooks":I
    invoke-virtual {v0, v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 193
    move-object/from16 v45, v6

    const-string v6, "bookTitle"

    invoke-virtual {v0, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 194
    move-object/from16 v46, v8

    invoke-virtual {v0, v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 195
    move-object/from16 v48, v7

    invoke-virtual {v0, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    move-object/from16 v49, v5

    const-string v5, "note"

    invoke-virtual {v0, v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 197
    move/from16 v51, v12

    move-object/from16 v50, v13

    .end local v12    # "i":I
    .local v51, "i":I
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    invoke-virtual {v0, v4, v12, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v42

    .line 190
    move-object/from16 v35, v9

    move-object/from16 v36, v14

    move-object/from16 v37, v2

    move-object/from16 v38, v6

    move-object/from16 v39, v8

    move-object/from16 v40, v7

    move-object/from16 v41, v5

    invoke-direct/range {v35 .. v43}, Lcom/moran/reader/Favorite;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    .line 189
    invoke-interface {v11, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 200
    add-int/lit8 v25, v25, 0x1

    goto :goto_18

    .line 188
    .end local v33    # "ids":Ljava/util/HashSet;
    .end local v44    # "newBooks":I
    .end local v51    # "i":I
    .restart local v2    # "newBooks":I
    .restart local v9    # "ids":Ljava/util/HashSet;
    .restart local v12    # "i":I
    :cond_1a
    move/from16 v44, v2

    move-object/from16 v49, v5

    move-object/from16 v45, v6

    move-object/from16 v48, v7

    move-object/from16 v46, v8

    move-object/from16 v33, v9

    move/from16 v51, v12

    move-object/from16 v50, v13

    .line 185
    .end local v0    # "o":Lorg/json/JSONObject;
    .end local v2    # "newBooks":I
    .end local v9    # "ids":Ljava/util/HashSet;
    .end local v12    # "i":I
    .end local v14    # "id":Ljava/lang/String;
    .restart local v33    # "ids":Ljava/util/HashSet;
    .restart local v44    # "newBooks":I
    .restart local v51    # "i":I
    :goto_18
    add-int/lit8 v12, v51, 0x1

    move-object/from16 v0, v24

    move/from16 v14, v29

    move-object/from16 v9, v33

    move/from16 v2, v44

    move-object/from16 v6, v45

    move-object/from16 v8, v46

    move-object/from16 v7, v48

    move-object/from16 v5, v49

    move-object/from16 v13, v50

    move-object/from16 v48, v10

    move-object/from16 v10, v28

    .end local v51    # "i":I
    .restart local v12    # "i":I
    goto/16 :goto_16

    .end local v24    # "txt":Ljava/lang/String;
    .end local v28    # "arr":Lorg/json/JSONArray;
    .end local v33    # "ids":Ljava/util/HashSet;
    .end local v44    # "newBooks":I
    .local v0, "txt":Ljava/lang/String;
    .restart local v2    # "newBooks":I
    .restart local v9    # "ids":Ljava/util/HashSet;
    .restart local v10    # "arr":Lorg/json/JSONArray;
    :cond_1b
    move-object/from16 v24, v0

    move/from16 v44, v2

    move-object/from16 v49, v5

    move-object/from16 v45, v6

    move-object/from16 v46, v8

    move-object/from16 v33, v9

    move-object/from16 v28, v10

    move/from16 v51, v12

    move-object/from16 v50, v13

    move-object/from16 v10, v48

    move-object/from16 v48, v7

    .line 202
    .end local v0    # "txt":Ljava/lang/String;
    .end local v2    # "newBooks":I
    .end local v9    # "ids":Ljava/util/HashSet;
    .end local v10    # "arr":Lorg/json/JSONArray;
    .end local v12    # "i":I
    .restart local v24    # "txt":Ljava/lang/String;
    .restart local v28    # "arr":Lorg/json/JSONArray;
    .restart local v33    # "ids":Ljava/util/HashSet;
    .restart local v44    # "newBooks":I
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v0, v1, v11}, Lcom/moran/reader/Store;->saveFavorites(Landroid/content/Context;Ljava/util/List;)V

    .line 203
    nop

    .end local v11    # "list":Ljava/util/List;
    .end local v22    # "$i$a$-let-Backup$import$1$4":I
    .end local v24    # "txt":Ljava/lang/String;
    .end local v28    # "arr":Lorg/json/JSONArray;
    .end local v33    # "ids":Ljava/util/HashSet;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 181
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_19

    .end local v44    # "newBooks":I
    .restart local v2    # "newBooks":I
    :cond_1c
    move/from16 v44, v2

    move-object/from16 v49, v5

    move-object/from16 v45, v6

    move-object/from16 v46, v8

    move-object/from16 v50, v13

    move-object/from16 v10, v48

    move-object/from16 v48, v7

    .end local v2    # "newBooks":I
    .restart local v44    # "newBooks":I
    :goto_19
    move/from16 v5, v25

    .line 206
    .end local v25    # "newFavorites":I
    .local v5, "newFavorites":I
    const-string v0, "data/rules.json"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_26

    .restart local v0    # "txt":Ljava/lang/String;
    const/4 v2, 0x0

    .line 207
    .local v2, "$i$a$-let-Backup$import$1$5":I
    sget-object v6, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v6, v1}, Lcom/moran/reader/Store;->loadRules(Landroid/content/Context;)Ljava/util/List;

    move-result-object v6

    .line 208
    .local v6, "rules":Ljava/util/List;
    move-object v7, v6

    check-cast v7, Ljava/lang/Iterable;

    .local v7, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 319
    .local v8, "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v7, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v9, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v7

    .local v11, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 320
    .local v12, "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1a
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_1d

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 321
    .local v14, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v22, v14

    check-cast v22, Lcom/moran/reader/Rule;

    .local v22, "it":Lcom/moran/reader/Rule;
    const/16 v24, 0x0

    .line 208
    .local v24, "$i$a$-map-Backup$import$1$5$ids$1":I
    move/from16 v25, v2

    .end local v2    # "$i$a$-let-Backup$import$1$5":I
    .local v25, "$i$a$-let-Backup$import$1$5":I
    invoke-virtual/range {v22 .. v22}, Lcom/moran/reader/Rule;->getId()Ljava/lang/String;

    move-result-object v2

    .line 321
    .end local v22    # "it":Lcom/moran/reader/Rule;
    .end local v24    # "$i$a$-map-Backup$import$1$5$ids$1":I
    invoke-interface {v9, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v2, v25

    goto :goto_1a

    .line 322
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    .end local v25    # "$i$a$-let-Backup$import$1$5":I
    .restart local v2    # "$i$a$-let-Backup$import$1$5":I
    :cond_1d
    move/from16 v25, v2

    .end local v2    # "$i$a$-let-Backup$import$1$5":I
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    .restart local v25    # "$i$a$-let-Backup$import$1$5":I
    move-object v2, v9

    check-cast v2, Ljava/util/List;

    .line 319
    nop

    .end local v7    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$map":I
    check-cast v2, Ljava/lang/Iterable;

    .line 208
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toHashSet(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object v2

    .line 209
    .local v2, "ids":Ljava/util/HashSet;
    move-object v7, v6

    check-cast v7, Ljava/lang/Iterable;

    .restart local v7    # "$this$map$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 323
    .restart local v8    # "$i$f$map":I
    new-instance v9, Ljava/util/ArrayList;

    const/16 v11, 0xa

    invoke-static {v7, v11}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v12

    invoke-direct {v9, v12}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v9, Ljava/util/Collection;

    .restart local v9    # "destination$iv$iv":Ljava/util/Collection;
    move-object v11, v7

    .restart local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v12, 0x0

    .line 324
    .restart local v12    # "$i$f$mapTo":I
    invoke-interface {v11}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1b
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v14
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_11

    move-object/from16 v22, v7

    .end local v7    # "$this$map$iv":Ljava/lang/Iterable;
    .local v22, "$this$map$iv":Ljava/lang/Iterable;
    const-string v7, "|"

    if-eqz v14, :cond_1e

    :try_start_1e
    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    .line 325
    .restart local v14    # "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v24, v14

    check-cast v24, Lcom/moran/reader/Rule;

    .local v24, "it":Lcom/moran/reader/Rule;
    const/16 v28, 0x0

    .line 209
    .local v28, "$i$a$-map-Backup$import$1$5$keys$1":I
    move/from16 v29, v8

    .end local v8    # "$i$f$map":I
    .local v29, "$i$f$map":I
    invoke-virtual/range {v24 .. v24}, Lcom/moran/reader/Rule;->getPattern()Ljava/lang/String;

    move-result-object v8

    move-object/from16 v33, v11

    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .local v33, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    invoke-virtual/range {v24 .. v24}, Lcom/moran/reader/Rule;->getColor()Ljava/lang/String;

    move-result-object v11

    move/from16 v35, v12

    .end local v12    # "$i$f$mapTo":I
    .local v35, "$i$f$mapTo":I
    invoke-virtual/range {v24 .. v24}, Lcom/moran/reader/Rule;->getBookId()Ljava/lang/String;

    move-result-object v12

    move-object/from16 v36, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 325
    .end local v24    # "it":Lcom/moran/reader/Rule;
    .end local v28    # "$i$a$-map-Backup$import$1$5$keys$1":I
    invoke-interface {v9, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-object/from16 v7, v22

    move/from16 v8, v29

    move-object/from16 v11, v33

    move/from16 v12, v35

    move-object/from16 v13, v36

    goto :goto_1b

    .line 326
    .end local v14    # "item$iv$iv":Ljava/lang/Object;
    .end local v29    # "$i$f$map":I
    .end local v33    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v35    # "$i$f$mapTo":I
    .restart local v8    # "$i$f$map":I
    .restart local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .restart local v12    # "$i$f$mapTo":I
    :cond_1e
    move/from16 v29, v8

    move-object/from16 v33, v11

    move/from16 v35, v12

    .end local v8    # "$i$f$map":I
    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v11    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v12    # "$i$f$mapTo":I
    .restart local v29    # "$i$f$map":I
    move-object v8, v9

    check-cast v8, Ljava/util/List;

    .line 323
    nop

    .end local v22    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v29    # "$i$f$map":I
    check-cast v8, Ljava/lang/Iterable;

    .line 209
    invoke-static {v8}, Lkotlin/collections/CollectionsKt;->toHashSet(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object v8

    .line 210
    .local v8, "keys":Ljava/util/HashSet;
    new-instance v9, Lorg/json/JSONArray;

    invoke-direct {v9, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 211
    .local v9, "arr":Lorg/json/JSONArray;
    const/4 v11, 0x0

    .local v11, "i":I
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    :goto_1c
    if-ge v11, v12, :cond_25

    .line 212
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 213
    .local v13, "o":Lorg/json/JSONObject;
    move-object/from16 v14, v50

    invoke-virtual {v13, v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v22

    move-object/from16 v24, v22

    .line 214
    .local v24, "id":Ljava/lang/String;
    move-object/from16 v22, v0

    .end local v0    # "txt":Ljava/lang/String;
    .local v22, "txt":Ljava/lang/String;
    const-string v0, "pattern"

    invoke-virtual {v13, v0, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    .local v0, "pattern":Ljava/lang/String;
    move-object/from16 v28, v9

    .end local v9    # "arr":Lorg/json/JSONArray;
    .local v28, "arr":Lorg/json/JSONArray;
    const-string v9, "color"

    move/from16 v29, v12

    const-string v12, "#D32F2F"

    invoke-virtual {v13, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 216
    .local v9, "color":Ljava/lang/String;
    move-object/from16 v12, v46

    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v33

    if-eqz v33, :cond_1f

    const/16 v33, 0x0

    goto :goto_1d

    :cond_1f
    invoke-virtual {v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v33

    :goto_1d
    move-object/from16 v43, v33

    .line 217
    .local v43, "bookId":Ljava/lang/String;
    move/from16 v33, v5

    .end local v5    # "newFavorites":I
    .local v33, "newFavorites":I
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v46, v7

    move-object/from16 v7, v43

    .end local v43    # "bookId":Ljava/lang/String;
    .local v7, "bookId":Ljava/lang/String;
    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 218
    .local v5, "key":Ljava/lang/String;
    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object/from16 v35, v0

    check-cast v35, Ljava/lang/CharSequence;

    invoke-static/range {v35 .. v35}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v35

    if-nez v35, :cond_24

    move-object/from16 v43, v4

    move-object/from16 v4, v24

    .end local v24    # "id":Ljava/lang/String;
    .local v4, "id":Ljava/lang/String;
    invoke-virtual {v2, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_23

    invoke-virtual {v8, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v24

    if-nez v24, :cond_20

    move-object/from16 v50, v2

    goto/16 :goto_20

    .line 219
    :cond_20
    nop

    .line 220
    nop

    .line 221
    move-object/from16 v24, v4

    check-cast v24, Ljava/lang/CharSequence;

    invoke-interface/range {v24 .. v24}, Ljava/lang/CharSequence;->length()I

    move-result v35

    if-nez v35, :cond_21

    const/16 v35, 0x1

    goto :goto_1e

    :cond_21
    const/16 v35, 0x0

    :goto_1e
    if-eqz v35, :cond_22

    .line 297
    const/16 v24, 0x0

    .line 221
    .local v24, "$i$a$-ifEmpty-Backup$import$1$5$1":I
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v35

    invoke-virtual/range {v35 .. v35}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v35

    move-object/from16 v50, v2

    move-object/from16 v2, v35

    .end local v24    # "$i$a$-ifEmpty-Backup$import$1$5$1":I
    goto :goto_1f

    :cond_22
    move-object/from16 v50, v2

    move-object/from16 v2, v24

    .end local v2    # "ids":Ljava/util/HashSet;
    .local v50, "ids":Ljava/util/HashSet;
    :goto_1f
    move-object/from16 v24, v4

    .end local v4    # "id":Ljava/lang/String;
    .local v24, "id":Ljava/lang/String;
    const-string v4, "ifEmpty(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v36, v2

    check-cast v36, Ljava/lang/String;

    .line 222
    nop

    .line 223
    invoke-static {v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 224
    const-string v2, "background"

    invoke-virtual {v13, v2, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 225
    const-string v4, "bold"

    move-object/from16 v51, v5

    const/4 v5, 0x0

    .end local v5    # "key":Ljava/lang/String;
    .local v51, "key":Ljava/lang/String;
    invoke-virtual {v13, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v40

    .line 226
    nop

    .line 227
    const-string v4, "enabled"

    const/4 v5, 0x1

    invoke-virtual {v13, v4, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v42

    .line 220
    new-instance v4, Lcom/moran/reader/Rule;

    move-object/from16 v35, v4

    move-object/from16 v37, v0

    move-object/from16 v38, v9

    move-object/from16 v39, v2

    move-object/from16 v41, v7

    invoke-direct/range {v35 .. v42}, Lcom/moran/reader/Rule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)V

    .line 219
    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 230
    add-int/lit8 v23, v23, 0x1

    goto :goto_20

    .line 218
    .end local v24    # "id":Ljava/lang/String;
    .end local v50    # "ids":Ljava/util/HashSet;
    .end local v51    # "key":Ljava/lang/String;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .restart local v4    # "id":Ljava/lang/String;
    .restart local v5    # "key":Ljava/lang/String;
    :cond_23
    move-object/from16 v50, v2

    move-object/from16 v24, v4

    move-object/from16 v51, v5

    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v4    # "id":Ljava/lang/String;
    .end local v5    # "key":Ljava/lang/String;
    .restart local v24    # "id":Ljava/lang/String;
    .restart local v50    # "ids":Ljava/util/HashSet;
    .restart local v51    # "key":Ljava/lang/String;
    goto :goto_20

    .end local v50    # "ids":Ljava/util/HashSet;
    .end local v51    # "key":Ljava/lang/String;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .restart local v5    # "key":Ljava/lang/String;
    :cond_24
    move-object/from16 v50, v2

    move-object/from16 v43, v4

    move-object/from16 v51, v5

    .line 211
    .end local v0    # "pattern":Ljava/lang/String;
    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v5    # "key":Ljava/lang/String;
    .end local v7    # "bookId":Ljava/lang/String;
    .end local v9    # "color":Ljava/lang/String;
    .end local v13    # "o":Lorg/json/JSONObject;
    .end local v24    # "id":Ljava/lang/String;
    .restart local v50    # "ids":Ljava/util/HashSet;
    :goto_20
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v0, v22

    move-object/from16 v9, v28

    move/from16 v5, v33

    move-object/from16 v4, v43

    move-object/from16 v7, v46

    move-object/from16 v2, v50

    move-object/from16 v46, v12

    move-object/from16 v50, v14

    move/from16 v12, v29

    goto/16 :goto_1c

    .end local v22    # "txt":Ljava/lang/String;
    .end local v28    # "arr":Lorg/json/JSONArray;
    .end local v33    # "newFavorites":I
    .end local v50    # "ids":Ljava/util/HashSet;
    .local v0, "txt":Ljava/lang/String;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .local v5, "newFavorites":I
    .local v9, "arr":Lorg/json/JSONArray;
    :cond_25
    move-object/from16 v22, v0

    move-object/from16 v43, v4

    move/from16 v33, v5

    move-object/from16 v28, v9

    move-object/from16 v12, v46

    move-object/from16 v14, v50

    move-object/from16 v50, v2

    .line 232
    .end local v0    # "txt":Ljava/lang/String;
    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v5    # "newFavorites":I
    .end local v9    # "arr":Lorg/json/JSONArray;
    .end local v11    # "i":I
    .restart local v22    # "txt":Ljava/lang/String;
    .restart local v28    # "arr":Lorg/json/JSONArray;
    .restart local v33    # "newFavorites":I
    .restart local v50    # "ids":Ljava/util/HashSet;
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v0, v1, v6}, Lcom/moran/reader/Store;->saveRules(Landroid/content/Context;Ljava/util/List;)V

    .line 233
    nop

    .end local v6    # "rules":Ljava/util/List;
    .end local v8    # "keys":Ljava/util/HashSet;
    .end local v22    # "txt":Ljava/lang/String;
    .end local v25    # "$i$a$-let-Backup$import$1$5":I
    .end local v28    # "arr":Lorg/json/JSONArray;
    .end local v50    # "ids":Ljava/util/HashSet;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 206
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_21

    .end local v33    # "newFavorites":I
    .restart local v5    # "newFavorites":I
    :cond_26
    move-object/from16 v43, v4

    move/from16 v33, v5

    move-object/from16 v12, v46

    move-object/from16 v14, v50

    .end local v5    # "newFavorites":I
    .restart local v33    # "newFavorites":I
    :goto_21
    move/from16 v6, v23

    .line 236
    .end local v23    # "newRules":I
    .local v6, "newRules":I
    const-string v0, "data/bookmarks.json"

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_2c

    .restart local v0    # "txt":Ljava/lang/String;
    const/4 v2, 0x0

    .line 237
    .local v2, "$i$a$-let-Backup$import$1$6":I
    sget-object v4, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v4, v1}, Lcom/moran/reader/Store;->loadBookmarks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v4

    .line 238
    .local v4, "list":Ljava/util/List;
    move-object v5, v4

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 327
    .local v7, "$i$f$map":I
    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v5, v9}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v8, Ljava/util/Collection;

    .local v8, "destination$iv$iv":Ljava/util/Collection;
    move-object v9, v5

    .local v9, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 328
    .local v11, "$i$f$mapTo":I
    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_22
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_27

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    .line 329
    .local v17, "item$iv$iv":Ljava/lang/Object;
    move-object/from16 v19, v17

    check-cast v19, Lcom/moran/reader/Bookmark;

    .local v19, "it":Lcom/moran/reader/Bookmark;
    const/16 v22, 0x0

    .line 238
    .local v22, "$i$a$-map-Backup$import$1$6$ids$1":I
    move/from16 v23, v2

    .end local v2    # "$i$a$-let-Backup$import$1$6":I
    .local v23, "$i$a$-let-Backup$import$1$6":I
    invoke-virtual/range {v19 .. v19}, Lcom/moran/reader/Bookmark;->getId()Ljava/lang/String;

    move-result-object v2

    .line 329
    .end local v19    # "it":Lcom/moran/reader/Bookmark;
    .end local v22    # "$i$a$-map-Backup$import$1$6$ids$1":I
    invoke-interface {v8, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move/from16 v2, v23

    goto :goto_22

    .line 330
    .end local v17    # "item$iv$iv":Ljava/lang/Object;
    .end local v23    # "$i$a$-let-Backup$import$1$6":I
    .restart local v2    # "$i$a$-let-Backup$import$1$6":I
    :cond_27
    move/from16 v23, v2

    .end local v2    # "$i$a$-let-Backup$import$1$6":I
    .end local v8    # "destination$iv$iv":Ljava/util/Collection;
    .end local v9    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$mapTo":I
    .restart local v23    # "$i$a$-let-Backup$import$1$6":I
    move-object v2, v8

    check-cast v2, Ljava/util/List;

    .line 327
    nop

    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$map":I
    check-cast v2, Ljava/lang/Iterable;

    .line 238
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toHashSet(Ljava/lang/Iterable;)Ljava/util/HashSet;

    move-result-object v2

    .line 239
    .local v2, "ids":Ljava/util/HashSet;
    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 240
    .local v5, "arr":Lorg/json/JSONArray;
    const/4 v7, 0x0

    .local v7, "i":I
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v8

    :goto_23
    if-ge v7, v8, :cond_2b

    .line 241
    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 242
    .local v9, "o":Lorg/json/JSONObject;
    invoke-virtual {v9, v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 243
    .local v11, "id":Ljava/lang/String;
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    move-object v13, v11

    check-cast v13, Ljava/lang/CharSequence;

    invoke-interface {v13}, Ljava/lang/CharSequence;->length()I

    move-result v13

    if-nez v13, :cond_28

    const/4 v13, 0x1

    goto :goto_24

    :cond_28
    const/4 v13, 0x0

    :goto_24
    if-nez v13, :cond_2a

    invoke-virtual {v2, v11}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_29

    move-object/from16 v17, v0

    move-object/from16 v19, v2

    move-object/from16 v22, v3

    move-object/from16 v25, v5

    move/from16 v24, v6

    move-object/from16 v29, v14

    move-object/from16 v28, v15

    move-object/from16 v6, v43

    goto/16 :goto_25

    .line 244
    :cond_29
    nop

    .line 245
    new-instance v13, Lcom/moran/reader/Bookmark;

    .line 246
    nop

    .line 247
    move-object/from16 v17, v0

    .end local v0    # "txt":Ljava/lang/String;
    .local v17, "txt":Ljava/lang/String;
    invoke-virtual {v9, v12, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 248
    move-object/from16 v19, v2

    move-object/from16 v22, v3

    move-object/from16 v2, v45

    const/4 v3, 0x0

    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v3    # "data":Ljava/util/HashMap;
    .local v19, "ids":Ljava/util/HashSet;
    .local v22, "data":Ljava/util/HashMap;
    invoke-virtual {v9, v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v53

    .line 249
    const-string v3, "frac"

    move-object/from16 v45, v2

    move-object/from16 v25, v5

    move/from16 v24, v6

    const-wide/16 v5, 0x0

    .end local v5    # "arr":Lorg/json/JSONArray;
    .end local v6    # "newRules":I
    .local v24, "newRules":I
    .local v25, "arr":Lorg/json/JSONArray;
    invoke-virtual {v9, v3, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v2

    double-to-float v2, v2

    .line 250
    move-object/from16 v3, v49

    invoke-virtual {v9, v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 251
    move-object/from16 v49, v3

    move-object/from16 v6, v48

    invoke-virtual {v9, v6, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v15}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 252
    move-object/from16 v29, v14

    move-object/from16 v28, v15

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v14

    move-object/from16 v48, v6

    move-object/from16 v6, v43

    invoke-virtual {v9, v6, v14, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v57

    .line 245
    move-object/from16 v50, v13

    move-object/from16 v51, v11

    move-object/from16 v52, v0

    move/from16 v54, v2

    move-object/from16 v55, v5

    move-object/from16 v56, v3

    invoke-direct/range {v50 .. v58}, Lcom/moran/reader/Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;Ljava/lang/String;J)V

    .line 244
    invoke-interface {v4, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    add-int/lit8 v30, v30, 0x1

    goto :goto_25

    .line 243
    .end local v17    # "txt":Ljava/lang/String;
    .end local v19    # "ids":Ljava/util/HashSet;
    .end local v22    # "data":Ljava/util/HashMap;
    .end local v24    # "newRules":I
    .end local v25    # "arr":Lorg/json/JSONArray;
    .restart local v0    # "txt":Ljava/lang/String;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .restart local v3    # "data":Ljava/util/HashMap;
    .restart local v5    # "arr":Lorg/json/JSONArray;
    .restart local v6    # "newRules":I
    :cond_2a
    move-object/from16 v17, v0

    move-object/from16 v19, v2

    move-object/from16 v22, v3

    move-object/from16 v25, v5

    move/from16 v24, v6

    move-object/from16 v29, v14

    move-object/from16 v28, v15

    move-object/from16 v6, v43

    .line 240
    .end local v0    # "txt":Ljava/lang/String;
    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v3    # "data":Ljava/util/HashMap;
    .end local v5    # "arr":Lorg/json/JSONArray;
    .end local v6    # "newRules":I
    .end local v9    # "o":Lorg/json/JSONObject;
    .end local v11    # "id":Ljava/lang/String;
    .restart local v17    # "txt":Ljava/lang/String;
    .restart local v19    # "ids":Ljava/util/HashSet;
    .restart local v22    # "data":Ljava/util/HashMap;
    .restart local v24    # "newRules":I
    .restart local v25    # "arr":Lorg/json/JSONArray;
    :goto_25
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v43, v6

    move-object/from16 v0, v17

    move-object/from16 v2, v19

    move-object/from16 v3, v22

    move/from16 v6, v24

    move-object/from16 v5, v25

    move-object/from16 v15, v28

    move-object/from16 v14, v29

    goto/16 :goto_23

    .end local v17    # "txt":Ljava/lang/String;
    .end local v19    # "ids":Ljava/util/HashSet;
    .end local v22    # "data":Ljava/util/HashMap;
    .end local v24    # "newRules":I
    .end local v25    # "arr":Lorg/json/JSONArray;
    .restart local v0    # "txt":Ljava/lang/String;
    .restart local v2    # "ids":Ljava/util/HashSet;
    .restart local v3    # "data":Ljava/util/HashMap;
    .restart local v5    # "arr":Lorg/json/JSONArray;
    .restart local v6    # "newRules":I
    :cond_2b
    move-object/from16 v17, v0

    move-object/from16 v19, v2

    move-object/from16 v22, v3

    move-object/from16 v25, v5

    move/from16 v24, v6

    .line 257
    .end local v0    # "txt":Ljava/lang/String;
    .end local v2    # "ids":Ljava/util/HashSet;
    .end local v3    # "data":Ljava/util/HashMap;
    .end local v5    # "arr":Lorg/json/JSONArray;
    .end local v6    # "newRules":I
    .end local v7    # "i":I
    .restart local v17    # "txt":Ljava/lang/String;
    .restart local v19    # "ids":Ljava/util/HashSet;
    .restart local v22    # "data":Ljava/util/HashMap;
    .restart local v24    # "newRules":I
    .restart local v25    # "arr":Lorg/json/JSONArray;
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    invoke-virtual {v0, v1, v4}, Lcom/moran/reader/Store;->saveBookmarks(Landroid/content/Context;Ljava/util/List;)V

    .line 258
    nop

    .end local v4    # "list":Ljava/util/List;
    .end local v17    # "txt":Ljava/lang/String;
    .end local v19    # "ids":Ljava/util/HashSet;
    .end local v23    # "$i$a$-let-Backup$import$1$6":I
    .end local v25    # "arr":Lorg/json/JSONArray;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 236
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    goto :goto_26

    .end local v22    # "data":Ljava/util/HashMap;
    .end local v24    # "newRules":I
    .restart local v3    # "data":Ljava/util/HashMap;
    .restart local v6    # "newRules":I
    :cond_2c
    move-object/from16 v22, v3

    move/from16 v24, v6

    .end local v3    # "data":Ljava/util/HashMap;
    .end local v6    # "newRules":I
    .restart local v22    # "data":Ljava/util/HashMap;
    .restart local v24    # "newRules":I
    :goto_26
    move/from16 v10, v30

    .line 261
    .end local v30    # "newMarks":I
    .local v10, "newMarks":I
    const/4 v0, 0x0

    .line 262
    .local v0, "newPrefs":I
    if-eqz v32, :cond_2f

    move-object/from16 v2, v32

    .local v2, "txt":Ljava/lang/String;
    const/4 v3, 0x0

    .line 263
    .local v3, "$i$a$-let-Backup$import$1$7":I
    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 264
    .local v4, "o":Lorg/json/JSONObject;
    const-string v5, "reader"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 265
    .local v5, "sp":Landroid/content/SharedPreferences;
    invoke-interface {v5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    .line 266
    .local v6, "ed":Landroid/content/SharedPreferences$Editor;
    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v7

    .line 267
    .local v7, "keys":Ljava/util/Iterator;
    :cond_2d
    :goto_27
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_2e

    .line 268
    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 269
    .local v8, "k":Ljava/lang/String;
    invoke-interface {v5, v8}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_2d

    .line 270
    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v8, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 271
    add-int/lit8 v0, v0, 0x1

    .end local v8    # "k":Ljava/lang/String;
    goto :goto_27

    .line 274
    :cond_2e
    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 275
    nop

    .end local v2    # "txt":Ljava/lang/String;
    .end local v3    # "$i$a$-let-Backup$import$1$7":I
    .end local v4    # "o":Lorg/json/JSONObject;
    .end local v5    # "sp":Landroid/content/SharedPreferences;
    .end local v6    # "ed":Landroid/content/SharedPreferences$Editor;
    .end local v7    # "keys":Ljava/util/Iterator;
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 262
    sget-object v2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 277
    :cond_2f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object v3, v2

    .local v3, "$this$import_u24lambda_u2428_u24lambda_u2427":Ljava/lang/StringBuilder;
    const/4 v4, 0x0

    .line 278
    .local v4, "$i$a$-buildString-Backup$import$1$detail$1":I
    const-string v5, "\u5bfc\u5165\u5b8c\u6210\uff1a"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 279
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u65b0\u589e "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move/from16 v6, v44

    .end local v44    # "newBooks":I
    .local v6, "newBooks":I
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u672c\u4e66"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_11

    .line 280
    const-string v5, "\u3001"

    if-lez v33, :cond_30

    :try_start_1f
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v8, v33

    .end local v33    # "newFavorites":I
    .local v8, "newFavorites":I
    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " \u6761\u6536\u85cf"

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_28

    .end local v8    # "newFavorites":I
    .restart local v33    # "newFavorites":I
    :cond_30
    move/from16 v8, v33

    .line 281
    .end local v33    # "newFavorites":I
    .restart local v8    # "newFavorites":I
    :goto_28
    if-lez v24, :cond_31

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v9, v24

    .end local v24    # "newRules":I
    .local v9, "newRules":I
    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, " \u6761\u89c4\u5219"

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_29

    .end local v9    # "newRules":I
    .restart local v24    # "newRules":I
    :cond_31
    move/from16 v9, v24

    .line 282
    .end local v24    # "newRules":I
    .restart local v9    # "newRules":I
    :goto_29
    if-lez v47, :cond_32

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    move/from16 v11, v47

    .end local v47    # "newFolders":I
    .local v11, "newFolders":I
    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, " \u4e2a\u6587\u4ef6\u5939"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2a

    .end local v11    # "newFolders":I
    .restart local v47    # "newFolders":I
    :cond_32
    move/from16 v11, v47

    .line 283
    .end local v47    # "newFolders":I
    .restart local v11    # "newFolders":I
    :goto_2a
    if-lez v10, :cond_33

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v12, " \u4e2a\u4e66\u7b7e"

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 284
    :cond_33
    if-lez v0, :cond_34

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " \u4efd\u9605\u8bfb\u8bbe\u7f6e"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    :cond_34
    nop

    .line 277
    .end local v3    # "$this$import_u24lambda_u2428_u24lambda_u2427":Ljava/lang/StringBuilder;
    .end local v4    # "$i$a$-buildString-Backup$import$1$detail$1":I
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 286
    .local v2, "detail":Ljava/lang/String;
    new-instance v3, Lcom/moran/reader/Backup$Result;

    const/4 v4, 0x1

    invoke-direct {v3, v4, v2}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V

    .line 88
    .end local v0    # "newPrefs":I
    .end local v2    # "detail":Ljava/lang/String;
    .end local v6    # "newBooks":I
    .end local v8    # "newFavorites":I
    .end local v9    # "newRules":I
    .end local v10    # "newMarks":I
    .end local v11    # "newFolders":I
    .end local v20    # "$this$import_u24lambda_u2428":Lcom/moran/reader/Backup;
    .end local v21    # "$i$a$-runCatching-Backup$import$1":I
    .end local v22    # "data":Ljava/util/HashMap;
    .end local v31    # "booksDir":Ljava/io/File;
    .end local v32    # "prefsJson":Ljava/lang/Object;
    .end local v34    # "importedFiles":Ljava/util/HashMap;
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_11

    goto :goto_2c

    :catchall_11
    move-exception v0

    :goto_2b
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 287
    :goto_2c
    invoke-static {v0}, Lkotlin/Result;->exceptionOrNull-impl(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_35

    goto :goto_2d

    :cond_35
    move-object v0, v2

    .line 297
    .local v0, "it":Ljava/lang/Throwable;
    const/4 v2, 0x0

    .line 287
    .local v2, "$i$a$-getOrElse-Backup$import$2":I
    new-instance v3, Lcom/moran/reader/Backup$Result;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_36

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    :cond_36
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u5bfc\u5165\u5931\u8d25\uff1a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v5, v4}, Lcom/moran/reader/Backup$Result;-><init>(ZLjava/lang/String;)V

    move-object v0, v3

    .end local v0    # "it":Ljava/lang/Throwable;
    .end local v2    # "$i$a$-getOrElse-Backup$import$2":I
    :goto_2d
    check-cast v0, Lcom/moran/reader/Backup$Result;

    .line 88
    return-object v0
.end method
