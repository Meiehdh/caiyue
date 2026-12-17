.class public final Lcom/moran/reader/EpubParser;
.super Ljava/lang/Object;
.source "EpubParser.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moran/reader/EpubParser$Chapter;,
        Lcom/moran/reader/EpubParser$Epub;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nEpubParser.kt\nKotlin\n*S Kotlin\n*F\n+ 1 EpubParser.kt\ncom/moran/reader/EpubParser\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,53:1\n1#2:54\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0002\n\u000bB\u0007\u0008\u0002\u00a2\u0006\u0002\u0010\u0002J\u0010\u0010\u0003\u001a\u0004\u0018\u00010\u00042\u0006\u0010\u0005\u001a\u00020\u0006J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0006H\u0002\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/moran/reader/EpubParser;",
        "",
        "()V",
        "parse",
        "Lcom/moran/reader/EpubParser$Epub;",
        "dir",
        "Ljava/io/File;",
        "xml",
        "Lorg/w3c/dom/Document;",
        "f",
        "Chapter",
        "Epub",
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
.field public static final INSTANCE:Lcom/moran/reader/EpubParser;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/moran/reader/EpubParser;

    invoke-direct {v0}, Lcom/moran/reader/EpubParser;-><init>()V

    sput-object v0, Lcom/moran/reader/EpubParser;->INSTANCE:Lcom/moran/reader/EpubParser;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private final xml(Ljava/io/File;)Lorg/w3c/dom/Document;
    .locals 3
    .param p1, "f"    # Ljava/io/File;

    .line 48
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v0

    .line 49
    .local v0, "dbf":Ljavax/xml/parsers/DocumentBuilderFactory;
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    .line 50
    invoke-virtual {v0}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljavax/xml/parsers/DocumentBuilder;->parse(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v1

    const-string v2, "parse(...)"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method


# virtual methods
.method public final parse(Ljava/io/File;)Lcom/moran/reader/EpubParser$Epub;
    .locals 25
    .param p1, "dir"    # Ljava/io/File;

    move-object/from16 v1, p1

    const-string v0, "getAttribute(...)"

    const-string v2, "dir"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 13
    const/4 v2, 0x0

    :try_start_0
    sget-object v3, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v3, p0

    check-cast v3, Lcom/moran/reader/EpubParser;

    .local v3, "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    const/4 v4, 0x0

    .line 14
    .local v4, "$i$a$-runCatching-EpubParser$parse$1":I
    new-instance v5, Ljava/io/File;

    const-string v6, "META-INF/container.xml"

    invoke-direct {v5, v1, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 15
    .local v5, "container":Ljava/io/File;
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    return-object v2

    .line 16
    :cond_0
    invoke-direct {v3, v5}, Lcom/moran/reader/EpubParser;->xml(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v6

    .line 17
    .local v6, "cdoc":Lorg/w3c/dom/Document;
    const-string v7, "rootfile"

    invoke-interface {v6, v7}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v7

    const/4 v8, 0x0

    invoke-interface {v7, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    instance-of v9, v7, Lorg/w3c/dom/Element;

    if-eqz v9, :cond_1

    check-cast v7, Lorg/w3c/dom/Element;

    goto :goto_0

    :cond_1
    move-object v7, v2

    :goto_0
    if-nez v7, :cond_2

    return-object v2

    .line 18
    .local v7, "root":Lorg/w3c/dom/Element;
    :cond_2
    const-string v9, "full-path"

    invoke-interface {v7, v9}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 19
    .local v9, "opfPath":Ljava/lang/String;
    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 20
    .local v10, "opf":Ljava/io/File;
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-nez v11, :cond_3

    return-object v2

    .line 21
    :cond_3
    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    if-nez v11, :cond_4

    move-object v11, v1

    goto :goto_1

    :cond_4
    invoke-static {v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 22
    .local v11, "opfDir":Ljava/io/File;
    :goto_1
    invoke-direct {v3, v10}, Lcom/moran/reader/EpubParser;->xml(Ljava/io/File;)Lorg/w3c/dom/Document;

    move-result-object v12

    .line 23
    .local v12, "doc":Lorg/w3c/dom/Document;
    const-string v13, "dc:title"

    invoke-interface {v12, v13}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v13

    invoke-interface {v13, v8}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    if-eqz v13, :cond_5

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getTextContent()Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_5

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_5
    move-object v13, v2

    .line 24
    :goto_2
    if-nez v13, :cond_6

    const-string v13, ""

    :cond_6
    check-cast v13, Ljava/lang/CharSequence;

    invoke-static {v13}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_7

    .line 54
    const/4 v13, 0x0

    .line 24
    .local v13, "$i$a$-ifBlank-EpubParser$parse$1$title$1":I
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    move-object v13, v14

    .end local v13    # "$i$a$-ifBlank-EpubParser$parse$1$title$1":I
    :cond_7
    check-cast v13, Ljava/lang/String;

    .line 23
    nop

    .line 26
    .local v13, "title":Ljava/lang/String;
    new-instance v14, Ljava/util/HashMap;

    invoke-direct {v14}, Ljava/util/HashMap;-><init>()V

    .line 27
    .local v14, "manifest":Ljava/util/HashMap;
    const-string v15, "item"

    invoke-interface {v12, v15}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v15

    .line 28
    .local v15, "items":Lorg/w3c/dom/NodeList;
    const/16 v16, 0x0

    .local v16, "i":I
    invoke-interface {v15}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v8

    move/from16 v2, v16

    .end local v16    # "i":I
    .local v2, "i":I
    :goto_3
    if-ge v2, v8, :cond_a

    .line 29
    invoke-interface {v15, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v1

    move-object/from16 v16, v3

    .end local v3    # "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    .local v16, "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    instance-of v3, v1, Lorg/w3c/dom/Element;

    if-eqz v3, :cond_8

    check-cast v1, Lorg/w3c/dom/Element;

    goto :goto_4

    :cond_8
    const/4 v1, 0x0

    :goto_4
    if-nez v1, :cond_9

    move/from16 v19, v4

    move-object/from16 v20, v5

    goto :goto_5

    .line 30
    .local v1, "e":Lorg/w3c/dom/Element;
    :cond_9
    move-object v3, v14

    check-cast v3, Ljava/util/Map;

    move/from16 v19, v4

    .end local v4    # "$i$a$-runCatching-EpubParser$parse$1":I
    .local v19, "$i$a$-runCatching-EpubParser$parse$1":I
    const-string v4, "id"

    invoke-interface {v1, v4}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v20, v5

    .end local v5    # "container":Ljava/io/File;
    .local v20, "container":Ljava/io/File;
    const-string v5, "href"

    invoke-interface {v1, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v3, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 28
    .end local v1    # "e":Lorg/w3c/dom/Element;
    :goto_5
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v1, p1

    move-object/from16 v3, v16

    move/from16 v4, v19

    move-object/from16 v5, v20

    goto :goto_3

    .end local v16    # "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    .end local v19    # "$i$a$-runCatching-EpubParser$parse$1":I
    .end local v20    # "container":Ljava/io/File;
    .restart local v3    # "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    .restart local v4    # "$i$a$-runCatching-EpubParser$parse$1":I
    .restart local v5    # "container":Ljava/io/File;
    :cond_a
    move-object/from16 v16, v3

    move/from16 v19, v4

    move-object/from16 v20, v5

    .line 33
    .end local v2    # "i":I
    .end local v3    # "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    .end local v4    # "$i$a$-runCatching-EpubParser$parse$1":I
    .end local v5    # "container":Ljava/io/File;
    .restart local v16    # "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    .restart local v19    # "$i$a$-runCatching-EpubParser$parse$1":I
    .restart local v20    # "container":Ljava/io/File;
    const-string v0, "itemref"

    invoke-interface {v12, v0}, Lorg/w3c/dom/Document;->getElementsByTagName(Ljava/lang/String;)Lorg/w3c/dom/NodeList;

    move-result-object v0

    .line 34
    .local v0, "spine":Lorg/w3c/dom/NodeList;
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    check-cast v1, Ljava/util/List;

    .line 35
    .local v1, "chapters":Ljava/util/List;
    const/4 v2, 0x0

    .restart local v2    # "i":I
    invoke-interface {v0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    :goto_6
    if-ge v2, v3, :cond_13

    .line 36
    invoke-interface {v0, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    instance-of v5, v4, Lorg/w3c/dom/Element;

    if-eqz v5, :cond_b

    check-cast v4, Lorg/w3c/dom/Element;

    goto :goto_7

    :cond_b
    const/4 v4, 0x0

    :goto_7
    if-eqz v4, :cond_c

    const-string v5, "idref"

    invoke-interface {v4, v5}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_8

    :cond_c
    const/4 v4, 0x0

    :goto_8
    if-nez v4, :cond_d

    move-object/from16 v21, v0

    move/from16 v22, v3

    move-object/from16 v17, v6

    goto/16 :goto_9

    :cond_d
    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    .line 37
    .local v4, "idref":Ljava/lang/String;
    invoke-virtual {v14, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_11

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    const/16 v8, 0x23

    move-object/from16 v21, v0

    .end local v0    # "spine":Lorg/w3c/dom/NodeList;
    .local v21, "spine":Lorg/w3c/dom/NodeList;
    const/4 v0, 0x2

    move/from16 v22, v3

    const/4 v3, 0x0

    invoke-static {v5, v8, v3, v0, v3}, Lkotlin/text/StringsKt;->substringBefore$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_e

    move-object/from16 v23, v4

    move-object/from16 v17, v6

    goto/16 :goto_9

    :cond_e
    move-object v3, v5

    .line 38
    .local v3, "href":Ljava/lang/String;
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "toLowerCase(...)"

    invoke-static {v5, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 39
    .local v5, "lower":Ljava/lang/String;
    const-string v8, ".xhtml"

    move-object/from16 v23, v4

    move-object/from16 v17, v6

    const/4 v4, 0x0

    const/4 v6, 0x0

    .end local v4    # "idref":Ljava/lang/String;
    .end local v6    # "cdoc":Lorg/w3c/dom/Document;
    .local v17, "cdoc":Lorg/w3c/dom/Document;
    .local v23, "idref":Ljava/lang/String;
    invoke-static {v5, v8, v6, v0, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f

    const-string v8, ".html"

    invoke-static {v5, v8, v6, v0, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_f

    const-string v8, ".htm"

    invoke-static {v5, v8, v6, v0, v4}, Lkotlin/text/StringsKt;->endsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 40
    :cond_f
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 41
    .local v0, "f":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v8

    if-eqz v8, :cond_10

    .line 42
    new-instance v8, Lcom/moran/reader/EpubParser$Chapter;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v18

    add-int/lit8 v4, v18, 0x1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v24, v3

    .end local v3    # "href":Ljava/lang/String;
    .local v24, "href":Ljava/lang/String;
    const-string v3, "\u7b2c "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u7ae0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v11}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "/"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v8, v3, v0, v4}, Lcom/moran/reader/EpubParser$Chapter;-><init>(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 41
    .end local v24    # "href":Ljava/lang/String;
    .restart local v3    # "href":Ljava/lang/String;
    :cond_10
    move-object/from16 v24, v3

    .end local v3    # "href":Ljava/lang/String;
    .restart local v24    # "href":Ljava/lang/String;
    goto :goto_9

    .line 37
    .end local v5    # "lower":Ljava/lang/String;
    .end local v17    # "cdoc":Lorg/w3c/dom/Document;
    .end local v21    # "spine":Lorg/w3c/dom/NodeList;
    .end local v23    # "idref":Ljava/lang/String;
    .end local v24    # "href":Ljava/lang/String;
    .local v0, "spine":Lorg/w3c/dom/NodeList;
    .restart local v4    # "idref":Ljava/lang/String;
    .restart local v6    # "cdoc":Lorg/w3c/dom/Document;
    :cond_11
    move-object/from16 v21, v0

    move/from16 v22, v3

    move-object/from16 v23, v4

    move-object/from16 v17, v6

    .line 35
    .end local v0    # "spine":Lorg/w3c/dom/NodeList;
    .end local v4    # "idref":Ljava/lang/String;
    .end local v6    # "cdoc":Lorg/w3c/dom/Document;
    .restart local v17    # "cdoc":Lorg/w3c/dom/Document;
    .restart local v21    # "spine":Lorg/w3c/dom/NodeList;
    :cond_12
    :goto_9
    add-int/lit8 v2, v2, 0x1

    move-object/from16 v6, v17

    move-object/from16 v0, v21

    move/from16 v3, v22

    goto/16 :goto_6

    .end local v17    # "cdoc":Lorg/w3c/dom/Document;
    .end local v21    # "spine":Lorg/w3c/dom/NodeList;
    .restart local v0    # "spine":Lorg/w3c/dom/NodeList;
    .restart local v6    # "cdoc":Lorg/w3c/dom/Document;
    :cond_13
    move-object/from16 v21, v0

    move-object/from16 v17, v6

    .line 44
    .end local v0    # "spine":Lorg/w3c/dom/NodeList;
    .end local v2    # "i":I
    .end local v6    # "cdoc":Lorg/w3c/dom/Document;
    .restart local v17    # "cdoc":Lorg/w3c/dom/Document;
    .restart local v21    # "spine":Lorg/w3c/dom/NodeList;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    const/4 v3, 0x0

    goto :goto_a

    :cond_14
    new-instance v3, Lcom/moran/reader/EpubParser$Epub;

    invoke-static {v13}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {v3, v13, v1}, Lcom/moran/reader/EpubParser$Epub;-><init>(Ljava/lang/String;Ljava/util/List;)V

    .line 13
    .end local v1    # "chapters":Ljava/util/List;
    .end local v7    # "root":Lorg/w3c/dom/Element;
    .end local v9    # "opfPath":Ljava/lang/String;
    .end local v10    # "opf":Ljava/io/File;
    .end local v11    # "opfDir":Ljava/io/File;
    .end local v12    # "doc":Lorg/w3c/dom/Document;
    .end local v13    # "title":Ljava/lang/String;
    .end local v14    # "manifest":Ljava/util/HashMap;
    .end local v15    # "items":Lorg/w3c/dom/NodeList;
    .end local v16    # "$this$parse_u24lambda_u241":Lcom/moran/reader/EpubParser;
    .end local v17    # "cdoc":Lorg/w3c/dom/Document;
    .end local v19    # "$i$a$-runCatching-EpubParser$parse$1":I
    .end local v20    # "container":Ljava/io/File;
    .end local v21    # "spine":Lorg/w3c/dom/NodeList;
    :goto_a
    invoke-static {v3}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_b

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 45
    :goto_b
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const/4 v2, 0x0

    goto :goto_c

    :cond_15
    move-object v2, v0

    :goto_c
    check-cast v2, Lcom/moran/reader/EpubParser$Epub;

    return-object v2
.end method
