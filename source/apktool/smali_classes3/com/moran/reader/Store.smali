.class public final Lcom/moran/reader/Store;
.super Ljava/lang/Object;
.source "Models.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nModels.kt\nKotlin\n*S Kotlin\n*F\n+ 1 Models.kt\ncom/moran/reader/Store\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,297:1\n1#2:298\n1855#3,2:299\n288#3,2:301\n1855#3,2:303\n1855#3,2:305\n1855#3,2:307\n1855#3,2:309\n*S KotlinDebug\n*F\n+ 1 Models.kt\ncom/moran/reader/Store\n*L\n121#1:299,2\n139#1:301,2\n169#1:303,2\n210#1:305,2\n245#1:307,2\n281#1:309,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000b\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0010!\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0010 \n\u0002\u0008\n\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001B\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u000e\u0010\u0003\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u0007\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u0010\u0010\u0008\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006H\u0002J\u000e\u0010\t\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\n\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u000e\u0010\u000b\u001a\u00020\u000c2\u0006\u0010\r\u001a\u00020\u000cJ\u0014\u0010\u000e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u000f2\u0006\u0010\u0005\u001a\u00020\u0006J\u0014\u0010\u0011\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u000f2\u0006\u0010\u0005\u001a\u00020\u0006J\u0014\u0010\u0013\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u000f2\u0006\u0010\u0005\u001a\u00020\u0006J\u0014\u0010\u0015\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u000f2\u0006\u0010\u0005\u001a\u00020\u0006J\u0014\u0010\u0017\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u000f2\u0006\u0010\u0005\u001a\u00020\u0006J\u0010\u0010\u0019\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u0004H\u0002J\u000e\u0010\u001c\u001a\u00020\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u001c\u0010\u001d\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00100\u001fJ\u001c\u0010 \u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010!\u001a\u0008\u0012\u0004\u0012\u00020\u00120\u001fJ\u001c\u0010\"\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010\u001e\u001a\u0008\u0012\u0004\u0012\u00020\u00140\u001fJ\u001c\u0010#\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010$\u001a\u0008\u0012\u0004\u0012\u00020\u00160\u001fJ\u001c\u0010%\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u00062\u000c\u0010&\u001a\u0008\u0012\u0004\u0012\u00020\u00180\u001fJ&\u0010\'\u001a\u00020\u001a2\u0006\u0010\u0005\u001a\u00020\u00062\u0006\u0010(\u001a\u00020\u000c2\u0006\u0010)\u001a\u00020*2\u0006\u0010+\u001a\u00020,J\u0018\u0010-\u001a\u00020\u001a2\u0006\u0010\u001b\u001a\u00020\u00042\u0006\u0010.\u001a\u00020\u000cH\u0002\u00a8\u0006/"
    }
    d2 = {
        "Lcom/moran/reader/Store;",
        "",
        "()V",
        "bookmarksFile",
        "Ljava/io/File;",
        "ctx",
        "Landroid/content/Context;",
        "booksFile",
        "dataDir",
        "favoritesFile",
        "foldersFile",
        "hashPass",
        "",
        "s",
        "loadBookmarks",
        "",
        "Lcom/moran/reader/Bookmark;",
        "loadBooks",
        "Lcom/moran/reader/Book;",
        "loadFavorites",
        "Lcom/moran/reader/Favorite;",
        "loadFolders",
        "Lcom/moran/reader/Folder;",
        "loadRules",
        "Lcom/moran/reader/Rule;",
        "recover",
        "",
        "target",
        "rulesFile",
        "saveBookmarks",
        "list",
        "",
        "saveBooks",
        "books",
        "saveFavorites",
        "saveFolders",
        "folders",
        "saveRules",
        "rules",
        "updateBook",
        "id",
        "chapter",
        "",
        "progress",
        "",
        "writeAtomic",
        "text",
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
.field public static final INSTANCE:Lcom/moran/reader/Store;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moran/reader/Store;

    invoke-direct {v0}, Lcom/moran/reader/Store;-><init>()V

    sput-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final dataDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    .line 58
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "data"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v1, v0

    .line 298
    .local v1, "it":Ljava/io/File;
    const/4 v2, 0x0

    .line 58
    .local v2, "$i$a$-also-Store$dataDir$1":I
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .end local v1    # "it":Ljava/io/File;
    .end local v2    # "$i$a$-also-Store$dataDir$1":I
    return-object v0
.end method

.method private final recover(Ljava/io/File;)V
    .locals 5
    .param p1, "target"    # Ljava/io/File;

    .line 89
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 90
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 91
    .local v0, "tmp":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    .line 92
    :cond_1
    return-void
.end method

.method private final writeAtomic(Ljava/io/File;Ljava/lang/String;)V
    .locals 8
    .param p1, "target"    # Ljava/io/File;
    .param p2, "text"    # Ljava/lang/String;

    .line 70
    const-string v0, "getBytes(...)"

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    return-void

    .line 71
    .local v1, "dir":Ljava/io/File;
    :cond_0
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 72
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 73
    .local v2, "tmp":Ljava/io/File;
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;

    :try_start_0
    move-object v4, v3

    check-cast v4, Ljava/io/FileOutputStream;

    .local v4, "out":Ljava/io/FileOutputStream;
    const/4 v5, 0x0

    .line 74
    .local v5, "$i$a$-use-Store$writeAtomic$1":I
    sget-object v6, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v6}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v6}, Ljava/io/FileOutputStream;->write([B)V

    .line 75
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->flush()V

    .line 76
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/FileDescriptor;->sync()V

    .line 77
    nop

    .end local v4    # "out":Ljava/io/FileOutputStream;
    .end local v5    # "$i$a$-use-Store$writeAtomic$1":I
    sget-object v4, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 73
    const/4 v4, 0x0

    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 78
    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 79
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    check-cast v3, Ljava/io/Closeable;

    :try_start_1
    move-object v5, v3

    check-cast v5, Ljava/io/FileOutputStream;

    .local v5, "out":Ljava/io/FileOutputStream;
    const/4 v6, 0x0

    .line 80
    .local v6, "$i$a$-use-Store$writeAtomic$2":I
    sget-object v7, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v7

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/io/FileOutputStream;->write([B)V

    .line 81
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->flush()V

    .line 82
    invoke-virtual {v5}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    .line 83
    nop

    .end local v5    # "out":Ljava/io/FileOutputStream;
    .end local v6    # "$i$a$-use-Store$writeAtomic$2":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    invoke-static {v3, v4}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    .line 84
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 79
    :catchall_0
    move-exception v0

    .end local v1    # "dir":Ljava/io/File;
    .end local v2    # "tmp":Ljava/io/File;
    .end local p1    # "target":Ljava/io/File;
    .end local p2    # "text":Ljava/lang/String;
    :try_start_2
    throw v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .restart local v1    # "dir":Ljava/io/File;
    .restart local v2    # "tmp":Ljava/io/File;
    .restart local p1    # "target":Ljava/io/File;
    .restart local p2    # "text":Ljava/lang/String;
    :catchall_1
    move-exception v4

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4

    .line 86
    :cond_1
    :goto_0
    return-void

    .line 73
    :catchall_2
    move-exception v0

    .end local v1    # "dir":Ljava/io/File;
    .end local v2    # "tmp":Ljava/io/File;
    .end local p1    # "target":Ljava/io/File;
    .end local p2    # "text":Ljava/lang/String;
    :try_start_3
    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .restart local v1    # "dir":Ljava/io/File;
    .restart local v2    # "tmp":Ljava/io/File;
    .restart local p1    # "target":Ljava/io/File;
    .restart local p2    # "text":Ljava/lang/String;
    :catchall_3
    move-exception v4

    invoke-static {v3, v0}, Lkotlin/io/CloseableKt;->closeFinally(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v4
.end method


# virtual methods
.method public final bookmarksFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 182
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/moran/reader/Store;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "bookmarks.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final booksFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 59
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/moran/reader/Store;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "books.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final favoritesFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 183
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/moran/reader/Store;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "favorites.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final foldersFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/moran/reader/Store;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "folders.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final hashPass(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "s"    # Ljava/lang/String;

    const-string v0, "s"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 64
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    .line 65
    .local v0, "md":Ljava/security/MessageDigest;
    sget-object v1, Lkotlin/text/Charsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    const-string v2, "getBytes(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object v3

    const-string v1, "digest(...)"

    invoke-static {v3, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, ""

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    sget-object v1, Lcom/moran/reader/Store$hashPass$1;->INSTANCE:Lcom/moran/reader/Store$hashPass$1;

    move-object v9, v1

    check-cast v9, Lkotlin/jvm/functions/Function1;

    const/16 v10, 0x1e

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v3 .. v11}, Lkotlin/collections/ArraysKt;->joinToString$default([BLjava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public final loadBookmarks(Landroid/content/Context;)Ljava/util/List;
    .locals 26
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/moran/reader/Bookmark;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, ""

    const-string v2, "optString(...)"

    const-string v3, "ctx"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 186
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 187
    .local v3, "out":Ljava/util/List;
    invoke-virtual/range {p0 .. p1}, Lcom/moran/reader/Store;->bookmarksFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    .line 188
    .local v5, "f":Ljava/io/File;
    invoke-direct {v1, v5}, Lcom/moran/reader/Store;->recover(Ljava/io/File;)V

    .line 189
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_0

    move-object/from16 v23, v5

    goto/16 :goto_3

    .line 190
    :cond_0
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, v1

    check-cast v6, Lcom/moran/reader/Store;

    .local v6, "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    const/4 v7, 0x0

    .line 191
    .local v7, "$i$a$-runCatching-Store$loadBookmarks$1":I
    new-instance v10, Lorg/json/JSONArray;

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-static {v5, v12, v11, v12}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 192
    .local v10, "arr":Lorg/json/JSONArray;
    const/4 v11, 0x0

    .local v11, "i":I
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    :goto_0
    if-ge v11, v12, :cond_1

    .line 193
    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 194
    .local v13, "o":Lorg/json/JSONObject;
    new-instance v15, Lcom/moran/reader/Bookmark;

    .line 195
    const-string v14, "id"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v14, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 196
    const-string v9, "bookId"

    invoke-virtual {v13, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 197
    const-string v14, "chapter"

    const/4 v1, 0x0

    invoke-virtual {v13, v14, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v17

    .line 198
    const-string v1, "frac"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v23, v5

    .end local v5    # "f":Ljava/io/File;
    .local v23, "f":Ljava/io/File;
    const-wide/16 v4, 0x0

    :try_start_1
    invoke-virtual {v13, v1, v4, v5}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v4

    double-to-float v1, v4

    .line 199
    const-string v4, "text"

    invoke-virtual {v13, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    const-string v5, "chapterTitle"

    invoke-virtual {v13, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 201
    const-string v14, "created"

    move-object/from16 v24, v6

    move/from16 v25, v7

    const-wide/16 v6, 0x0

    .end local v6    # "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .end local v7    # "$i$a$-runCatching-Store$loadBookmarks$1":I
    .local v24, "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .local v25, "$i$a$-runCatching-Store$loadBookmarks$1":I
    invoke-virtual {v13, v14, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v21

    .line 194
    move-object v14, v15

    move-object v6, v15

    move-object v15, v8

    move-object/from16 v16, v9

    move/from16 v18, v1

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    invoke-direct/range {v14 .. v22}, Lcom/moran/reader/Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;Ljava/lang/String;J)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 192
    nop

    .end local v13    # "o":Lorg/json/JSONObject;
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move-object/from16 v5, v23

    move-object/from16 v6, v24

    move/from16 v7, v25

    const-wide/16 v8, 0x0

    goto :goto_0

    .end local v23    # "f":Ljava/io/File;
    .end local v24    # "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .end local v25    # "$i$a$-runCatching-Store$loadBookmarks$1":I
    .restart local v5    # "f":Ljava/io/File;
    .restart local v6    # "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .restart local v7    # "$i$a$-runCatching-Store$loadBookmarks$1":I
    :cond_1
    move-object/from16 v23, v5

    move-object/from16 v24, v6

    move/from16 v25, v7

    .line 204
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .end local v7    # "$i$a$-runCatching-Store$loadBookmarks$1":I
    .end local v11    # "i":I
    .restart local v23    # "f":Ljava/io/File;
    .restart local v24    # "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .restart local v25    # "$i$a$-runCatching-Store$loadBookmarks$1":I
    nop

    .end local v10    # "arr":Lorg/json/JSONArray;
    .end local v24    # "$this$loadBookmarks_u24lambda_u2410":Lcom/moran/reader/Store;
    .end local v25    # "$i$a$-runCatching-Store$loadBookmarks$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 190
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    .end local v23    # "f":Ljava/io/File;
    .restart local v5    # "f":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object/from16 v23, v5

    .end local v5    # "f":Ljava/io/File;
    .restart local v23    # "f":Ljava/io/File;
    :goto_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 205
    :goto_2
    return-object v3

    .line 189
    .end local v23    # "f":Ljava/io/File;
    .restart local v5    # "f":Ljava/io/File;
    :cond_2
    move-object/from16 v23, v5

    .end local v5    # "f":Ljava/io/File;
    .restart local v23    # "f":Ljava/io/File;
    :goto_3
    return-object v3
.end method

.method public final loadBooks(Landroid/content/Context;)Ljava/util/List;
    .locals 25
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/moran/reader/Book;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "folder"

    const-string v2, "optString(...)"

    const-string v3, "getString(...)"

    const-string v4, "ctx"

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 95
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 96
    .local v4, "out":Ljava/util/List;
    invoke-virtual/range {p0 .. p1}, Lcom/moran/reader/Store;->booksFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    .line 97
    .local v6, "f":Ljava/io/File;
    invoke-direct {v1, v6}, Lcom/moran/reader/Store;->recover(Ljava/io/File;)V

    .line 98
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_0

    move-object/from16 v24, v6

    goto/16 :goto_4

    .line 99
    :cond_0
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, v1

    check-cast v7, Lcom/moran/reader/Store;

    .local v7, "$this$loadBooks_u24lambda_u243":Lcom/moran/reader/Store;
    const/4 v8, 0x0

    .line 100
    .local v8, "$i$a$-runCatching-Store$loadBooks$1":I
    new-instance v9, Lorg/json/JSONArray;

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-static {v6, v11, v10, v11}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v10}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 101
    .local v9, "arr":Lorg/json/JSONArray;
    const/4 v10, 0x0

    .local v10, "i":I
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v12

    :goto_0
    if-ge v10, v12, :cond_2

    .line 102
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 103
    .local v13, "o":Lorg/json/JSONObject;
    nop

    .line 104
    new-instance v15, Lcom/moran/reader/Book;

    .line 105
    const-string v14, "id"

    invoke-virtual {v13, v14}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    const-string v11, "title"

    const-string v1, "\u672a\u547d\u540d"

    invoke-virtual {v13, v11, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 107
    const-string v11, "file"

    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 108
    move-object/from16 v22, v3

    const-string v3, "type"

    const-string v5, "txt"

    invoke-virtual {v13, v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 109
    const-string v5, "chapter"

    move-object/from16 v23, v2

    const/4 v2, 0x0

    invoke-virtual {v13, v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v19

    .line 110
    const-string v2, "progress"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object/from16 v24, v6

    .end local v6    # "f":Ljava/io/File;
    .local v24, "f":Ljava/io/File;
    const-wide/16 v5, 0x0

    :try_start_1
    invoke-virtual {v13, v2, v5, v6}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v5

    double-to-float v2, v5

    .line 111
    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    const/16 v21, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v13, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v21, v5

    .line 104
    :goto_1
    move-object v5, v14

    move-object v14, v15

    move-object v6, v15

    move-object v15, v5

    move-object/from16 v16, v1

    move-object/from16 v17, v11

    move-object/from16 v18, v3

    move/from16 v20, v2

    invoke-direct/range {v14 .. v21}, Lcom/moran/reader/Book;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;)V

    .line 103
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 101
    nop

    .end local v13    # "o":Lorg/json/JSONObject;
    add-int/lit8 v10, v10, 0x1

    move-object/from16 v1, p0

    move-object/from16 v5, p1

    move-object/from16 v3, v22

    move-object/from16 v2, v23

    move-object/from16 v6, v24

    const/4 v11, 0x0

    goto :goto_0

    .end local v24    # "f":Ljava/io/File;
    .restart local v6    # "f":Ljava/io/File;
    :cond_2
    move-object/from16 v24, v6

    .line 115
    .end local v6    # "f":Ljava/io/File;
    .end local v10    # "i":I
    .restart local v24    # "f":Ljava/io/File;
    nop

    .end local v7    # "$this$loadBooks_u24lambda_u243":Lcom/moran/reader/Store;
    .end local v8    # "$i$a$-runCatching-Store$loadBooks$1":I
    .end local v9    # "arr":Lorg/json/JSONArray;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 99
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    goto :goto_2

    .end local v24    # "f":Ljava/io/File;
    .restart local v6    # "f":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object/from16 v24, v6

    .end local v6    # "f":Ljava/io/File;
    .restart local v24    # "f":Ljava/io/File;
    :goto_2
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 116
    :goto_3
    return-object v4

    .line 98
    .end local v24    # "f":Ljava/io/File;
    .restart local v6    # "f":Ljava/io/File;
    :cond_3
    move-object/from16 v24, v6

    .end local v6    # "f":Ljava/io/File;
    .restart local v24    # "f":Ljava/io/File;
    :goto_4
    return-object v4
.end method

.method public final loadFavorites(Landroid/content/Context;)Ljava/util/List;
    .locals 27
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/moran/reader/Favorite;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, ""

    const-string v2, "optString(...)"

    const-string v3, "ctx"

    move-object/from16 v4, p1

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 221
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/List;

    .line 222
    .local v3, "out":Ljava/util/List;
    invoke-virtual/range {p0 .. p1}, Lcom/moran/reader/Store;->favoritesFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    .line 223
    .local v5, "f":Ljava/io/File;
    invoke-direct {v1, v5}, Lcom/moran/reader/Store;->recover(Ljava/io/File;)V

    .line 224
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-nez v6, :cond_0

    move-object/from16 v23, v5

    goto/16 :goto_3

    .line 225
    :cond_0
    :try_start_0
    sget-object v6, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v6, v1

    check-cast v6, Lcom/moran/reader/Store;

    .local v6, "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    const/4 v7, 0x0

    .line 226
    .local v7, "$i$a$-runCatching-Store$loadFavorites$1":I
    new-instance v10, Lorg/json/JSONArray;

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-static {v5, v12, v11, v12}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v10, v11}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 227
    .local v10, "arr":Lorg/json/JSONArray;
    const/4 v11, 0x0

    .local v11, "i":I
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v12

    :goto_0
    if-ge v11, v12, :cond_1

    .line 228
    invoke-virtual {v10, v11}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    .line 229
    .local v13, "o":Lorg/json/JSONObject;
    new-instance v15, Lcom/moran/reader/Favorite;

    .line 230
    const-string v14, "id"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v13, v14, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 231
    const-string v9, "bookId"

    invoke-virtual {v13, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 232
    const-string v14, "bookTitle"

    invoke-virtual {v13, v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 233
    const-string v1, "chapterTitle"

    invoke-virtual {v13, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 234
    const-string v4, "text"

    invoke-virtual {v13, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 235
    move-object/from16 v23, v5

    .end local v5    # "f":Ljava/io/File;
    .local v23, "f":Ljava/io/File;
    :try_start_1
    const-string v5, "note"

    invoke-virtual {v13, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    move-object/from16 v24, v0

    const-string v0, "created"

    move-object/from16 v25, v6

    move/from16 v26, v7

    const-wide/16 v6, 0x0

    .end local v6    # "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .end local v7    # "$i$a$-runCatching-Store$loadFavorites$1":I
    .local v25, "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .local v26, "$i$a$-runCatching-Store$loadFavorites$1":I
    invoke-virtual {v13, v0, v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v21

    .line 229
    move-object v0, v14

    move-object v14, v15

    move-object v6, v15

    move-object v15, v8

    move-object/from16 v16, v9

    move-object/from16 v17, v0

    move-object/from16 v18, v1

    move-object/from16 v19, v4

    move-object/from16 v20, v5

    invoke-direct/range {v14 .. v22}, Lcom/moran/reader/Favorite;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;J)V

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 227
    nop

    .end local v13    # "o":Lorg/json/JSONObject;
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v1, p0

    move-object/from16 v4, p1

    move-object/from16 v5, v23

    move-object/from16 v0, v24

    move-object/from16 v6, v25

    move/from16 v7, v26

    const-wide/16 v8, 0x0

    goto :goto_0

    .end local v23    # "f":Ljava/io/File;
    .end local v25    # "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .end local v26    # "$i$a$-runCatching-Store$loadFavorites$1":I
    .restart local v5    # "f":Ljava/io/File;
    .restart local v6    # "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .restart local v7    # "$i$a$-runCatching-Store$loadFavorites$1":I
    :cond_1
    move-object/from16 v23, v5

    move-object/from16 v25, v6

    move/from16 v26, v7

    .line 239
    .end local v5    # "f":Ljava/io/File;
    .end local v6    # "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .end local v7    # "$i$a$-runCatching-Store$loadFavorites$1":I
    .end local v11    # "i":I
    .restart local v23    # "f":Ljava/io/File;
    .restart local v25    # "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .restart local v26    # "$i$a$-runCatching-Store$loadFavorites$1":I
    nop

    .end local v10    # "arr":Lorg/json/JSONArray;
    .end local v25    # "$this$loadFavorites_u24lambda_u2413":Lcom/moran/reader/Store;
    .end local v26    # "$i$a$-runCatching-Store$loadFavorites$1":I
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 225
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    .end local v23    # "f":Ljava/io/File;
    .restart local v5    # "f":Ljava/io/File;
    :catchall_1
    move-exception v0

    move-object/from16 v23, v5

    .end local v5    # "f":Ljava/io/File;
    .restart local v23    # "f":Ljava/io/File;
    :goto_1
    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    :goto_2
    return-object v3

    .line 224
    .end local v23    # "f":Ljava/io/File;
    .restart local v5    # "f":Ljava/io/File;
    :cond_2
    move-object/from16 v23, v5

    .end local v5    # "f":Ljava/io/File;
    .restart local v23    # "f":Ljava/io/File;
    :goto_3
    return-object v3
.end method

.method public final loadFolders(Landroid/content/Context;)Ljava/util/List;
    .locals 16
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/moran/reader/Folder;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "optString(...)"

    const-string v2, "ctx"

    move-object/from16 v3, p1

    invoke-static {v3, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/List;

    .line 147
    .local v2, "out":Ljava/util/List;
    invoke-virtual/range {p0 .. p1}, Lcom/moran/reader/Store;->foldersFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4

    .line 148
    .local v4, "f":Ljava/io/File;
    invoke-direct {v1, v4}, Lcom/moran/reader/Store;->recover(Ljava/io/File;)V

    .line 149
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_0

    goto :goto_2

    .line 150
    :cond_0
    :try_start_0
    sget-object v5, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v5, v1

    check-cast v5, Lcom/moran/reader/Store;

    .local v5, "$this$loadFolders_u24lambda_u247":Lcom/moran/reader/Store;
    const/4 v6, 0x0

    .line 151
    .local v6, "$i$a$-runCatching-Store$loadFolders$1":I
    new-instance v7, Lorg/json/JSONArray;

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-static {v4, v9, v8, v9}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 152
    .local v7, "arr":Lorg/json/JSONArray;
    const/4 v8, 0x0

    .local v8, "i":I
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v9

    :goto_0
    if-ge v8, v9, :cond_1

    .line 153
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 154
    .local v10, "o":Lorg/json/JSONObject;
    nop

    .line 155
    new-instance v11, Lcom/moran/reader/Folder;

    .line 156
    const-string v12, "id"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v13

    invoke-virtual {v13}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 157
    const-string v13, "name"

    const-string v14, "\u6587\u4ef6\u5939"

    invoke-virtual {v10, v13, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 158
    const-string v14, "private"

    const/4 v15, 0x0

    invoke-virtual {v10, v14, v15}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v14

    .line 159
    const-string v15, "pass"

    const-string v1, ""

    invoke-virtual {v10, v15, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 155
    invoke-direct {v11, v12, v13, v14, v1}, Lcom/moran/reader/Folder;-><init>(Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;)V

    .line 154
    invoke-interface {v2, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 152
    nop

    .end local v10    # "o":Lorg/json/JSONObject;
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p0

    goto :goto_0

    .line 163
    .end local v8    # "i":I
    :cond_1
    nop

    .end local v5    # "$this$loadFolders_u24lambda_u247":Lcom/moran/reader/Store;
    .end local v6    # "$i$a$-runCatching-Store$loadFolders$1":I
    .end local v7    # "arr":Lorg/json/JSONArray;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 150
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 164
    :goto_1
    return-object v2

    .line 149
    :cond_2
    :goto_2
    return-object v2
.end method

.method public final loadRules(Landroid/content/Context;)Ljava/util/List;
    .locals 25
    .param p1, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/moran/reader/Rule;",
            ">;"
        }
    .end annotation

    move-object/from16 v1, p0

    const-string v0, "bookId"

    const-string v2, ""

    const-string v3, "optString(...)"

    const-string v4, "ctx"

    move-object/from16 v5, p1

    invoke-static {v5, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 255
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/List;

    .line 256
    .local v4, "out":Ljava/util/List;
    invoke-virtual/range {p0 .. p1}, Lcom/moran/reader/Store;->rulesFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    .line 257
    .local v6, "f":Ljava/io/File;
    invoke-direct {v1, v6}, Lcom/moran/reader/Store;->recover(Ljava/io/File;)V

    .line 258
    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v7, v7, v9

    if-nez v7, :cond_0

    goto/16 :goto_3

    .line 259
    :cond_0
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, v1

    check-cast v7, Lcom/moran/reader/Store;

    .local v7, "$this$loadRules_u24lambda_u2416":Lcom/moran/reader/Store;
    const/4 v8, 0x0

    .line 260
    .local v8, "$i$a$-runCatching-Store$loadRules$1":I
    new-instance v9, Lorg/json/JSONArray;

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-static {v6, v11, v10, v11}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v9, v12}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 261
    .local v9, "arr":Lorg/json/JSONArray;
    const/4 v12, 0x0

    .local v12, "i":I
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v13

    :goto_0
    if-ge v12, v13, :cond_2

    .line 262
    invoke-virtual {v9, v12}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    .line 263
    .local v14, "o":Lorg/json/JSONObject;
    nop

    .line 264
    new-instance v15, Lcom/moran/reader/Rule;

    .line 265
    const-string v11, "id"

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v11, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    const-string v11, "pattern"

    invoke-virtual {v14, v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 267
    const-string v1, "color"

    const-string v5, "#D32F2F"

    invoke-virtual {v14, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 268
    const-string v5, "background"

    invoke-virtual {v14, v5, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 269
    move-object/from16 v23, v2

    const-string v2, "bold"

    move-object/from16 v24, v3

    const/4 v3, 0x0

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v20

    .line 270
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v21, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v14, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object/from16 v21, v2

    .line 271
    :goto_1
    const-string v2, "enabled"

    const/4 v3, 0x1

    invoke-virtual {v14, v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v22

    .line 264
    move-object v2, v15

    move-object/from16 v16, v10

    move-object/from16 v17, v11

    move-object/from16 v18, v1

    move-object/from16 v19, v5

    invoke-direct/range {v15 .. v22}, Lcom/moran/reader/Rule;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Z)V

    .line 263
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 261
    nop

    .end local v14    # "o":Lorg/json/JSONObject;
    add-int/lit8 v12, v12, 0x1

    move-object/from16 v1, p0

    move-object/from16 v5, p1

    move v10, v3

    move-object/from16 v2, v23

    move-object/from16 v3, v24

    const/4 v11, 0x0

    goto :goto_0

    .line 275
    .end local v12    # "i":I
    :cond_2
    nop

    .end local v7    # "$this$loadRules_u24lambda_u2416":Lcom/moran/reader/Store;
    .end local v8    # "$i$a$-runCatching-Store$loadRules$1":I
    .end local v9    # "arr":Lorg/json/JSONArray;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 259
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 276
    :goto_2
    return-object v4

    .line 258
    :cond_3
    :goto_3
    return-object v4
.end method

.method public final rulesFile(Landroid/content/Context;)Ljava/io/File;
    .locals 3
    .param p1, "ctx"    # Landroid/content/Context;

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    new-instance v0, Ljava/io/File;

    invoke-direct {p0, p1}, Lcom/moran/reader/Store;->dataDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const-string v2, "rules.json"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public final saveBookmarks(Landroid/content/Context;Ljava/util/List;)V
    .locals 13
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "list"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moran/reader/Bookmark;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "list"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 209
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 210
    .local v0, "arr":Lorg/json/JSONArray;
    move-object v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 305
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/moran/reader/Bookmark;

    .local v5, "b":Lcom/moran/reader/Bookmark;
    const/4 v6, 0x0

    .line 211
    .local v6, "$i$a$-forEach-Store$saveBookmarks$1":I
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object v8, v7

    .local v8, "$this$saveBookmarks_u24lambda_u2412_u24lambda_u2411":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 212
    .local v9, "$i$a$-apply-Store$saveBookmarks$1$1":I
    const-string v10, "id"

    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "bookId"

    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getBookId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "chapter"

    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getChapter()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 213
    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getFrac()F

    move-result v10

    float-to-double v10, v10

    const-string v12, "frac"

    invoke-virtual {v8, v12, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    const-string v10, "text"

    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 214
    const-string v10, "chapterTitle"

    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getChapterTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "created"

    invoke-virtual {v5}, Lcom/moran/reader/Bookmark;->getCreated()J

    move-result-wide v11

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 215
    nop

    .line 211
    .end local v8    # "$this$saveBookmarks_u24lambda_u2412_u24lambda_u2411":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-apply-Store$saveBookmarks$1$1":I
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 216
    nop

    .line 305
    .end local v5    # "b":Lcom/moran/reader/Bookmark;
    .end local v6    # "$i$a$-forEach-Store$saveBookmarks$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 306
    :cond_0
    nop

    .line 217
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    invoke-virtual {p0, p1}, Lcom/moran/reader/Store;->bookmarksFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Lcom/moran/reader/Store;->writeAtomic(Ljava/io/File;Ljava/lang/String;)V

    .line 218
    return-void
.end method

.method public final saveBooks(Landroid/content/Context;Ljava/util/List;)V
    .locals 13
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "books"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moran/reader/Book;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "books"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 121
    .local v0, "arr":Lorg/json/JSONArray;
    move-object v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 299
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/moran/reader/Book;

    .local v5, "b":Lcom/moran/reader/Book;
    const/4 v6, 0x0

    .line 122
    .local v6, "$i$a$-forEach-Store$saveBooks$1":I
    nop

    .line 123
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object v8, v7

    .local v8, "$this$saveBooks_u24lambda_u245_u24lambda_u244":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 124
    .local v9, "$i$a$-apply-Store$saveBooks$1$1":I
    const-string v10, "id"

    invoke-virtual {v5}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 125
    const-string v10, "title"

    invoke-virtual {v5}, Lcom/moran/reader/Book;->getTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 126
    const-string v10, "file"

    invoke-virtual {v5}, Lcom/moran/reader/Book;->getFile()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 127
    const-string v10, "type"

    invoke-virtual {v5}, Lcom/moran/reader/Book;->getType()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 128
    const-string v10, "chapter"

    invoke-virtual {v5}, Lcom/moran/reader/Book;->getChapter()I

    move-result v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 129
    invoke-virtual {v5}, Lcom/moran/reader/Book;->getProgress()F

    move-result v10

    float-to-double v10, v10

    const-string v12, "progress"

    invoke-virtual {v8, v12, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 130
    invoke-virtual {v5}, Lcom/moran/reader/Book;->getFolderId()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_0

    sget-object v10, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_0
    const-string v11, "folder"

    invoke-virtual {v8, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 131
    nop

    .line 123
    .end local v8    # "$this$saveBooks_u24lambda_u245_u24lambda_u244":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-apply-Store$saveBooks$1$1":I
    nop

    .line 122
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 133
    nop

    .line 299
    .end local v5    # "b":Lcom/moran/reader/Book;
    .end local v6    # "$i$a$-forEach-Store$saveBooks$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 300
    :cond_1
    nop

    .line 134
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    invoke-virtual {p0, p1}, Lcom/moran/reader/Store;->booksFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Lcom/moran/reader/Store;->writeAtomic(Ljava/io/File;Ljava/lang/String;)V

    .line 135
    return-void
.end method

.method public final saveFavorites(Landroid/content/Context;Ljava/util/List;)V
    .locals 13
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "list"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moran/reader/Favorite;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "list"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 244
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 245
    .local v0, "arr":Lorg/json/JSONArray;
    move-object v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 307
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/moran/reader/Favorite;

    .local v5, "b":Lcom/moran/reader/Favorite;
    const/4 v6, 0x0

    .line 246
    .local v6, "$i$a$-forEach-Store$saveFavorites$1":I
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object v8, v7

    .local v8, "$this$saveFavorites_u24lambda_u2415_u24lambda_u2414":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 247
    .local v9, "$i$a$-apply-Store$saveFavorites$1$1":I
    const-string v10, "id"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "bookId"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getBookId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "bookTitle"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getBookTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 248
    const-string v10, "chapterTitle"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getChapterTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "text"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getText()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 249
    const-string v10, "note"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getNote()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v10, "created"

    invoke-virtual {v5}, Lcom/moran/reader/Favorite;->getCreated()J

    move-result-wide v11

    invoke-virtual {v8, v10, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 250
    nop

    .line 246
    .end local v8    # "$this$saveFavorites_u24lambda_u2415_u24lambda_u2414":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-apply-Store$saveFavorites$1$1":I
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 251
    nop

    .line 307
    .end local v5    # "b":Lcom/moran/reader/Favorite;
    .end local v6    # "$i$a$-forEach-Store$saveFavorites$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 308
    :cond_0
    nop

    .line 252
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    invoke-virtual {p0, p1}, Lcom/moran/reader/Store;->favoritesFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Lcom/moran/reader/Store;->writeAtomic(Ljava/io/File;Ljava/lang/String;)V

    .line 253
    return-void
.end method

.method public final saveFolders(Landroid/content/Context;Ljava/util/List;)V
    .locals 12
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "folders"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moran/reader/Folder;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folders"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 168
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 169
    .local v0, "arr":Lorg/json/JSONArray;
    move-object v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 303
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/moran/reader/Folder;

    .local v5, "f":Lcom/moran/reader/Folder;
    const/4 v6, 0x0

    .line 170
    .local v6, "$i$a$-forEach-Store$saveFolders$1":I
    nop

    .line 171
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object v8, v7

    .local v8, "$this$saveFolders_u24lambda_u249_u24lambda_u248":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 172
    .local v9, "$i$a$-apply-Store$saveFolders$1$1":I
    const-string v10, "id"

    invoke-virtual {v5}, Lcom/moran/reader/Folder;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 173
    const-string v10, "name"

    invoke-virtual {v5}, Lcom/moran/reader/Folder;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 174
    const-string v10, "private"

    invoke-virtual {v5}, Lcom/moran/reader/Folder;->getPrivate()Z

    move-result v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 175
    const-string v10, "pass"

    invoke-virtual {v5}, Lcom/moran/reader/Folder;->getPassHash()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 176
    nop

    .line 171
    .end local v8    # "$this$saveFolders_u24lambda_u249_u24lambda_u248":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-apply-Store$saveFolders$1$1":I
    nop

    .line 170
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 178
    nop

    .line 303
    .end local v5    # "f":Lcom/moran/reader/Folder;
    .end local v6    # "$i$a$-forEach-Store$saveFolders$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 304
    :cond_0
    nop

    .line 179
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    invoke-virtual {p0, p1}, Lcom/moran/reader/Store;->foldersFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Lcom/moran/reader/Store;->writeAtomic(Ljava/io/File;Ljava/lang/String;)V

    .line 180
    return-void
.end method

.method public final saveRules(Landroid/content/Context;Ljava/util/List;)V
    .locals 12
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "rules"    # Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/moran/reader/Rule;",
            ">;)V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "rules"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 280
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 281
    .local v0, "arr":Lorg/json/JSONArray;
    move-object v1, p2

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 309
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/moran/reader/Rule;

    .local v5, "r":Lcom/moran/reader/Rule;
    const/4 v6, 0x0

    .line 282
    .local v6, "$i$a$-forEach-Store$saveRules$1":I
    nop

    .line 283
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    move-object v8, v7

    .local v8, "$this$saveRules_u24lambda_u2418_u24lambda_u2417":Lorg/json/JSONObject;
    const/4 v9, 0x0

    .line 284
    .local v9, "$i$a$-apply-Store$saveRules$1$1":I
    const-string v10, "id"

    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 285
    const-string v10, "pattern"

    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getPattern()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 286
    const-string v10, "color"

    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getColor()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 287
    const-string v10, "background"

    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getBackground()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 288
    const-string v10, "bold"

    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getBold()Z

    move-result v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 289
    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getBookId()Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_0

    sget-object v10, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_0
    const-string v11, "bookId"

    invoke-virtual {v8, v11, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 290
    const-string v10, "enabled"

    invoke-virtual {v5}, Lcom/moran/reader/Rule;->getEnabled()Z

    move-result v11

    invoke-virtual {v8, v10, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 291
    nop

    .line 283
    .end local v8    # "$this$saveRules_u24lambda_u2418_u24lambda_u2417":Lorg/json/JSONObject;
    .end local v9    # "$i$a$-apply-Store$saveRules$1$1":I
    nop

    .line 282
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 293
    nop

    .line 309
    .end local v5    # "r":Lcom/moran/reader/Rule;
    .end local v6    # "$i$a$-forEach-Store$saveRules$1":I
    nop

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 310
    :cond_1
    nop

    .line 294
    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$forEach":I
    invoke-virtual {p0, p1}, Lcom/moran/reader/Store;->rulesFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "toString(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v1, v2}, Lcom/moran/reader/Store;->writeAtomic(Ljava/io/File;Ljava/lang/String;)V

    .line 295
    return-void
.end method

.method public final updateBook(Landroid/content/Context;Ljava/lang/String;IF)V
    .locals 8
    .param p1, "ctx"    # Landroid/content/Context;
    .param p2, "id"    # Ljava/lang/String;
    .param p3, "chapter"    # I
    .param p4, "progress"    # F

    const-string v0, "ctx"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "id"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 138
    invoke-virtual {p0, p1}, Lcom/moran/reader/Store;->loadBooks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    .line 139
    .local v0, "books":Ljava/util/List;
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 301
    .local v2, "$i$f$firstOrNull":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Lcom/moran/reader/Book;

    .local v5, "it":Lcom/moran/reader/Book;
    const/4 v6, 0x0

    .line 139
    .local v6, "$i$a$-firstOrNull-Store$updateBook$b$1":I
    invoke-virtual {v5}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7, p2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    .line 301
    .end local v5    # "it":Lcom/moran/reader/Book;
    .end local v6    # "$i$a$-firstOrNull-Store$updateBook$b$1":I
    if-eqz v5, :cond_0

    goto :goto_0

    .line 302
    .end local v4    # "element$iv":Ljava/lang/Object;
    :cond_1
    const/4 v4, 0x0

    .line 139
    .end local v1    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$firstOrNull":I
    :goto_0
    check-cast v4, Lcom/moran/reader/Book;

    if-nez v4, :cond_2

    return-void

    :cond_2
    move-object v1, v4

    .line 140
    .local v1, "b":Lcom/moran/reader/Book;
    invoke-virtual {v1, p3}, Lcom/moran/reader/Book;->setChapter(I)V

    .line 141
    invoke-virtual {v1, p4}, Lcom/moran/reader/Book;->setProgress(F)V

    .line 142
    invoke-virtual {p0, p1, v0}, Lcom/moran/reader/Store;->saveBooks(Landroid/content/Context;Ljava/util/List;)V

    .line 143
    return-void
.end method
