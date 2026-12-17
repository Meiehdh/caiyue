.class public final Lcom/moran/reader/ReaderActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ReaderActivity.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moran/reader/ReaderActivity$Chap;,
        Lcom/moran/reader/ReaderActivity$PageView;,
        Lcom/moran/reader/ReaderActivity$ScrollAdapter;,
        Lcom/moran/reader/ReaderActivity$SimpleSeek;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nReaderActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 ReaderActivity.kt\ncom/moran/reader/ReaderActivity\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n+ 3 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 4 _Sequences.kt\nkotlin/sequences/SequencesKt___SequencesKt\n+ 5 View.kt\nandroidx/core/view/ViewKt\n+ 6 _Strings.kt\nkotlin/text/StringsKt___StringsKt\n+ 7 ArraysJVM.kt\nkotlin/collections/ArraysKt__ArraysJVMKt\n*L\n1#1,1194:1\n288#2,2:1195\n1549#2:1198\n1620#2,3:1199\n1549#2:1202\n1620#2,3:1203\n766#2:1208\n857#2,2:1209\n1855#2:1211\n1856#2:1214\n1855#2,2:1219\n766#2:1227\n857#2,2:1228\n1054#2:1230\n1549#2:1231\n1620#2,3:1232\n766#2:1237\n857#2,2:1238\n1054#2:1240\n1549#2:1241\n1620#2,3:1242\n1549#2:1247\n1620#2,3:1248\n1#3:1197\n1313#4,2:1206\n1313#4,2:1212\n256#5,2:1215\n256#5,2:1217\n1064#6,2:1221\n970#6:1223\n1041#6,3:1224\n37#7,2:1235\n37#7,2:1245\n37#7,2:1251\n*S KotlinDebug\n*F\n+ 1 ReaderActivity.kt\ncom/moran/reader/ReaderActivity\n*L\n240#1:1195,2\n387#1:1198\n387#1:1199,3\n393#1:1202\n393#1:1203,3\n426#1:1208\n426#1:1209,2\n427#1:1211\n427#1:1214\n824#1:1219,2\n1110#1:1227\n1110#1:1228,2\n1111#1:1230\n1116#1:1231\n1116#1:1232,3\n1129#1:1237\n1129#1:1238,2\n1130#1:1240\n1132#1:1241\n1132#1:1242,3\n1186#1:1247\n1186#1:1248,3\n420#1:1206,2\n430#1:1212,2\n713#1:1215,2\n714#1:1217,2\n890#1:1221,2\n893#1:1223\n893#1:1224,3\n1116#1:1235,2\n1132#1:1245,2\n1186#1:1251,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u00ca\u0001\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0015\n\u0002\u0008\u0003\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0007\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u000e\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0010\u0002\n\u0002\u0008\u0006\n\u0002\u0018\u0002\n\u0002\u0008\u000c\n\u0002\u0018\u0002\n\u0002\u0008\n\n\u0002\u0010\r\n\u0002\u0008\u0007\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008%\u0018\u00002\u00020\u0001:\u0008\u0093\u0001\u0094\u0001\u0095\u0001\u0096\u0001B\u0005\u00a2\u0006\u0002\u0010\u0002J\u0008\u0010@\u001a\u00020AH\u0002J\u0008\u0010B\u001a\u00020AH\u0002J\u0008\u0010C\u001a\u00020\u0004H\u0002J\u0008\u0010D\u001a\u00020AH\u0002J\u0010\u0010E\u001a\u00020A2\u0006\u0010F\u001a\u00020\u0015H\u0002J\u0010\u0010G\u001a\u00020H2\u0006\u0010I\u001a\u00020\u0006H\u0002J\u0008\u0010J\u001a\u00020AH\u0002J\u0010\u0010K\u001a\u00020A2\u0006\u0010I\u001a\u00020\u0006H\u0002J\u0010\u0010L\u001a\u00020A2\u0006\u0010M\u001a\u00020\u0006H\u0002J\u0018\u0010N\u001a\u00020\u00042\u0006\u0010O\u001a\u00020\u001c2\u0006\u0010P\u001a\u00020\u0004H\u0002J\u0008\u0010Q\u001a\u00020\u0015H\u0002J\u0008\u0010R\u001a\u00020\u0004H\u0002J\u0010\u0010S\u001a\u00020A2\u0006\u0010T\u001a\u00020UH\u0002J\u0010\u0010V\u001a\u00020\u00062\u0006\u0010W\u001a\u00020\u0006H\u0002J\u0016\u0010X\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000c2\u0006\u0010Y\u001a\u00020\u0008H\u0002J\u0010\u0010Z\u001a\u00020A2\u0006\u0010[\u001a\u00020\u0006H\u0002J\u0018\u0010\\\u001a\u00020A2\u0006\u0010]\u001a\u00020\u00152\u0006\u0010^\u001a\u00020\u0015H\u0002J\u0010\u0010_\u001a\u00020\u001c2\u0006\u00109\u001a\u00020`H\u0002J\u0010\u0010a\u001a\u00020A2\u0006\u0010[\u001a\u00020\u0006H\u0002J\u0010\u0010b\u001a\u00020\u00062\u0006\u0010M\u001a\u00020\u0006H\u0002J\u0012\u0010c\u001a\u0004\u0018\u00010\u00062\u0006\u0010M\u001a\u00020\u0006H\u0002J\u0010\u0010d\u001a\u00020A2\u0006\u0010I\u001a\u00020\u0006H\u0002J\u0018\u0010e\u001a\u00020\u00042\u0006\u0010]\u001a\u00020\u00152\u0006\u0010^\u001a\u00020\u0015H\u0002J\u0012\u0010f\u001a\u00020A2\u0008\u0010g\u001a\u0004\u0018\u00010hH\u0015J\u0010\u0010i\u001a\u00020\u00132\u0006\u0010j\u001a\u00020kH\u0016J\u0010\u0010l\u001a\u00020\u00132\u0006\u0010m\u001a\u00020nH\u0016J\u0008\u0010o\u001a\u00020AH\u0014J\u0018\u0010p\u001a\u00020A2\u0006\u0010q\u001a\u00020r2\u0006\u0010s\u001a\u00020\u0004H\u0002J)\u0010t\u001a\u00020A2\u0006\u0010u\u001a\u00020\u00042\u0006\u0010v\u001a\u00020\u00132\n\u0008\u0002\u0010w\u001a\u0004\u0018\u00010\u0015H\u0002\u00a2\u0006\u0002\u0010xJ\u0008\u0010y\u001a\u00020\u0006H\u0002J\u0018\u0010z\u001a\u00020\u000f2\u0006\u0010O\u001a\u00020\u001c2\u0006\u0010P\u001a\u00020\u0004H\u0002J\u0010\u0010{\u001a\u00020A2\u0006\u0010Y\u001a\u00020\u0008H\u0002J\u0018\u0010|\u001a\u00020A2\u0006\u0010I\u001a\u00020\u00062\u0006\u0010}\u001a\u00020\u0006H\u0002J\u0008\u0010~\u001a\u00020AH\u0002J\u0018\u0010\u007f\u001a\u00020A2\u0006\u0010]\u001a\u00020\u00152\u0006\u0010^\u001a\u00020\u0015H\u0002J\t\u0010\u0080\u0001\u001a\u00020\u0004H\u0002J\t\u0010\u0081\u0001\u001a\u00020\u0015H\u0002J#\u0010\u0082\u0001\u001a\u00020\u00062\u0007\u0010\u0083\u0001\u001a\u00020\u00062\u0007\u0010\u0084\u0001\u001a\u00020\u00042\u0006\u0010Y\u001a\u00020\u0004H\u0002J\u0012\u0010\u0085\u0001\u001a\u00020A2\u0007\u0010\u0086\u0001\u001a\u00020\u0013H\u0002J\t\u0010\u0087\u0001\u001a\u00020AH\u0002J\t\u0010\u0088\u0001\u001a\u00020AH\u0002J\u001b\u0010\u0089\u0001\u001a\u00020A2\u0007\u0010\u008a\u0001\u001a\u00020\u00042\u0007\u0010\u008b\u0001\u001a\u00020\u0004H\u0002J\t\u0010\u008c\u0001\u001a\u00020AH\u0002J\u0012\u0010\u008d\u0001\u001a\u00020\u00152\u0007\u0010\u0086\u0001\u001a\u00020\u0015H\u0002J\t\u0010\u008e\u0001\u001a\u00020AH\u0002J\u0011\u0010\u008f\u0001\u001a\u00020A2\u0006\u0010M\u001a\u00020\u0006H\u0002J\u0012\u0010\u0090\u0001\u001a\u00020A2\u0007\u0010\u0091\u0001\u001a\u00020\u0004H\u0002J\t\u0010\u0092\u0001\u001a\u00020AH\u0002R\u000e\u0010\u0003\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0005\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0008X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\t\u001a\u00020\nX\u0082.\u00a2\u0006\u0002\n\u0000R\u0014\u0010\u000b\u001a\u0008\u0012\u0004\u0012\u00020\r0\u000cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u000e\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0011\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0012\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0014\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0016\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0017\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0019\u001a\u0004\u0018\u00010\u001aX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u001b\u001a\u0004\u0018\u00010\u001cX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001d\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u001e\u001a\u00020\u001fX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010 \u001a\u0004\u0018\u00010!X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\"\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010#\u001a\u00020\u00048BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008$\u0010%R\u000e\u0010&\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010\'\u001a\u00020\u00048BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008(\u0010%R\u000e\u0010)\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0014\u0010*\u001a\u00020\u00048BX\u0082\u0004\u00a2\u0006\u0006\u001a\u0004\u0008+\u0010%R\u000e\u0010,\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010-\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010.\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010/\u001a\u000200X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u00101\u001a\u00020\u0018X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u00102\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0012\u00103\u001a\u000604R\u00020\u0000X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u00105\u001a\u00020\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00106\u001a\u00020\u0013X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u00107\u001a\u000208X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u00109\u001a\u00020:X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010;\u001a\u00020<X\u0082.\u00a2\u0006\u0002\n\u0000R\u000e\u0010=\u001a\u00020\u0004X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010>\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010?\u001a\u00020\u0015X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0097\u0001"
    }
    d2 = {
        "Lcom/moran/reader/ReaderActivity;",
        "Landroidx/appcompat/app/AppCompatActivity;",
        "()V",
        "baseBarHeight",
        "",
        "bgColor",
        "",
        "book",
        "Lcom/moran/reader/Book;",
        "bottomBar",
        "Landroid/view/View;",
        "chaps",
        "",
        "Lcom/moran/reader/ReaderActivity$Chap;",
        "chapterCounts",
        "",
        "charPrefix",
        "countGen",
        "countsReady",
        "",
        "fontSize",
        "",
        "index",
        "label",
        "Landroid/widget/TextView;",
        "lastInsets",
        "Landroidx/core/view/WindowInsetsCompat;",
        "layout",
        "Landroid/text/StaticLayout;",
        "lineHeight",
        "longPressHandler",
        "Landroid/os/Handler;",
        "longPressRunnable",
        "Ljava/lang/Runnable;",
        "marginBottomDp",
        "marginBottomPx",
        "getMarginBottomPx",
        "()I",
        "marginDp",
        "marginPx",
        "getMarginPx",
        "marginTopDp",
        "marginTopPx",
        "getMarginTopPx",
        "menuVisible",
        "mode",
        "page",
        "pageHost",
        "Landroid/widget/FrameLayout;",
        "pageLabel",
        "pageStarts",
        "pageView",
        "Lcom/moran/reader/ReaderActivity$PageView;",
        "quoteColor",
        "quoteOn",
        "scrollList",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "sp",
        "Landroid/content/SharedPreferences;",
        "toolbar",
        "Landroidx/appcompat/widget/Toolbar;",
        "totalChars",
        "touchDownX",
        "touchDownY",
        "addBookmark",
        "",
        "applyBarInsets",
        "bgColorInt",
        "buildChapterLayout",
        "buildScrollContent",
        "frac",
        "buildSpannable",
        "Landroid/text/SpannableString;",
        "text",
        "cancelLongPress",
        "chooseFavorite",
        "copyText",
        "s",
        "countPages",
        "l",
        "height",
        "currentFrac",
        "fgColorInt",
        "fillPalette",
        "container",
        "Landroid/widget/LinearLayout;",
        "htmlToText",
        "html",
        "loadChapters",
        "b",
        "loadSettings",
        "bookId",
        "longPressAt",
        "x",
        "y",
        "makeLayout",
        "",
        "manageBookmarks",
        "normalize",
        "normalizeHex",
        "noteDialog",
        "offsetAtPoint",
        "onCreate",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onCreateOptionsMenu",
        "menu",
        "Landroid/view/Menu;",
        "onOptionsItemSelected",
        "item",
        "Landroid/view/MenuItem;",
        "onPause",
        "onReaderTouch",
        "e",
        "Landroid/view/MotionEvent;",
        "slop",
        "openChapter",
        "i",
        "lastPage",
        "exactFrac",
        "(IZLjava/lang/Float;)V",
        "pageText",
        "paginate",
        "prepare",
        "saveFavorite",
        "note",
        "saveSettings",
        "scheduleLongPress",
        "scrollFirstChapter",
        "scrollFrac",
        "selectedFrom",
        "full",
        "a",
        "setMenuVisible",
        "v",
        "showBookmarks",
        "showSettings",
        "showTextActionsFor",
        "chapterIndex",
        "off0",
        "showToc",
        "spToPx",
        "startCounting",
        "toast",
        "turnPage",
        "dir",
        "updatePageLabel",
        "Chap",
        "PageView",
        "ScrollAdapter",
        "SimpleSeek",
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


# instance fields
.field private baseBarHeight:I

.field private bgColor:Ljava/lang/String;

.field private book:Lcom/moran/reader/Book;

.field private bottomBar:Landroid/view/View;

.field private chaps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/moran/reader/ReaderActivity$Chap;",
            ">;"
        }
    .end annotation
.end field

.field private chapterCounts:[I

.field private charPrefix:[I

.field private countGen:I

.field private countsReady:Z

.field private fontSize:F

.field private index:I

.field private label:Landroid/widget/TextView;

.field private lastInsets:Landroidx/core/view/WindowInsetsCompat;

.field private layout:Landroid/text/StaticLayout;

.field private lineHeight:F

.field private final longPressHandler:Landroid/os/Handler;

.field private longPressRunnable:Ljava/lang/Runnable;

.field private marginBottomDp:I

.field private marginDp:I

.field private marginTopDp:I

.field private menuVisible:Z

.field private mode:Ljava/lang/String;

.field private page:I

.field private pageHost:Landroid/widget/FrameLayout;

.field private pageLabel:Landroid/widget/TextView;

.field private pageStarts:[I

.field private pageView:Lcom/moran/reader/ReaderActivity$PageView;

.field private quoteColor:Ljava/lang/String;

.field private quoteOn:Z

.field private scrollList:Landroidx/recyclerview/widget/RecyclerView;

.field private sp:Landroid/content/SharedPreferences;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

.field private totalChars:I

.field private touchDownX:F

.field private touchDownY:F


# direct methods
.method public static synthetic $r8$lambda$-nCF8htds39sFbkifjb69reRGWk(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Lcom/google/android/material/switchmaterial/SwitchMaterial;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->showSettings$lambda$44(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Lcom/google/android/material/switchmaterial/SwitchMaterial;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$1bw9sdW0pgqPD0_fxDV6PVk1xxU(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->fillPalette$lambda$51$lambda$50(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$3HB2MhaTqD7KbBxE67KxllHefUE(Lcom/moran/reader/ReaderActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->onCreate$lambda$1(Lcom/moran/reader/ReaderActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic $r8$lambda$3QVBAozaLkK24EbPuwaDi7k40Pc(Ljava/util/List;Lcom/moran/reader/ReaderActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->showBookmarks$lambda$72(Ljava/util/List;Lcom/moran/reader/ReaderActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$3TveVdX4zaOIKyC_XyQVpI--NmI(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->chooseFavorite$lambda$66(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$4iCX2fhsnmOPFIGE4HhUmROSn3c(Lcom/moran/reader/ReaderActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->showSettings$lambda$39(Lcom/moran/reader/ReaderActivity;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$4iM2gOoXQbJ_wf8prVerjkg-qMQ(Landroidx/recyclerview/widget/LinearLayoutManager;Lcom/moran/reader/ReaderActivity;F)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->buildScrollContent$lambda$30$lambda$29(Landroidx/recyclerview/widget/LinearLayoutManager;Lcom/moran/reader/ReaderActivity;F)V

    return-void
.end method

.method public static synthetic $r8$lambda$5uIh4nW6OKvTAKkAKQWAYfgKOhM(Ljava/util/List;Lcom/moran/reader/ReaderActivity;III)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/moran/reader/ReaderActivity;->startCounting$lambda$36(Ljava/util/List;Lcom/moran/reader/ReaderActivity;III)V

    return-void
.end method

.method public static synthetic $r8$lambda$9sbeaTn2aG1WpgBqnmb5_wTQWz8(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/moran/reader/ReaderActivity;->noteDialog$lambda$68(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HVM4rIBMK8LgCSwdp9_kj1uMzco(Lcom/moran/reader/ReaderActivity;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->showToc$lambda$81(Lcom/moran/reader/ReaderActivity;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$HzrstdXRIi-0pHK1S8rbiPCmXr8(Lcom/moran/reader/ReaderActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->manageBookmarks$lambda$77(Lcom/moran/reader/ReaderActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$JtBi0LmkRc9jUyq9BUgcPrhlVxE(Lcom/moran/reader/ReaderActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->showSettings$lambda$38(Lcom/moran/reader/ReaderActivity;Landroid/widget/CompoundButton;Z)V

    return-void
.end method

.method public static synthetic $r8$lambda$M9IU3QlNmtII76LKK2tuC4DoOAA(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->showBookmarks$lambda$73(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;Landroid/content/DialogInterface;I)V

    return-void
.end method

.method public static synthetic $r8$lambda$MByKkSc1mVAf-vrolpS18kptd-U(Lcom/moran/reader/ReaderActivity;FF)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->scheduleLongPress$lambda$7(Lcom/moran/reader/ReaderActivity;FF)V

    return-void
.end method

.method public static synthetic $r8$lambda$MHgPUhRXrDaJCe5kG3dZTU1AT7A(Lcom/moran/reader/ReaderActivity;F)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moran/reader/ReaderActivity;->buildScrollContent$lambda$30(Lcom/moran/reader/ReaderActivity;F)V

    return-void
.end method

.method public static synthetic $r8$lambda$SBLwWgoxxK3oLkjdEl_wMYtJEzU(Ljava/lang/String;Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->showSettings$lambda$42$lambda$41(Ljava/lang/String;Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$SxnYtgrVM2Osdj9CD2ztBro1wcg(Lcom/moran/reader/ReaderActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moran/reader/ReaderActivity;->onCreate$lambda$3(Lcom/moran/reader/ReaderActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$VMLdbuZRpPiu2V11utbVX8jJ8g8(Lcom/moran/reader/ReaderActivity;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moran/reader/ReaderActivity;->onCreate$lambda$4(Lcom/moran/reader/ReaderActivity;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$XyH5co91fTlatc5jfr-U61PDUYE(Landroid/widget/TextView;ILkotlin/jvm/internal/Ref$IntRef;Landroid/widget/ScrollView;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$render$lambda$60(Landroid/widget/TextView;ILkotlin/jvm/internal/Ref$IntRef;Landroid/widget/ScrollView;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Y43jWoncevCzRdTB06960HWdaVk(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$lambda$65$lambda$64(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bFWRH-CE-ZMZyhaGcKqbV6JoxFc(Landroidx/appcompat/app/AlertDialog;Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$lambda$65(Landroidx/appcompat/app/AlertDialog;Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;)V

    return-void
.end method

.method public static synthetic $r8$lambda$bwhvB74tuLcqLlSlTnRWVeTYqZk(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$lambda$65$lambda$63(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$fHIYncjBCe9vuXygvlyoIJHSiS8(Lcom/moran/reader/ReaderActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->showSettings$lambda$45(Lcom/moran/reader/ReaderActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$gwAh18mWSRPhlsvPDBGIQx4F0Ms(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/moran/reader/ReaderActivity;->onCreate$lambda$6(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;)V

    return-void
.end method

.method public static synthetic $r8$lambda$m04k1Q379ZpHrfoA-3fXFHqhmzg(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/moran/reader/ReaderActivity;->onCreate$lambda$2(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$mdUTJsb16z0sKMsY5zhI5ldbQ88(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p11}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$lambda$61(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$pbDkAVHuuVAFcF3UbxPiuYf85mg(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 0

    invoke-static/range {p0 .. p11}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$lambda$62(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;Landroid/view/View;)V

    return-void
.end method

.method public static synthetic $r8$lambda$txKbFYk6l3vGg0Qx9F-oCzgfBhA(ILcom/moran/reader/ReaderActivity;[I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->startCounting$lambda$36$lambda$35(ILcom/moran/reader/ReaderActivity;[I)V

    return-void
.end method

.method public static synthetic $r8$lambda$wuRIAbhcMbOSJeYd9lk0Dr7jXSs(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->showSettings$lambda$43(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Landroid/view/View;)V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 57
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 68
    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    .line 72
    const/4 v0, 0x0

    new-array v1, v0, [I

    iput-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    .line 74
    new-array v1, v0, [I

    iput-object v1, p0, Lcom/moran/reader/ReaderActivity;->chapterCounts:[I

    .line 77
    new-array v0, v0, [I

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->charPrefix:[I

    .line 80
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->longPressHandler:Landroid/os/Handler;

    .line 90
    const/high16 v0, 0x41980000    # 19.0f

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    .line 91
    const v0, 0x3feccccd    # 1.85f

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    .line 92
    const/16 v0, 0x12

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->marginDp:I

    .line 93
    iput v0, p0, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    .line 94
    iput v0, p0, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    .line 95
    const-string v0, "#FFFFFF"

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    .line 96
    const-string v0, "page"

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    .line 98
    const-string v0, "#0D47A1"

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    .line 57
    return-void
.end method

.method public static final synthetic access$bgColorInt(Lcom/moran/reader/ReaderActivity;)I
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->bgColorInt()I

    move-result v0

    return v0
.end method

.method public static final synthetic access$buildSpannable(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;)Landroid/text/SpannableString;
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "text"    # Ljava/lang/String;

    .line 57
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->buildSpannable(Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v0

    return-object v0
.end method

.method public static final synthetic access$currentFrac(Lcom/moran/reader/ReaderActivity;)F
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->currentFrac()F

    move-result v0

    return v0
.end method

.method public static final synthetic access$fgColorInt(Lcom/moran/reader/ReaderActivity;)I
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->fgColorInt()I

    move-result v0

    return v0
.end method

.method public static final synthetic access$getChaps$p(Lcom/moran/reader/ReaderActivity;)Ljava/util/List;
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    return-object v0
.end method

.method public static final synthetic access$getFontSize$p(Lcom/moran/reader/ReaderActivity;)F
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    return v0
.end method

.method public static final synthetic access$getIndex$p(Lcom/moran/reader/ReaderActivity;)I
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->index:I

    return v0
.end method

.method public static final synthetic access$getLineHeight$p(Lcom/moran/reader/ReaderActivity;)F
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    return v0
.end method

.method public static final synthetic access$getMarginBottomPx(Lcom/moran/reader/ReaderActivity;)I
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginBottomPx()I

    move-result v0

    return v0
.end method

.method public static final synthetic access$getMarginPx(Lcom/moran/reader/ReaderActivity;)I
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginPx()I

    move-result v0

    return v0
.end method

.method public static final synthetic access$getMarginTopPx(Lcom/moran/reader/ReaderActivity;)I
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginTopPx()I

    move-result v0

    return v0
.end method

.method public static final synthetic access$getMenuVisible$p(Lcom/moran/reader/ReaderActivity;)Z
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget-boolean v0, p0, Lcom/moran/reader/ReaderActivity;->menuVisible:Z

    return v0
.end method

.method public static final synthetic access$getMode$p(Lcom/moran/reader/ReaderActivity;)Ljava/lang/String;
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    return-object v0
.end method

.method public static final synthetic access$getPageHost$p(Lcom/moran/reader/ReaderActivity;)Landroid/widget/FrameLayout;
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageHost:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public static final synthetic access$onReaderTouch(Lcom/moran/reader/ReaderActivity;Landroid/view/MotionEvent;I)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "e"    # Landroid/view/MotionEvent;
    .param p2, "slop"    # I

    .line 57
    invoke-direct {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->onReaderTouch(Landroid/view/MotionEvent;I)V

    return-void
.end method

.method public static final synthetic access$openChapter(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "i"    # I
    .param p2, "lastPage"    # Z
    .param p3, "exactFrac"    # Ljava/lang/Float;

    .line 57
    invoke-direct {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->openChapter(IZLjava/lang/Float;)V

    return-void
.end method

.method public static final synthetic access$setCountsReady$p(Lcom/moran/reader/ReaderActivity;Z)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "<set-?>"    # Z

    .line 57
    iput-boolean p1, p0, Lcom/moran/reader/ReaderActivity;->countsReady:Z

    return-void
.end method

.method public static final synthetic access$setFontSize$p(Lcom/moran/reader/ReaderActivity;F)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "<set-?>"    # F

    .line 57
    iput p1, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    return-void
.end method

.method public static final synthetic access$setLineHeight$p(Lcom/moran/reader/ReaderActivity;F)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "<set-?>"    # F

    .line 57
    iput p1, p0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    return-void
.end method

.method public static final synthetic access$setMarginBottomDp$p(Lcom/moran/reader/ReaderActivity;I)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "<set-?>"    # I

    .line 57
    iput p1, p0, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    return-void
.end method

.method public static final synthetic access$setMarginDp$p(Lcom/moran/reader/ReaderActivity;I)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "<set-?>"    # I

    .line 57
    iput p1, p0, Lcom/moran/reader/ReaderActivity;->marginDp:I

    return-void
.end method

.method public static final synthetic access$setMarginTopDp$p(Lcom/moran/reader/ReaderActivity;I)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "<set-?>"    # I

    .line 57
    iput p1, p0, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    return-void
.end method

.method public static final synthetic access$setMenuVisible(Lcom/moran/reader/ReaderActivity;Z)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "v"    # Z

    .line 57
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->setMenuVisible(Z)V

    return-void
.end method

.method public static final synthetic access$showSettings$reload(Lcom/moran/reader/ReaderActivity;)V
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-static {p0}, Lcom/moran/reader/ReaderActivity;->showSettings$reload(Lcom/moran/reader/ReaderActivity;)V

    return-void
.end method

.method public static final synthetic access$showSettings$showValues(Landroid/widget/TextView;Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0
    .param p0, "fontVal"    # Landroid/widget/TextView;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "lineVal"    # Landroid/widget/TextView;
    .param p3, "marginVal"    # Landroid/widget/TextView;
    .param p4, "topVal"    # Landroid/widget/TextView;
    .param p5, "bottomVal"    # Landroid/widget/TextView;

    .line 57
    invoke-static/range {p0 .. p5}, Lcom/moran/reader/ReaderActivity;->showSettings$showValues(Landroid/widget/TextView;Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-void
.end method

.method public static final synthetic access$spToPx(Lcom/moran/reader/ReaderActivity;F)F
    .locals 1
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "v"    # F

    .line 57
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->spToPx(F)F

    move-result v0

    return v0
.end method

.method public static final synthetic access$turnPage(Lcom/moran/reader/ReaderActivity;I)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "dir"    # I

    .line 57
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->turnPage(I)V

    return-void
.end method

.method public static final synthetic access$updatePageLabel(Lcom/moran/reader/ReaderActivity;)V
    .locals 0
    .param p0, "$this"    # Lcom/moran/reader/ReaderActivity;

    .line 57
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    return-void
.end method

.method private final addBookmark()V
    .locals 14

    .line 1092
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-nez v0, :cond_0

    return-void

    .line 1093
    .local v0, "b":Lcom/moran/reader/Book;
    :cond_0
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 1094
    :cond_1
    sget-object v1, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/moran/reader/Store;->loadBookmarks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    .line 1095
    .local v1, "list":Ljava/util/List;
    nop

    .line 1096
    new-instance v13, Lcom/moran/reader/Bookmark;

    .line 1097
    invoke-virtual {v0}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v4

    .line 1098
    iget v5, p0, Lcom/moran/reader/ReaderActivity;->index:I

    .line 1099
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->currentFrac()F

    move-result v6

    .line 1100
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->pageText()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x50

    invoke-static {v2, v3}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    .line 1101
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    iget v3, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$Chap;->getTitle()Ljava/lang/String;

    move-result-object v8

    .line 1096
    const/16 v11, 0x41

    const/4 v12, 0x0

    const/4 v3, 0x0

    const-wide/16 v9, 0x0

    move-object v2, v13

    invoke-direct/range {v2 .. v12}, Lcom/moran/reader/Bookmark;-><init>(Ljava/lang/String;Ljava/lang/String;IFLjava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1095
    invoke-interface {v1, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1104
    sget-object v2, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3, v1}, Lcom/moran/reader/Store;->saveBookmarks(Landroid/content/Context;Ljava/util/List;)V

    .line 1105
    const-string v2, "\u5df2\u6dfb\u52a0\u4e66\u7b7e"

    invoke-direct {p0, v2}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 1106
    return-void
.end method

.method private final applyBarInsets()V
    .locals 8

    .line 701
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->lastInsets:Landroidx/core/view/WindowInsetsCompat;

    if-nez v0, :cond_0

    return-void

    .line 702
    .local v0, "ins":Landroidx/core/view/WindowInsetsCompat;
    :cond_0
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->statusBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v1

    iget v1, v1, Landroidx/core/graphics/Insets;->top:I

    .line 703
    .local v1, "top":I
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->navigationBars()I

    move-result v2

    invoke-virtual {v0, v2}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object v2

    iget v2, v2, Landroidx/core/graphics/Insets;->bottom:I

    .line 704
    .local v2, "bottom":I
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const-string v4, "toolbar"

    const/4 v5, 0x0

    if-nez v3, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v3, v5

    :cond_1
    invoke-virtual {v3}, Landroidx/appcompat/widget/Toolbar;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    .line 705
    .local v3, "lp":Landroid/view/ViewGroup$LayoutParams;
    iget-boolean v6, p0, Lcom/moran/reader/ReaderActivity;->menuVisible:Z

    if-eqz v6, :cond_2

    iget v6, p0, Lcom/moran/reader/ReaderActivity;->baseBarHeight:I

    add-int/2addr v6, v1

    goto :goto_0

    :cond_2
    iget v6, p0, Lcom/moran/reader/ReaderActivity;->baseBarHeight:I

    :goto_0
    iput v6, v3, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 706
    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    if-nez v6, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    :cond_3
    invoke-virtual {v6, v3}, Landroidx/appcompat/widget/Toolbar;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 707
    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    if-nez v6, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v5

    :cond_4
    iget-boolean v4, p0, Lcom/moran/reader/ReaderActivity;->menuVisible:Z

    const/4 v7, 0x0

    if-eqz v4, :cond_5

    move v4, v1

    goto :goto_1

    :cond_5
    move v4, v7

    :goto_1
    invoke-virtual {v6, v7, v4, v7, v7}, Landroidx/appcompat/widget/Toolbar;->setPadding(IIII)V

    .line 708
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->bottomBar:Landroid/view/View;

    if-nez v4, :cond_6

    const-string v4, "bottomBar"

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_6
    move-object v5, v4

    :goto_2
    iget-boolean v4, p0, Lcom/moran/reader/ReaderActivity;->menuVisible:Z

    if-eqz v4, :cond_7

    move v4, v2

    goto :goto_3

    :cond_7
    move v4, v7

    :goto_3
    invoke-virtual {v5, v7, v7, v7, v4}, Landroid/view/View;->setPadding(IIII)V

    .line 709
    return-void
.end method

.method private final bgColorInt()I
    .locals 3

    .line 357
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$bgColorInt_u24lambda_u2412":Lcom/moran/reader/ReaderActivity;
    const/4 v1, 0x0

    .line 357
    .local v1, "$i$a$-runCatching-ReaderActivity$bgColorInt$1":I
    iget-object v2, v0, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/moran/reader/V2ReaderFix;->resolveBackground(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .end local v0    # "$this$bgColorInt_u24lambda_u2412":Lcom/moran/reader/ReaderActivity;
    .end local v1    # "$i$a$-runCatching-ReaderActivity$bgColorInt$1":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method

.method private final buildChapterLayout()V
    .locals 8

    .line 492
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    iget v1, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-static {v0, v1}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moran/reader/ReaderActivity$Chap;

    if-nez v0, :cond_0

    return-void

    .line 493
    .local v0, "ch":Lcom/moran/reader/ReaderActivity$Chap;
    :cond_0
    invoke-virtual {v0}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lcom/moran/reader/ReaderActivity;->buildSpannable(Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v1

    check-cast v1, Ljava/lang/CharSequence;

    invoke-direct {p0, v1}, Lcom/moran/reader/ReaderActivity;->makeLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;

    move-result-object v1

    .line 494
    .local v1, "l":Landroid/text/StaticLayout;
    iput-object v1, p0, Lcom/moran/reader/ReaderActivity;->layout:Landroid/text/StaticLayout;

    .line 495
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    const/4 v3, 0x0

    const-string v4, "pageView"

    if-nez v2, :cond_1

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_1
    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$PageView;->getHeight()I

    move-result v2

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginTopPx()I

    move-result v5

    sub-int/2addr v2, v5

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginBottomPx()I

    move-result v5

    sub-int/2addr v2, v5

    invoke-direct {p0, v1, v2}, Lcom/moran/reader/ReaderActivity;->paginate(Landroid/text/StaticLayout;I)[I

    move-result-object v2

    iput-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    .line 496
    iget v2, p0, Lcom/moran/reader/ReaderActivity;->page:I

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    invoke-static {v5}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v5

    if-le v2, v5, :cond_2

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    invoke-static {v2}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v2

    iput v2, p0, Lcom/moran/reader/ReaderActivity;->page:I

    .line 497
    :cond_2
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v2, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_3
    invoke-virtual {v2, v1}, Lcom/moran/reader/ReaderActivity$PageView;->setLayout(Landroid/text/StaticLayout;)V

    .line 498
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v2, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_4
    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    iget v6, p0, Lcom/moran/reader/ReaderActivity;->page:I

    if-ltz v6, :cond_5

    invoke-static {v5}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v7

    if-gt v6, v7, :cond_5

    aget v5, v5, v6

    goto :goto_0

    .line 1197
    :cond_5
    move v5, v6

    .local v5, "it":I
    const/4 v6, 0x0

    .line 498
    .local v6, "$i$a$-getOrElse-ReaderActivity$buildChapterLayout$1":I
    nop

    .end local v5    # "it":I
    .end local v6    # "$i$a$-getOrElse-ReaderActivity$buildChapterLayout$1":I
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v2, v5}, Lcom/moran/reader/ReaderActivity$PageView;->setStartLine(I)V

    .line 499
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v2, :cond_6

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_6
    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    iget v6, p0, Lcom/moran/reader/ReaderActivity;->page:I

    add-int/lit8 v6, v6, 0x1

    if-ltz v6, :cond_7

    invoke-static {v5}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v7

    if-gt v6, v7, :cond_7

    aget v5, v5, v6

    goto :goto_1

    .line 1197
    :cond_7
    move v5, v6

    .restart local v5    # "it":I
    const/4 v6, 0x0

    .line 499
    .local v6, "$i$a$-getOrElse-ReaderActivity$buildChapterLayout$2":I
    invoke-virtual {v1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v5

    .end local v5    # "it":I
    .end local v6    # "$i$a$-getOrElse-ReaderActivity$buildChapterLayout$2":I
    :goto_1
    invoke-virtual {v2, v5}, Lcom/moran/reader/ReaderActivity$PageView;->setEndLine(I)V

    .line 500
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v2, :cond_8

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_8
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->bgColorInt()I

    move-result v5

    invoke-virtual {v2, v5}, Lcom/moran/reader/ReaderActivity$PageView;->setBackgroundColor(I)V

    .line 501
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v2, :cond_9

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_9
    move-object v3, v2

    :goto_2
    invoke-virtual {v3}, Lcom/moran/reader/ReaderActivity$PageView;->invalidate()V

    .line 502
    return-void
.end method

.method private final buildScrollContent(F)V
    .locals 5
    .param p1, "frac"    # F

    .line 534
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    const-string v2, "scrollList"

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    new-instance v3, Landroidx/recyclerview/widget/LinearLayoutManager;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 535
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_1

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_1
    new-instance v3, Lcom/moran/reader/ReaderActivity$ScrollAdapter;

    invoke-direct {v3, p0}, Lcom/moran/reader/ReaderActivity$ScrollAdapter;-><init>(Lcom/moran/reader/ReaderActivity;)V

    check-cast v3, Landroidx/recyclerview/widget/RecyclerView$Adapter;

    invoke-virtual {v0, v3}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 536
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v1, v0

    :goto_0
    new-instance v0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p1}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda11;-><init>(Lcom/moran/reader/ReaderActivity;F)V

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    .line 549
    return-void
.end method

.method private static final buildScrollContent$lambda$30(Lcom/moran/reader/ReaderActivity;F)V
    .locals 5
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$frac"    # F

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 537
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    const-string v1, "scrollList"

    const/4 v2, 0x0

    if-nez v0, :cond_0

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v3, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v3, :cond_1

    check-cast v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    if-nez v0, :cond_2

    return-void

    .line 538
    .local v0, "lm":Landroidx/recyclerview/widget/LinearLayoutManager;
    :cond_2
    iget v3, p0, Lcom/moran/reader/ReaderActivity;->index:I

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    .line 539
    const/4 v3, 0x0

    cmpl-float v3, p1, v3

    if-lez v3, :cond_4

    .line 540
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v3, :cond_3

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object v2, v3

    :goto_1
    new-instance v1, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda12;

    invoke-direct {v1, v0, p0, p1}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda12;-><init>(Landroidx/recyclerview/widget/LinearLayoutManager;Lcom/moran/reader/ReaderActivity;F)V

    invoke-virtual {v2, v1}, Landroidx/recyclerview/widget/RecyclerView;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 546
    :cond_4
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    .line 548
    :goto_2
    return-void
.end method

.method private static final buildScrollContent$lambda$30$lambda$29(Landroidx/recyclerview/widget/LinearLayoutManager;Lcom/moran/reader/ReaderActivity;F)V
    .locals 4
    .param p0, "$lm"    # Landroidx/recyclerview/widget/LinearLayoutManager;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "$frac"    # F

    const-string v0, "$lm"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 541
    iget v0, p1, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-virtual {p0, v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v0

    .line 542
    .local v0, "v":Landroid/view/View;
    if-eqz v0, :cond_1

    iget-object v1, p1, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v1, :cond_0

    const-string v1, "scrollList"

    invoke-static {v1}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v1, 0x0

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    float-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Landroidx/recyclerview/widget/RecyclerView;->scrollBy(II)V

    .line 543
    :cond_1
    invoke-direct {p1}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    .line 544
    return-void
.end method

.method private final buildSpannable(Ljava/lang/String;)Landroid/text/SpannableString;
    .locals 24
    .param p1, "text"    # Ljava/lang/String;

    .line 413
    move-object/from16 v1, p0

    new-instance v0, Landroid/text/SpannableString;

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-direct {v0, v2}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    move-object v2, v0

    .line 414
    .local v2, "ss":Landroid/text/SpannableString;
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-nez v0, :cond_0

    move v0, v4

    goto :goto_0

    :cond_0
    move v0, v3

    :goto_0
    if-eqz v0, :cond_1

    return-object v2

    .line 415
    :cond_1
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v5, v0, [I

    .line 416
    .local v5, "colors":[I
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v6, v0, [Z

    .line 418
    .local v6, "bolds":[Z
    iget-boolean v0, v1, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    const/4 v7, 0x2

    const/high16 v8, -0x1000000

    const/4 v9, 0x0

    if-eqz v0, :cond_7

    .line 419
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$buildSpannable_u24lambda_u2417":Lcom/moran/reader/ReaderActivity;
    const/4 v10, 0x0

    .line 419
    .local v10, "$i$a$-runCatching-ReaderActivity$buildSpannable$qc$1":I
    iget-object v11, v0, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    .end local v0    # "$this$buildSpannable_u24lambda_u2417":Lcom/moran/reader/ReaderActivity;
    .end local v10    # "$i$a$-runCatching-ReaderActivity$buildSpannable$qc$1":I
    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2

    move-object v0, v10

    :cond_2
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 420
    .local v0, "qc":I
    new-instance v10, Lkotlin/text/Regex;

    const-string v11, "[\u201c\"]([^\u201d\"]{1,300})[\u201d\"]"

    invoke-direct {v10, v11}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    move-object/from16 v11, p1

    check-cast v11, Ljava/lang/CharSequence;

    invoke-static {v10, v11, v3, v7, v9}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v10

    .local v10, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/4 v11, 0x0

    .line 1206
    .local v11, "$i$f$forEach":I
    invoke-interface {v10}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_2
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lkotlin/text/MatchResult;

    .local v14, "m":Lkotlin/text/MatchResult;
    const/4 v15, 0x0

    .line 421
    .local v15, "$i$a$-forEach-ReaderActivity$buildSpannable$1":I
    invoke-interface {v14}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v3

    .local v3, "i":I
    invoke-virtual/range {v16 .. v16}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v7

    if-gt v3, v7, :cond_5

    :goto_3
    if-ltz v3, :cond_3

    array-length v9, v5

    if-ge v3, v9, :cond_3

    move v9, v4

    goto :goto_4

    :cond_3
    const/4 v9, 0x0

    :goto_4
    if-eqz v9, :cond_4

    aput v0, v5, v3

    :cond_4
    if-eq v3, v7, :cond_5

    add-int/lit8 v3, v3, 0x1

    const/4 v9, 0x0

    goto :goto_3

    .line 422
    .end local v3    # "i":I
    :cond_5
    nop

    .line 1206
    .end local v14    # "m":Lkotlin/text/MatchResult;
    .end local v15    # "$i$a$-forEach-ReaderActivity$buildSpannable$1":I
    const/4 v3, 0x0

    const/4 v7, 0x2

    const/4 v9, 0x0

    .end local v13    # "element$iv":Ljava/lang/Object;
    goto :goto_2

    .line 1207
    :cond_6
    nop

    .line 424
    .end local v0    # "qc":I
    .end local v10    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v11    # "$i$f$forEach":I
    :cond_7
    iget-object v0, v1, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_8
    const/4 v0, 0x0

    :goto_5
    move-object v3, v0

    .line 425
    .local v3, "bid":Ljava/lang/String;
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v7, v1

    check-cast v7, Landroid/content/Context;

    invoke-virtual {v0, v7}, Lcom/moran/reader/Store;->loadRules(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .line 426
    nop

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1208
    .local v7, "$i$f$filter":I
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    check-cast v9, Ljava/util/Collection;

    .local v9, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v0

    .local v10, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1209
    .local v11, "$i$f$filterTo":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_c

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/moran/reader/Rule;

    .local v14, "it":Lcom/moran/reader/Rule;
    const/4 v15, 0x0

    .line 426
    .local v15, "$i$a$-filter-ReaderActivity$buildSpannable$2":I
    invoke-virtual {v14}, Lcom/moran/reader/Rule;->getEnabled()Z

    move-result v19

    if-eqz v19, :cond_a

    invoke-virtual {v14}, Lcom/moran/reader/Rule;->getPattern()Ljava/lang/String;

    move-result-object v19

    check-cast v19, Ljava/lang/CharSequence;

    invoke-static/range {v19 .. v19}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v19

    xor-int/lit8 v19, v19, 0x1

    if-eqz v19, :cond_a

    invoke-virtual {v14}, Lcom/moran/reader/Rule;->getBookId()Ljava/lang/String;

    move-result-object v19

    if-eqz v19, :cond_9

    invoke-virtual {v14}, Lcom/moran/reader/Rule;->getBookId()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_a

    :cond_9
    const/4 v4, 0x1

    goto :goto_7

    :cond_a
    const/4 v4, 0x0

    .line 1209
    .end local v14    # "it":Lcom/moran/reader/Rule;
    .end local v15    # "$i$a$-filter-ReaderActivity$buildSpannable$2":I
    :goto_7
    if-eqz v4, :cond_b

    invoke-interface {v9, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_b
    const/4 v4, 0x1

    goto :goto_6

    .line 1210
    .end local v13    # "element$iv$iv":Ljava/lang/Object;
    :cond_c
    nop

    .end local v9    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$filterTo":I
    move-object v4, v9

    check-cast v4, Ljava/util/List;

    .line 1208
    nop

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$filter":I
    check-cast v4, Ljava/lang/Iterable;

    .line 427
    nop

    .local v4, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v7, 0x0

    .line 1211
    .local v7, "$i$f$forEach":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_8
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .local v10, "element$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/moran/reader/Rule;

    .local v11, "r":Lcom/moran/reader/Rule;
    const/4 v12, 0x0

    .line 428
    .local v12, "$i$a$-forEach-ReaderActivity$buildSpannable$3":I
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$buildSpannable_u24lambda_u2423_u24lambda_u2420":Lcom/moran/reader/ReaderActivity;
    const/4 v13, 0x0

    .line 428
    .local v13, "$i$a$-runCatching-ReaderActivity$buildSpannable$3$re$1":I
    new-instance v14, Lkotlin/text/Regex;

    invoke-virtual {v11}, Lcom/moran/reader/Rule;->getPattern()Ljava/lang/String;

    move-result-object v15

    invoke-direct {v14, v15}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    .end local v0    # "$this$buildSpannable_u24lambda_u2423_u24lambda_u2420":Lcom/moran/reader/ReaderActivity;
    .end local v13    # "$i$a$-runCatching-ReaderActivity$buildSpannable$3$re$1":I
    invoke-static {v14}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v0

    sget-object v13, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_9
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_d

    const/4 v0, 0x0

    :cond_d
    check-cast v0, Lkotlin/text/Regex;

    if-nez v0, :cond_e

    goto/16 :goto_e

    :cond_e
    move-object v13, v0

    .line 429
    .local v13, "re":Lkotlin/text/Regex;
    :try_start_2
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$buildSpannable_u24lambda_u2423_u24lambda_u2421":Lcom/moran/reader/ReaderActivity;
    const/4 v14, 0x0

    .line 429
    .local v14, "$i$a$-runCatching-ReaderActivity$buildSpannable$3$c$1":I
    invoke-virtual {v11}, Lcom/moran/reader/Rule;->getColor()Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v15

    .end local v0    # "$this$buildSpannable_u24lambda_u2423_u24lambda_u2421":Lcom/moran/reader/ReaderActivity;
    .end local v14    # "$i$a$-runCatching-ReaderActivity$buildSpannable$3$c$1":I
    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_a

    :catchall_2
    move-exception v0

    sget-object v14, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_a
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_f

    move-object v0, v14

    :cond_f
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 430
    .local v0, "c":I
    move-object/from16 v14, p1

    check-cast v14, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v8, 0x0

    const/4 v15, 0x2

    invoke-static {v13, v14, v1, v15, v8}, Lkotlin/text/Regex;->findAll$default(Lkotlin/text/Regex;Ljava/lang/CharSequence;IILjava/lang/Object;)Lkotlin/sequences/Sequence;

    move-result-object v14

    .local v14, "$this$forEach$iv":Lkotlin/sequences/Sequence;
    const/16 v17, 0x0

    .line 1212
    .local v17, "$i$f$forEach":I
    invoke-interface {v14}, Lkotlin/sequences/Sequence;->iterator()Ljava/util/Iterator;

    move-result-object v18

    :goto_b
    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    if-eqz v20, :cond_13

    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    .local v20, "element$iv":Ljava/lang/Object;
    move-object/from16 v21, v20

    check-cast v21, Lkotlin/text/MatchResult;

    .local v21, "m":Lkotlin/text/MatchResult;
    const/16 v22, 0x0

    .line 431
    .local v22, "$i$a$-forEach-ReaderActivity$buildSpannable$3$1":I
    invoke-interface/range {v21 .. v21}, Lkotlin/text/MatchResult;->getRange()Lkotlin/ranges/IntRange;

    move-result-object v23

    invoke-virtual/range {v23 .. v23}, Lkotlin/ranges/IntRange;->getFirst()I

    move-result v1

    .local v1, "i":I
    invoke-virtual/range {v23 .. v23}, Lkotlin/ranges/IntRange;->getLast()I

    move-result v8

    if-gt v1, v8, :cond_12

    .line 432
    :goto_c
    if-ltz v1, :cond_10

    array-length v15, v5

    if-ge v1, v15, :cond_10

    const/4 v15, 0x1

    goto :goto_d

    :cond_10
    const/4 v15, 0x0

    :goto_d
    if-eqz v15, :cond_11

    .line 433
    aput v0, v5, v1

    .line 434
    invoke-virtual {v11}, Lcom/moran/reader/Rule;->getBold()Z

    move-result v15

    if-eqz v15, :cond_11

    const/4 v15, 0x1

    aput-boolean v15, v6, v1

    .line 431
    :cond_11
    if-eq v1, v8, :cond_12

    add-int/lit8 v1, v1, 0x1

    const/4 v15, 0x2

    goto :goto_c

    .line 437
    .end local v1    # "i":I
    :cond_12
    nop

    .line 1212
    .end local v21    # "m":Lkotlin/text/MatchResult;
    .end local v22    # "$i$a$-forEach-ReaderActivity$buildSpannable$3$1":I
    const/4 v1, 0x0

    const/4 v8, 0x0

    const/4 v15, 0x2

    .end local v20    # "element$iv":Ljava/lang/Object;
    goto :goto_b

    .line 1213
    :cond_13
    nop

    .line 438
    .end local v14    # "$this$forEach$iv":Lkotlin/sequences/Sequence;
    .end local v17    # "$i$f$forEach":I
    nop

    .line 1211
    .end local v0    # "c":I
    .end local v11    # "r":Lcom/moran/reader/Rule;
    .end local v12    # "$i$a$-forEach-ReaderActivity$buildSpannable$3":I
    .end local v13    # "re":Lkotlin/text/Regex;
    :goto_e
    const/high16 v8, -0x1000000

    move-object/from16 v1, p0

    .end local v10    # "element$iv":Ljava/lang/Object;
    goto/16 :goto_8

    .line 1214
    :cond_14
    nop

    .line 440
    .end local v4    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v7    # "$i$f$forEach":I
    const/4 v0, 0x0

    .line 441
    .local v0, "i":I
    :goto_f
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v4, 0x21

    if-ge v0, v1, :cond_17

    .line 442
    aget v1, v5, v0

    .line 443
    .local v1, "c":I
    move v7, v0

    .line 444
    .local v7, "j":I
    :goto_10
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_15

    aget v8, v5, v7

    if-ne v8, v1, :cond_15

    add-int/lit8 v7, v7, 0x1

    goto :goto_10

    .line 445
    :cond_15
    if-eqz v1, :cond_16

    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v8, v1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v2, v8, v0, v7, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 446
    :cond_16
    move v0, v7

    .end local v1    # "c":I
    .end local v7    # "j":I
    goto :goto_f

    .line 448
    :cond_17
    const/4 v0, 0x0

    .line 449
    :goto_11
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1a

    .line 450
    aget-boolean v1, v6, v0

    .line 451
    .local v1, "b":Z
    move v7, v0

    .line 452
    .restart local v7    # "j":I
    :goto_12
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v7, v8, :cond_18

    aget-boolean v8, v6, v7

    if-ne v8, v1, :cond_18

    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    .line 453
    :cond_18
    if-eqz v1, :cond_19

    new-instance v8, Landroid/text/style/StyleSpan;

    const/4 v9, 0x1

    invoke-direct {v8, v9}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v2, v8, v0, v7, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_13

    :cond_19
    const/4 v9, 0x1

    .line 454
    :goto_13
    move v0, v7

    .end local v1    # "b":Z
    .end local v7    # "j":I
    goto :goto_11

    .line 456
    :cond_1a
    return-object v2
.end method

.method private final cancelLongPress()V
    .locals 3

    .line 272
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 1197
    .local v0, "it":Ljava/lang/Runnable;
    const/4 v1, 0x0

    .line 272
    .local v1, "$i$a$-let-ReaderActivity$cancelLongPress$1":I
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->longPressHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 273
    .end local v0    # "it":Ljava/lang/Runnable;
    .end local v1    # "$i$a$-let-ReaderActivity$cancelLongPress$1":I
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    .line 274
    return-void
.end method

.method private final chooseFavorite(Ljava/lang/String;)V
    .locals 4
    .param p1, "text"    # Ljava/lang/String;

    .line 1044
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1045
    const-string v1, "\u6536\u85cf"

    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1046
    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const/4 v1, 0x1

    const-string v3, "\u6536\u85cf\u5e76\u70b9\u8bc4"

    aput-object v3, v2, v1

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v1, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0, p1}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda10;-><init>(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v0

    .line 1049
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 1050
    return-void
.end method

.method private static final chooseFavorite$lambda$66(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$text"    # Ljava/lang/String;
    .param p3, "which"    # I

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$text"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1047
    if-nez p3, :cond_0

    const-string p2, ""

    invoke-direct {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->saveFavorite(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->noteDialog(Ljava/lang/String;)V

    .line 1048
    :goto_0
    return-void
.end method

.method private final copyText(Ljava/lang/String;)V
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 1039
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lcom/moran/reader/ReaderActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.content.ClipboardManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/ClipboardManager;

    .line 1040
    .local v0, "cm":Landroid/content/ClipboardManager;
    const-string v1, "\u5f69\u9605"

    check-cast v1, Ljava/lang/CharSequence;

    move-object v2, p1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v1, v2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1041
    return-void
.end method

.method private final countPages(Landroid/text/StaticLayout;I)I
    .locals 5
    .param p1, "l"    # Landroid/text/StaticLayout;
    .param p2, "height"    # I

    .line 658
    const/4 v0, 0x0

    .line 659
    .local v0, "line":I
    const/4 v1, 0x0

    .line 660
    .local v1, "pages":I
    :goto_0
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 661
    add-int/lit8 v1, v1, 0x1

    .line 662
    invoke-virtual {p1, v0}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v2

    .line 663
    .local v2, "top":I
    move v3, v0

    .line 664
    .local v3, "end":I
    :goto_1
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    invoke-virtual {p1, v3}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v4

    sub-int/2addr v4, v2

    if-gt v4, p2, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 665
    :cond_0
    if-ne v3, v0, :cond_1

    add-int/lit8 v3, v0, 0x1

    .line 666
    :cond_1
    move v0, v3

    .end local v2    # "top":I
    .end local v3    # "end":I
    goto :goto_0

    .line 668
    :cond_2
    if-nez v1, :cond_3

    const/4 v2, 0x1

    goto :goto_2

    :cond_3
    move v2, v1

    :goto_2
    return v2
.end method

.method private final currentFrac()F
    .locals 3

    .line 600
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->scrollFrac()F

    move-result v0

    return v0

    .line 601
    :cond_0
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    array-length v0, v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    const/4 v0, 0x0

    return v0

    .line 602
    :cond_1
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    int-to-float v0, v0

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    array-length v2, v2

    sub-int/2addr v2, v1

    int-to-float v1, v2

    div-float/2addr v0, v1

    return v0
.end method

.method private final fgColorInt()I
    .locals 7

    .line 351
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, p0

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$fgColorInt_u24lambda_u2411":Lcom/moran/reader/ReaderActivity;
    const/4 v1, 0x0

    .line 351
    .local v1, "$i$a$-runCatching-ReaderActivity$fgColorInt$c$1":I
    iget-object v2, v0, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/moran/reader/V2ReaderFix;->resolveBackground(Landroid/content/Context;Ljava/lang/String;)I

    move-result v2

    .end local v0    # "$this$fgColorInt_u24lambda_u2411":Lcom/moran/reader/ReaderActivity;
    .end local v1    # "$i$a$-runCatching-ReaderActivity$fgColorInt$c$1":I
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    const/4 v1, -0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v0, v1

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    .line 352
    .local v0, "c":I
    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-double v1, v1

    const-wide v3, 0x3fd322d0e5604189L    # 0.299

    mul-double/2addr v1, v3

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3fe2c8b439581062L    # 0.587

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v3

    int-to-double v3, v3

    const-wide v5, 0x3fbd2f1a9fbe76c9L    # 0.114

    mul-double/2addr v3, v5

    add-double/2addr v1, v3

    const-wide v3, 0x406fe00000000000L    # 255.0

    div-double/2addr v1, v3

    .line 353
    .local v1, "lum":D
    const-wide/high16 v3, 0x3fe0000000000000L    # 0.5

    cmpg-double v3, v1, v3

    if-gez v3, :cond_1

    const-string v3, "#F3EBDD"

    goto :goto_1

    :cond_1
    const-string v3, "#2C2620"

    :goto_1
    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    return v3
.end method

.method private final fillPalette(Landroid/widget/LinearLayout;)V
    .locals 18
    .param p1, "container"    # Landroid/widget/LinearLayout;

    .line 856
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 857
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v2, v0, Landroid/util/DisplayMetrics;->density:F

    .line 858
    .local v2, "d":F
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    move-object v3, v0

    .line 859
    .local v3, "rnd":Ljava/util/Random;
    const/4 v4, 0x0

    move v5, v4

    :goto_0
    const/4 v0, 0x5

    if-ge v5, v0, :cond_1

    move v6, v5

    .local v6, "it":I
    const/4 v7, 0x0

    .line 860
    .local v7, "$i$a$-repeat-ReaderActivity$fillPalette$1":I
    const/16 v0, 0x168

    invoke-virtual {v3, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    int-to-float v8, v0

    .line 861
    .local v8, "h":F
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v9, 0x3eb33333    # 0.35f

    mul-float/2addr v0, v9

    const v9, 0x3f0ccccd    # 0.55f

    add-float v10, v0, v9

    .line 862
    .local v10, "sat":F
    invoke-virtual {v3}, Ljava/util/Random;->nextFloat()F

    move-result v0

    const v11, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v11

    add-float/2addr v9, v0

    .line 863
    .local v9, "v":F
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    const/4 v11, 0x3

    new-array v11, v11, [F

    aput v8, v11, v4

    const/4 v12, 0x1

    aput v10, v11, v12

    const/4 v13, 0x2

    aput v9, v11, v13

    invoke-static {v11}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v11

    const v13, 0xffffff

    and-int/2addr v11, v13

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    filled-new-array {v11}, [Ljava/lang/Object;

    move-result-object v11

    invoke-static {v11, v12}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v11

    const-string v12, "#%06X"

    invoke-static {v0, v12, v11}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v11, "format(...)"

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v11, v0

    .line 864
    .local v11, "hex":Ljava/lang/String;
    new-instance v0, Landroid/widget/LinearLayout;

    move-object v12, v1

    check-cast v12, Landroid/content/Context;

    invoke-direct {v0, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v12, v0

    .local v12, "$this$fillPalette_u24lambda_u2451_u24lambda_u2446":Landroid/widget/LinearLayout;
    const/4 v13, 0x0

    .line 865
    .local v13, "$i$a$-apply-ReaderActivity$fillPalette$1$row$1":I
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 866
    const/16 v14, 0x10

    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 867
    const/4 v14, 0x6

    int-to-float v14, v14

    mul-float v15, v14, v2

    float-to-int v15, v15

    mul-float/2addr v14, v2

    float-to-int v14, v14

    invoke-virtual {v12, v4, v15, v4, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 868
    nop

    .line 864
    .end local v12    # "$this$fillPalette_u24lambda_u2451_u24lambda_u2446":Landroid/widget/LinearLayout;
    .end local v13    # "$i$a$-apply-ReaderActivity$fillPalette$1$row$1":I
    nop

    .line 869
    .local v12, "row":Landroid/widget/LinearLayout;
    new-instance v13, Landroid/view/View;

    move-object v0, v1

    check-cast v0, Landroid/content/Context;

    invoke-direct {v13, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    move-object v14, v13

    .local v14, "$this$fillPalette_u24lambda_u2451_u24lambda_u2448":Landroid/view/View;
    const/4 v15, 0x0

    .line 870
    .local v15, "$i$a$-apply-ReaderActivity$fillPalette$1$sw$1":I
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v14

    .line 1197
    .local v0, "$this$fillPalette_u24lambda_u2451_u24lambda_u2448_u24lambda_u2447":Landroid/view/View;
    const/16 v16, 0x0

    .line 870
    .local v16, "$i$a$-runCatching-ReaderActivity$fillPalette$1$sw$1$1":I
    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v17

    .end local v0    # "$this$fillPalette_u24lambda_u2451_u24lambda_u2448_u24lambda_u2447":Landroid/view/View;
    .end local v16    # "$i$a$-runCatching-ReaderActivity$fillPalette$1$sw$1$1":I
    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v16, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    const/high16 v16, -0x1000000

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_0

    move-object/from16 v0, v16

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 871
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x22

    int-to-float v4, v4

    move-object/from16 v17, v3

    .end local v3    # "rnd":Ljava/util/Random;
    .local v17, "rnd":Ljava/util/Random;
    mul-float v3, v4, v2

    float-to-int v3, v3

    mul-float/2addr v4, v2

    float-to-int v4, v4

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v14, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 872
    nop

    .line 869
    .end local v14    # "$this$fillPalette_u24lambda_u2451_u24lambda_u2448":Landroid/view/View;
    .end local v15    # "$i$a$-apply-ReaderActivity$fillPalette$1$sw$1":I
    move-object v0, v13

    .line 873
    .local v0, "sw":Landroid/view/View;
    new-instance v3, Landroid/widget/TextView;

    move-object v4, v1

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v4, v3

    .local v4, "$this$fillPalette_u24lambda_u2451_u24lambda_u2449":Landroid/widget/TextView;
    const/4 v13, 0x0

    .line 874
    .local v13, "$i$a$-apply-ReaderActivity$fillPalette$1$tv$1":I
    move-object v14, v11

    check-cast v14, Ljava/lang/CharSequence;

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 875
    const/high16 v14, 0x41700000    # 15.0f

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setTextSize(F)V

    .line 876
    const/16 v14, 0xc

    int-to-float v14, v14

    mul-float/2addr v14, v2

    float-to-int v14, v14

    const/4 v15, 0x0

    invoke-virtual {v4, v14, v15, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 877
    nop

    .line 873
    .end local v4    # "$this$fillPalette_u24lambda_u2451_u24lambda_u2449":Landroid/widget/TextView;
    .end local v13    # "$i$a$-apply-ReaderActivity$fillPalette$1$tv$1":I
    nop

    .line 878
    .local v3, "tv":Landroid/widget/TextView;
    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 879
    move-object v4, v3

    check-cast v4, Landroid/view/View;

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 880
    new-instance v4, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda13;

    invoke-direct {v4, v1, v11}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda13;-><init>(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 881
    move-object v4, v12

    check-cast v4, Landroid/view/View;

    move-object/from16 v13, p1

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 882
    nop

    .line 859
    .end local v0    # "sw":Landroid/view/View;
    .end local v3    # "tv":Landroid/widget/TextView;
    .end local v6    # "it":I
    .end local v7    # "$i$a$-repeat-ReaderActivity$fillPalette$1":I
    .end local v8    # "h":F
    .end local v9    # "v":F
    .end local v10    # "sat":F
    .end local v11    # "hex":Ljava/lang/String;
    .end local v12    # "row":Landroid/widget/LinearLayout;
    add-int/lit8 v5, v5, 0x1

    move v4, v15

    move-object/from16 v3, v17

    goto/16 :goto_0

    .line 883
    .end local v17    # "rnd":Ljava/util/Random;
    .local v3, "rnd":Ljava/util/Random;
    :cond_1
    return-void
.end method

.method private static final fillPalette$lambda$51$lambda$50(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/view/View;)V
    .locals 2
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$hex"    # Ljava/lang/String;
    .param p2, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$hex"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 880
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->copyText(Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u5df2\u590d\u5236 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private final getMarginBottomPx()I
    .locals 2

    .line 102
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private final getMarginPx()I
    .locals 2

    .line 100
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->marginDp:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private final getMarginTopPx()I
    .locals 2

    .line 101
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method private final htmlToText(Ljava/lang/String;)Ljava/lang/String;
    .locals 17
    .param p1, "html"    # Ljava/lang/String;

    .line 401
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "(?is)<(script|style)[^>]*>.*?</\\1>"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, ""

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 402
    .local v0, "s":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "(?i)<br\\s*/?>"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v4, "\n"

    invoke-virtual {v3, v1, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 403
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "(?i)</p>"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v4, "\n\n"

    invoke-virtual {v3, v1, v4}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 404
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    new-instance v3, Lkotlin/text/Regex;

    const-string v4, "(?s)<[^>]+>"

    invoke-direct {v3, v4}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 406
    nop

    .line 405
    const/4 v9, 0x4

    const/4 v10, 0x0

    const-string v6, "&nbsp;"

    const-string v7, " "

    const/4 v8, 0x0

    move-object v5, v0

    invoke-static/range {v5 .. v10}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    const/4 v15, 0x4

    const/16 v16, 0x0

    const-string v12, "&amp;"

    const-string v13, "&"

    const/4 v14, 0x0

    invoke-static/range {v11 .. v16}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const-string v2, "&lt;"

    const-string v3, "<"

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    .line 406
    const/4 v11, 0x4

    const/4 v12, 0x0

    const-string v8, "&gt;"

    const-string v9, ">"

    const/4 v10, 0x0

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "&quot;"

    const-string v3, "\""

    invoke-static/range {v1 .. v6}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "&#39;"

    const-string v9, "\'"

    invoke-static/range {v7 .. v12}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 405
    move-object v0, v1

    .line 407
    move-object/from16 v1, p0

    invoke-direct {v1, v0}, Lcom/moran/reader/ReaderActivity;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private final loadChapters(Lcom/moran/reader/Book;)Ljava/util/List;
    .locals 17
    .param p1, "b"    # Lcom/moran/reader/Book;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/moran/reader/Book;",
            ")",
            "Ljava/util/List<",
            "Lcom/moran/reader/ReaderActivity$Chap;",
            ">;"
        }
    .end annotation

    .line 384
    move-object/from16 v1, p0

    invoke-virtual/range {p1 .. p1}, Lcom/moran/reader/Book;->getType()Ljava/lang/String;

    move-result-object v0

    const-string v2, "epub"

    invoke-static {v0, v2}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const-string v2, ""

    const/16 v3, 0xa

    if-eqz v0, :cond_3

    .line 385
    sget-object v0, Lcom/moran/reader/EpubParser;->INSTANCE:Lcom/moran/reader/EpubParser;

    new-instance v4, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/moran/reader/Book;->getFile()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Lcom/moran/reader/EpubParser;->parse(Ljava/io/File;)Lcom/moran/reader/EpubParser$Epub;

    move-result-object v4

    .line 386
    .local v4, "epub":Lcom/moran/reader/EpubParser$Epub;
    if-nez v4, :cond_0

    invoke-static {}, Lkotlin/collections/CollectionsKt;->emptyList()Ljava/util/List;

    move-result-object v0

    goto/16 :goto_5

    .line 387
    :cond_0
    invoke-virtual {v4}, Lcom/moran/reader/EpubParser$Epub;->getChapters()Ljava/util/List;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Ljava/lang/Iterable;

    .local v5, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1198
    .local v6, "$i$f$map":I
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v5, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v0

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v7, v5

    .local v7, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v8, 0x0

    .line 1199
    .local v8, "$i$f$mapTo":I
    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_0
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    .line 1200
    .local v10, "item$iv$iv":Ljava/lang/Object;
    move-object v11, v10

    check-cast v11, Lcom/moran/reader/EpubParser$Chapter;

    .local v11, "c":Lcom/moran/reader/EpubParser$Chapter;
    const/4 v12, 0x0

    .line 388
    .local v12, "$i$a$-map-ReaderActivity$loadChapters$1":I
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$loadChapters_u24lambda_u2414_u24lambda_u2413":Lcom/moran/reader/ReaderActivity;
    const/4 v13, 0x0

    .line 388
    .local v13, "$i$a$-runCatching-ReaderActivity$loadChapters$1$raw$1":I
    invoke-virtual {v11}, Lcom/moran/reader/EpubParser$Chapter;->getFile()Ljava/io/File;

    move-result-object v14

    const/4 v15, 0x1

    move-object/from16 v16, v0

    .end local v0    # "$this$loadChapters_u24lambda_u2414_u24lambda_u2413":Lcom/moran/reader/ReaderActivity;
    .local v16, "$this$loadChapters_u24lambda_u2414_u24lambda_u2413":Lcom/moran/reader/ReaderActivity;
    const/4 v0, 0x0

    invoke-static {v14, v0, v15, v0}, Lkotlin/io/FilesKt;->readText$default(Ljava/io/File;Ljava/nio/charset/Charset;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .end local v13    # "$i$a$-runCatching-ReaderActivity$loadChapters$1$raw$1":I
    .end local v16    # "$this$loadChapters_u24lambda_u2414_u24lambda_u2413":Lcom/moran/reader/ReaderActivity;
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v13, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_1

    move-object v0, v2

    :cond_1
    check-cast v0, Ljava/lang/String;

    .line 389
    .local v0, "raw":Ljava/lang/String;
    new-instance v13, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v11}, Lcom/moran/reader/EpubParser$Chapter;->getTitle()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v1, v0}, Lcom/moran/reader/ReaderActivity;->htmlToText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v13, v14, v15}, Lcom/moran/reader/ReaderActivity$Chap;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1200
    .end local v0    # "raw":Ljava/lang/String;
    .end local v11    # "c":Lcom/moran/reader/EpubParser$Chapter;
    .end local v12    # "$i$a$-map-ReaderActivity$loadChapters$1":I
    invoke-interface {v3, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1201
    .end local v10    # "item$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v7    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v8    # "$i$f$mapTo":I
    move-object v0, v3

    check-cast v0, Ljava/util/List;

    .line 1198
    nop

    .end local v4    # "epub":Lcom/moran/reader/EpubParser$Epub;
    .end local v5    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$map":I
    goto/16 :goto_5

    .line 392
    :cond_3
    :try_start_1
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v1

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$loadChapters_u24lambda_u2415":Lcom/moran/reader/ReaderActivity;
    const/4 v4, 0x0

    .line 392
    .local v4, "$i$a$-runCatching-ReaderActivity$loadChapters$text$1":I
    sget-object v5, Lcom/moran/reader/TxtParser;->INSTANCE:Lcom/moran/reader/TxtParser;

    new-instance v6, Ljava/io/File;

    invoke-virtual/range {p1 .. p1}, Lcom/moran/reader/Book;->getFile()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lkotlin/io/FilesKt;->readBytes(Ljava/io/File;)[B

    move-result-object v6

    invoke-virtual {v5, v6}, Lcom/moran/reader/TxtParser;->decode([B)Ljava/lang/String;

    move-result-object v5

    .end local v0    # "$this$loadChapters_u24lambda_u2415":Lcom/moran/reader/ReaderActivity;
    .end local v4    # "$i$a$-runCatching-ReaderActivity$loadChapters$text$1":I
    invoke-static {v5}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    sget-object v4, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_3

    :cond_4
    move-object v2, v0

    :goto_3
    move-object v0, v2

    check-cast v0, Ljava/lang/String;

    .line 393
    .local v0, "text":Ljava/lang/String;
    sget-object v2, Lcom/moran/reader/TxtParser;->INSTANCE:Lcom/moran/reader/TxtParser;

    invoke-virtual {v2, v0}, Lcom/moran/reader/TxtParser;->split(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1202
    .local v4, "$i$f$map":I
    new-instance v5, Ljava/util/ArrayList;

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v5, v3}, Ljava/util/ArrayList;-><init>(I)V

    move-object v3, v5

    check-cast v3, Ljava/util/Collection;

    .restart local v3    # "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1203
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1204
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/moran/reader/TxtParser$Chapter;

    .local v9, "it":Lcom/moran/reader/TxtParser$Chapter;
    const/4 v10, 0x0

    .line 393
    .local v10, "$i$a$-map-ReaderActivity$loadChapters$2":I
    new-instance v11, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v9}, Lcom/moran/reader/TxtParser$Chapter;->getTitle()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9}, Lcom/moran/reader/TxtParser$Chapter;->getText()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v1, v13}, Lcom/moran/reader/ReaderActivity;->normalize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-direct {v11, v12, v13}, Lcom/moran/reader/ReaderActivity$Chap;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1204
    .end local v9    # "it":Lcom/moran/reader/TxtParser$Chapter;
    .end local v10    # "$i$a$-map-ReaderActivity$loadChapters$2":I
    invoke-interface {v3, v11}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1205
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    :cond_5
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 1202
    move-object v0, v3

    .line 384
    .end local v0    # "text":Ljava/lang/String;
    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$map":I
    :goto_5
    return-object v0
.end method

.method private final loadSettings(Ljava/lang/String;)V
    .locals 13
    .param p1, "bookId"    # Ljava/lang/String;

    .line 310
    const-string v0, "optString(...)"

    const/high16 v1, 0x41980000    # 19.0f

    iput v1, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    .line 311
    const v1, 0x3feccccd    # 1.85f

    iput v1, p0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    .line 312
    const/16 v1, 0x12

    iput v1, p0, Lcom/moran/reader/ReaderActivity;->marginDp:I

    .line 313
    iput v1, p0, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    .line 314
    iput v1, p0, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    .line 315
    const-string v2, "#FFFFFF"

    iput-object v2, p0, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    .line 316
    const-string v3, "page"

    iput-object v3, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    .line 317
    const/4 v4, 0x0

    iput-boolean v4, p0, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    .line 318
    const-string v5, "#0D47A1"

    iput-object v5, p0, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    .line 319
    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->sp:Landroid/content/SharedPreferences;

    const/4 v7, 0x0

    if-nez v6, :cond_0

    const-string v6, "sp"

    invoke-static {v6}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v6, v7

    :cond_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "cfg_"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1

    return-void

    .line 320
    .local v6, "raw":Ljava/lang/String;
    :cond_1
    :try_start_0
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v7, p0

    check-cast v7, Lcom/moran/reader/ReaderActivity;

    .local v7, "$this$loadSettings_u24lambda_u249":Lcom/moran/reader/ReaderActivity;
    const/4 v8, 0x0

    .line 321
    .local v8, "$i$a$-runCatching-ReaderActivity$loadSettings$1":I
    new-instance v9, Lorg/json/JSONObject;

    invoke-direct {v9, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 322
    .local v9, "o":Lorg/json/JSONObject;
    const-string v10, "fs"

    const-wide/high16 v11, 0x4033000000000000L    # 19.0

    invoke-virtual {v9, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    double-to-float v10, v10

    iput v10, v7, Lcom/moran/reader/ReaderActivity;->fontSize:F

    .line 323
    const-string v10, "lh"

    const-wide v11, 0x3ffd99999999999aL    # 1.85

    invoke-virtual {v9, v10, v11, v12}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v10

    double-to-float v10, v10

    iput v10, v7, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    .line 324
    const-string v10, "m"

    invoke-virtual {v9, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, v7, Lcom/moran/reader/ReaderActivity;->marginDp:I

    .line 325
    const-string v10, "mt"

    invoke-virtual {v9, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    iput v10, v7, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    .line 326
    const-string v10, "mb"

    invoke-virtual {v9, v10, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, v7, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    .line 327
    const-string v1, "bg"

    invoke-virtual {v9, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v7, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    .line 328
    const-string v1, "mode"

    invoke-virtual {v9, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v7, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    .line 329
    const-string v1, "qo"

    invoke-virtual {v9, v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, v7, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    .line 330
    const-string v1, "qc"

    invoke-virtual {v9, v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v1, v7, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    .line 331
    nop

    .end local v7    # "$this$loadSettings_u24lambda_u249":Lcom/moran/reader/ReaderActivity;
    .end local v8    # "$i$a$-runCatching-ReaderActivity$loadSettings$1":I
    .end local v9    # "o":Lorg/json/JSONObject;
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 320
    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    sget-object v1, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 332
    :goto_0
    return-void
.end method

.method private final longPressAt(FF)V
    .locals 0
    .param p1, "x"    # F
    .param p2, "y"    # F

    invoke-static {p0, p1, p2}, Lcom/moran/reader/V2Select;->onLongPress(Lcom/moran/reader/ReaderActivity;FF)V

    return-void
.end method

.method private final makeLayout(Ljava/lang/CharSequence;)Landroid/text/StaticLayout;
    .locals 8
    .param p1, "sp"    # Ljava/lang/CharSequence;

    .line 460
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v0, :cond_0

    const-string v0, "pageView"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Lcom/moran/reader/ReaderActivity$PageView;->getWidth()I

    move-result v0

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginPx()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    const/16 v1, 0x50

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v0

    .line 461
    .local v0, "w":I
    new-instance v1, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(I)V

    move-object v3, v1

    .local v3, "$this$makeLayout_u24lambda_u2424":Landroid/text/TextPaint;
    const/4 v4, 0x0

    .line 462
    .local v4, "$i$a$-apply-ReaderActivity$makeLayout$tp$1":I
    iget v5, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    invoke-direct {p0, v5}, Lcom/moran/reader/ReaderActivity;->spToPx(F)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 463
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->fgColorInt()I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    invoke-static {p0}, Lcom/moran/reader/FontStore;->getTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-static {v3, v5}, Lcom/moran/reader/FontStore;->applyTypeface(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V

    .line 464
    nop

    .line 461
    .end local v3    # "$this$makeLayout_u24lambda_u2424":Landroid/text/TextPaint;
    .end local v4    # "$i$a$-apply-ReaderActivity$makeLayout$tp$1":I
    nop

    .line 465
    .local v1, "tp":Landroid/text/TextPaint;
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x0

    invoke-static {p1, v4, v3, v1, v0}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v3

    .line 466
    iget v5, p0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v5, v6

    iget v7, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    invoke-direct {p0, v7}, Lcom/moran/reader/ReaderActivity;->spToPx(F)F

    move-result v7

    mul-float/2addr v5, v7

    invoke-virtual {v3, v5, v6}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v3

    .line 467
    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v3

    .line 468
    invoke-virtual {v3, v2}, Landroid/text/StaticLayout$Builder;->setBreakStrategy(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 469
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/text/StaticLayout$Builder;->setHyphenationFrequency(I)Landroid/text/StaticLayout$Builder;

    move-result-object v2

    .line 470
    invoke-virtual {v2}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v2

    const-string v3, "build(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 465
    return-object v2
.end method

.method private final manageBookmarks(Ljava/lang/String;)V
    .locals 14
    .param p1, "bookId"    # Ljava/lang/String;

    .line 1129
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/moran/reader/Store;->loadBookmarks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1237
    .local v1, "$i$f$filter":I
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1238
    .local v4, "$i$f$filterTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_0
    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .local v6, "element$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/moran/reader/Bookmark;

    .local v7, "it":Lcom/moran/reader/Bookmark;
    const/4 v8, 0x0

    .line 1129
    .local v8, "$i$a$-filter-ReaderActivity$manageBookmarks$all$1":I
    invoke-virtual {v7}, Lcom/moran/reader/Bookmark;->getBookId()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    .line 1238
    .end local v7    # "it":Lcom/moran/reader/Bookmark;
    .end local v8    # "$i$a$-filter-ReaderActivity$manageBookmarks$all$1":I
    if-eqz v7, :cond_0

    invoke-interface {v2, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1239
    .end local v6    # "element$iv$iv":Ljava/lang/Object;
    :cond_1
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$filterTo":I
    check-cast v2, Ljava/util/List;

    .line 1237
    nop

    .end local v0    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$filter":I
    check-cast v2, Ljava/lang/Iterable;

    .line 1130
    move-object v0, v2

    .local v0, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1240
    .local v1, "$i$f$sortedByDescending":I
    new-instance v2, Lcom/moran/reader/ReaderActivity$manageBookmarks$$inlined$sortedByDescending$1;

    invoke-direct {v2}, Lcom/moran/reader/ReaderActivity$manageBookmarks$$inlined$sortedByDescending$1;-><init>()V

    check-cast v2, Ljava/util/Comparator;

    invoke-static {v0, v2}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    .line 1130
    .end local v0    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$sortedByDescending":I
    nop

    .line 1129
    nop

    .line 1131
    .local v0, "all":Ljava/util/List;
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    .line 1132
    :cond_2
    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1241
    .local v2, "$i$f$map":I
    new-instance v3, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {v1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1242
    .local v5, "$i$f$mapTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_1
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1243
    .local v7, "item$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/moran/reader/Bookmark;

    .local v8, "it":Lcom/moran/reader/Bookmark;
    const/4 v9, 0x0

    .line 1132
    .local v9, "$i$a$-map-ReaderActivity$manageBookmarks$labels$1":I
    invoke-virtual {v8}, Lcom/moran/reader/Bookmark;->getChapterTitle()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8}, Lcom/moran/reader/Bookmark;->getText()Ljava/lang/String;

    move-result-object v11

    const/16 v12, 0x10

    invoke-static {v11, v12}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "\u5220\u9664 \u00b7 "

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v12, " \u00b7 "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 1243
    .end local v8    # "it":Lcom/moran/reader/Bookmark;
    .end local v9    # "$i$a$-map-ReaderActivity$manageBookmarks$labels$1":I
    invoke-interface {v3, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1244
    .end local v7    # "item$iv$iv":Ljava/lang/Object;
    :cond_3
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$mapTo":I
    check-cast v3, Ljava/util/List;

    .line 1241
    nop

    .end local v1    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$map":I
    check-cast v3, Ljava/util/Collection;

    .line 1132
    move-object v1, v3

    .local v1, "$this$toTypedArray$iv":Ljava/util/Collection;
    const/4 v2, 0x0

    .line 1245
    .local v2, "$i$f$toTypedArray":I
    nop

    .line 1246
    .local v3, "thisCollection$iv":Ljava/util/Collection;
    const/4 v4, 0x0

    new-array v4, v4, [Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    .line 1132
    .end local v1    # "$this$toTypedArray$iv":Ljava/util/Collection;
    .end local v2    # "$i$f$toTypedArray":I
    .end local v3    # "thisCollection$iv":Ljava/util/Collection;
    check-cast v1, [Ljava/lang/String;

    .line 1133
    .local v1, "labels":[Ljava/lang/String;
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-direct {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1134
    const-string v3, "\u5220\u9664\u4e66\u7b7e"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 1135
    move-object v3, v1

    check-cast v3, [Ljava/lang/CharSequence;

    new-instance v4, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda22;

    invoke-direct {v4, p0, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda22;-><init>(Lcom/moran/reader/ReaderActivity;Ljava/util/List;)V

    invoke-virtual {v2, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 1141
    const-string v3, "\u53d6\u6d88"

    check-cast v3, Ljava/lang/CharSequence;

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    .line 1142
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 1143
    return-void
.end method

.method private static final manageBookmarks$lambda$77(Lcom/moran/reader/ReaderActivity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 2
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$all"    # Ljava/util/List;
    .param p3, "which"    # I

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$all"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1136
    sget-object p2, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    invoke-virtual {p2, v0}, Lcom/moran/reader/Store;->loadBookmarks(Landroid/content/Context;)Ljava/util/List;

    move-result-object p2

    .line 1137
    .local p2, "list":Ljava/util/List;
    new-instance v0, Lcom/moran/reader/ReaderActivity$manageBookmarks$1$1;

    invoke-direct {v0, p1, p3}, Lcom/moran/reader/ReaderActivity$manageBookmarks$1$1;-><init>(Ljava/util/List;I)V

    check-cast v0, Lkotlin/jvm/functions/Function1;

    invoke-static {p2, v0}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 1138
    sget-object v0, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-virtual {v0, v1, p2}, Lcom/moran/reader/Store;->saveBookmarks(Landroid/content/Context;Ljava/util/List;)V

    .line 1139
    const-string v0, "\u5df2\u5220\u9664"

    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 1140
    return-void
.end method

.method private final normalize(Ljava/lang/String;)Ljava/lang/String;
    .locals 12
    .param p1, "s"    # Ljava/lang/String;

    .line 398
    const/4 v4, 0x4

    const/4 v5, 0x0

    const-string v1, "\r\n"

    const-string v2, "\n"

    const/4 v3, 0x0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const/4 v10, 0x4

    const/4 v11, 0x0

    const/16 v7, 0xd

    const/16 v8, 0xa

    const/4 v9, 0x0

    invoke-static/range {v6 .. v11}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;CCZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    new-instance v1, Lkotlin/text/Regex;

    const-string v2, "\n{3,}"

    invoke-direct {v1, v2}, Lkotlin/text/Regex;-><init>(Ljava/lang/String;)V

    const-string v2, "\n\n"

    invoke-virtual {v1, v0, v2}, Lkotlin/text/Regex;->replace(Ljava/lang/CharSequence;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private final normalizeHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 19
    .param p1, "s"    # Ljava/lang/String;

    .line 886
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 887
    .local v0, "t":Ljava/lang/String;
    move-object v1, v0

    check-cast v1, Ljava/lang/CharSequence;

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const/4 v4, 0x0

    if-eqz v1, :cond_1

    return-object v4

    .line 888
    :cond_1
    const/4 v1, 0x2

    const-string v5, "#"

    invoke-static {v0, v5, v3, v1, v4}, Lkotlin/text/StringsKt;->startsWith$default(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 889
    :cond_2
    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    const-string v6, "substring(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 890
    .local v1, "h":Ljava/lang/String;
    move-object v6, v1

    check-cast v6, Ljava/lang/CharSequence;

    .local v6, "$this$all$iv":Ljava/lang/CharSequence;
    const/4 v7, 0x0

    .line 1221
    .local v7, "$i$f$all":I
    move v8, v3

    :goto_1
    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v9

    if-ge v8, v9, :cond_7

    invoke-interface {v6, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    .local v9, "element$iv":C
    move v10, v9

    .local v10, "it":C
    const/4 v11, 0x0

    .line 890
    .local v11, "$i$a$-all-ReaderActivity$normalizeHex$ok$1":I
    invoke-static {v10}, Ljava/lang/Character;->isDigit(C)Z

    move-result v12

    if-nez v12, :cond_5

    invoke-static {v10}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v12

    const/16 v13, 0x61

    if-gt v13, v12, :cond_3

    const/16 v13, 0x67

    if-ge v12, v13, :cond_3

    move v12, v2

    goto :goto_2

    :cond_3
    move v12, v3

    :goto_2
    if-eqz v12, :cond_4

    goto :goto_3

    :cond_4
    move v10, v3

    goto :goto_4

    :cond_5
    :goto_3
    move v10, v2

    .line 1221
    .end local v10    # "it":C
    .end local v11    # "$i$a$-all-ReaderActivity$normalizeHex$ok$1":I
    :goto_4
    if-nez v10, :cond_6

    move v2, v3

    goto :goto_5

    .end local v9    # "element$iv":C
    :cond_6
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 1222
    :cond_7
    nop

    .line 890
    .end local v6    # "$this$all$iv":Ljava/lang/CharSequence;
    .end local v7    # "$i$f$all":I
    :goto_5
    nop

    .line 891
    .local v2, "ok":Z
    nop

    .line 892
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x6

    const-string v8, "toUpperCase(...)"

    const-string v9, "US"

    if-ne v6, v7, :cond_8

    if-eqz v2, :cond_8

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v3, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_7

    .line 893
    :cond_8
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x3

    if-ne v6, v7, :cond_a

    if-eqz v2, :cond_a

    move-object v4, v1

    check-cast v4, Ljava/lang/CharSequence;

    .local v4, "$this$map$iv":Ljava/lang/CharSequence;
    const/4 v6, 0x0

    .line 1223
    .local v6, "$i$f$map":I
    new-instance v7, Ljava/util/ArrayList;

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v10

    invoke-direct {v7, v10}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v7, Ljava/util/Collection;

    .local v7, "destination$iv$iv":Ljava/util/Collection;
    move-object v10, v4

    .local v10, "$this$mapTo$iv$iv":Ljava/lang/CharSequence;
    const/4 v11, 0x0

    .line 1224
    .local v11, "$i$f$mapTo":I
    nop

    :goto_6
    invoke-interface {v10}, Ljava/lang/CharSequence;->length()I

    move-result v12

    if-ge v3, v12, :cond_9

    invoke-interface {v10, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v12

    .line 1225
    .local v12, "item$iv$iv":C
    move v13, v12

    .local v13, "it":C
    const/4 v14, 0x0

    .line 893
    .local v14, "$i$a$-map-ReaderActivity$normalizeHex$1":I
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1225
    .end local v13    # "it":C
    .end local v14    # "$i$a$-map-ReaderActivity$normalizeHex$1":I
    invoke-interface {v7, v13}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    .line 1224
    .end local v12    # "item$iv$iv":C
    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    .line 1226
    :cond_9
    nop

    .end local v7    # "destination$iv$iv":Ljava/util/Collection;
    .end local v10    # "$this$mapTo$iv$iv":Ljava/lang/CharSequence;
    .end local v11    # "$i$f$mapTo":I
    move-object v3, v7

    check-cast v3, Ljava/util/List;

    .line 1223
    nop

    .end local v4    # "$this$map$iv":Ljava/lang/CharSequence;
    .end local v6    # "$i$f$map":I
    move-object v10, v3

    check-cast v10, Ljava/lang/Iterable;

    .line 893
    const-string v3, ""

    move-object v11, v3

    check-cast v11, Ljava/lang/CharSequence;

    const/16 v17, 0x3e

    const/16 v18, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v10 .. v18}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v4, v9}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v8}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_7

    .line 894
    :cond_a
    nop

    .line 891
    :goto_7
    return-object v4
.end method

.method private final noteDialog(Ljava/lang/String;)V
    .locals 4
    .param p1, "text"    # Ljava/lang/String;

    .line 1053
    new-instance v0, Landroid/widget/EditText;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    move-object v1, v0

    .local v1, "$this$noteDialog_u24lambda_u2467":Landroid/widget/EditText;
    const/4 v2, 0x0

    .line 1054
    .local v2, "$i$a$-apply-ReaderActivity$noteDialog$input$1":I
    const-string v3, "\u5199\u4e0b\u4f60\u7684\u611f\u609f\u2026"

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1055
    const/4 v3, 0x3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setMinLines(I)V

    .line 1056
    nop

    .line 1053
    .end local v1    # "$this$noteDialog_u24lambda_u2467":Landroid/widget/EditText;
    .end local v2    # "$i$a$-apply-ReaderActivity$noteDialog$input$1":I
    nop

    .line 1057
    .local v0, "input":Landroid/widget/EditText;
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1058
    const-string v2, "\u6536\u85cf\u5e76\u70b9\u8bc4"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1059
    move-object v2, v0

    check-cast v2, Landroid/view/View;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1060
    const-string v2, "\u4fdd\u5b58"

    check-cast v2, Ljava/lang/CharSequence;

    new-instance v3, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0, p1, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda23;-><init>(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1061
    const-string v2, "\u53d6\u6d88"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1062
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 1063
    return-void
.end method

.method private static final noteDialog$lambda$68(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$text"    # Ljava/lang/String;
    .param p2, "$input"    # Landroid/widget/EditText;

    const-string p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$text"

    invoke-static {p1, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$input"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1060
    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    check-cast p3, Ljava/lang/CharSequence;

    invoke-static {p3}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p1, p3}, Lcom/moran/reader/ReaderActivity;->saveFavorite(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private final offsetAtPoint(FF)I
    .locals 9
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 297
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->layout:Landroid/text/StaticLayout;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 298
    .local v0, "l":Landroid/text/StaticLayout;
    :cond_0
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    iget v3, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moran/reader/ReaderActivity$Chap;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_2

    .line 299
    .local v2, "s":Ljava/lang/String;
    :cond_1
    move-object v3, v2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    move v3, v1

    :goto_0
    if-nez v3, :cond_5

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    .line 300
    :cond_3
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginTopPx()I

    move-result v3

    int-to-float v3, v3

    sub-float v3, p2, v3

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v5, :cond_4

    const-string v5, "pageView"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_4
    invoke-virtual {v5}, Lcom/moran/reader/ReaderActivity$PageView;->getStartLine()I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v5

    int-to-float v5, v5

    add-float/2addr v3, v5

    float-to-int v3, v3

    .line 301
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getHeight()I

    move-result v5

    sub-int/2addr v5, v4

    invoke-static {v5, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {v3, v1, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 300
    nop

    .line 302
    .local v3, "vy":I
    invoke-virtual {v0, v3}, Landroid/text/StaticLayout;->getLineForVertical(I)I

    move-result v5

    .line 303
    .local v5, "line":I
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginPx()I

    move-result v6

    int-to-float v6, v6

    sub-float v6, p1, v6

    invoke-virtual {v0}, Landroid/text/StaticLayout;->getWidth()I

    move-result v7

    sub-int/2addr v7, v4

    int-to-float v7, v7

    const/4 v8, 0x0

    invoke-static {v7, v8}, Lkotlin/ranges/RangesKt;->coerceAtLeast(FF)F

    move-result v7

    invoke-static {v6, v8, v7}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v6

    .line 304
    .local v6, "hx":F
    invoke-virtual {v0, v5, v6}, Landroid/text/StaticLayout;->getOffsetForHorizontal(IF)I

    move-result v7

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v4

    invoke-static {v7, v1, v8}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    return v1

    .line 299
    .end local v3    # "vy":I
    .end local v5    # "line":I
    .end local v6    # "hx":F
    :cond_5
    :goto_1
    return v1

    .line 298
    .end local v2    # "s":Ljava/lang/String;
    :cond_6
    :goto_2
    return v1
.end method

.method private static final onCreate$lambda$1(Lcom/moran/reader/ReaderActivity;Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .locals 1
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "insets"    # Landroidx/core/view/WindowInsetsCompat;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "<anonymous parameter 0>"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "insets"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 146
    iput-object p2, p0, Lcom/moran/reader/ReaderActivity;->lastInsets:Landroidx/core/view/WindowInsetsCompat;

    .line 147
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->applyBarInsets()V

    .line 148
    return-object p2
.end method

.method private static final onCreate$lambda$2(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$slop"    # I
    .param p2, "$detector"    # Landroid/view/GestureDetector;
    .param p4, "e"    # Landroid/view/MotionEvent;

    const-string p3, "this$0"

    invoke-static {p0, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p3, "$detector"

    invoke-static {p2, p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 200
    invoke-static {p4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-static {p0, p4}, Lcom/moran/reader/V2Select;->onPageTouch(Landroid/app/Activity;Landroid/view/MotionEvent;)Z

    move-result p3

    if-eqz p3, :cond_v2_touch_normal

    const/4 p3, 0x1

    return p3

    :cond_v2_touch_normal
    invoke-direct {p0, p4, p1}, Lcom/moran/reader/ReaderActivity;->onReaderTouch(Landroid/view/MotionEvent;I)V

    .line 201
    invoke-virtual {p2, p4}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 202
    const/4 p3, 0x1

    return p3
.end method

.method private static final onCreate$lambda$3(Lcom/moran/reader/ReaderActivity;Landroid/view/View;)V
    .locals 7
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 236
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->index:I

    add-int/lit8 v2, v0, -0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/moran/reader/ReaderActivity;->openChapter$default(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;ILjava/lang/Object;)V

    return-void
.end method

.method private static final onCreate$lambda$4(Lcom/moran/reader/ReaderActivity;Landroid/view/View;)V
    .locals 7
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 237
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->index:I

    add-int/lit8 v2, v0, 0x1

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/moran/reader/ReaderActivity;->openChapter$default(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;ILjava/lang/Object;)V

    return-void
.end method

.method private static final onCreate$lambda$6(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;)V
    .locals 1
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$b"    # Lcom/moran/reader/Book;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 247
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->prepare(Lcom/moran/reader/Book;)V

    return-void
.end method

.method private final onReaderTouch(Landroid/view/MotionEvent;I)V
    .locals 2
    .param p1, "e"    # Landroid/view/MotionEvent;
    .param p2, "slop"    # I

    .line 254
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 257
    :pswitch_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v1, p0, Lcom/moran/reader/ReaderActivity;->touchDownX:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v1, p2

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget v1, p0, Lcom/moran/reader/ReaderActivity;->touchDownY:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    int-to-float v1, p2

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->cancelLongPress()V

    goto :goto_0

    .line 258
    :pswitch_1
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->cancelLongPress()V

    goto :goto_0

    .line 255
    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/moran/reader/ReaderActivity;->scheduleLongPress(FF)V

    .line 260
    :cond_1
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private final openChapter(IZLjava/lang/Float;)V
    .locals 7
    .param p1, "i"    # I
    .param p2, "lastPage"    # Z
    .param p3, "exactFrac"    # Ljava/lang/Float;

    .line 505
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 506
    :cond_0
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {p1, v1, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->index:I

    .line 507
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->label:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const-string v0, "label"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_1
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    iget v4, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-interface {v3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v3}, Lcom/moran/reader/ReaderActivity$Chap;->getTitle()Ljava/lang/String;

    move-result-object v3

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 508
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    iget v3, p0, Lcom/moran/reader/ReaderActivity;->index:I

    add-int/lit8 v3, v3, 0x1

    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u7b2c "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u7ae0"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v3, ""

    check-cast v3, Ljava/lang/CharSequence;

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/ActionBar;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 509
    :goto_0
    iput v1, p0, Lcom/moran/reader/ReaderActivity;->page:I

    .line 510
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->cancelLongPress()V

    .line 511
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageHost:Landroid/widget/FrameLayout;

    if-nez v0, :cond_3

    const-string v0, "pageHost"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_3
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    const-string v4, "page"

    invoke-static {v3, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_4

    move v3, v1

    goto :goto_1

    :cond_4
    move v3, v4

    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 512
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v0, :cond_5

    const-string v0, "scrollList"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_5
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    const-string v5, "scroll"

    invoke-static {v3, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    move v4, v1

    :cond_6
    invoke-virtual {v0, v4}, Landroidx/recyclerview/widget/RecyclerView;->setVisibility(I)V

    .line 514
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    invoke-static {v0, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 515
    if-eqz p3, :cond_7

    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result v0

    goto :goto_2

    :cond_7
    if-eqz p2, :cond_8

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_8
    const/4 v0, 0x0

    :goto_2
    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->buildScrollContent(F)V

    goto/16 :goto_6

    .line 517
    :cond_9
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->buildChapterLayout()V

    .line 518
    if-eqz p3, :cond_a

    .line 519
    invoke-virtual {p3}, Ljava/lang/Float;->floatValue()F

    move-result v0

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    invoke-static {v3, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    goto :goto_3

    .line 520
    :cond_a
    if-eqz p2, :cond_b

    .line 521
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    invoke-static {v0}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v0

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    .line 523
    :cond_b
    :goto_3
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    invoke-static {v3}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v3

    invoke-static {v0, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    .line 524
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    const-string v3, "pageView"

    if-nez v0, :cond_c

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_c
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->page:I

    aget v4, v4, v5

    invoke-virtual {v0, v4}, Lcom/moran/reader/ReaderActivity$PageView;->setStartLine(I)V

    .line 525
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v0, :cond_d

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v2

    :cond_d
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->page:I

    add-int/lit8 v5, v5, 0x1

    if-ltz v5, :cond_e

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v6

    if-gt v5, v6, :cond_e

    aget v1, v4, v5

    goto :goto_4

    .line 1197
    :cond_e
    move v4, v5

    .local v4, "it":I
    const/4 v5, 0x0

    .line 525
    .local v5, "$i$a$-getOrElse-ReaderActivity$openChapter$1":I
    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->layout:Landroid/text/StaticLayout;

    if-eqz v6, :cond_f

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v1

    .end local v4    # "it":I
    .end local v5    # "$i$a$-getOrElse-ReaderActivity$openChapter$1":I
    :cond_f
    :goto_4
    invoke-virtual {v0, v1}, Lcom/moran/reader/ReaderActivity$PageView;->setEndLine(I)V

    .line 526
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v0, :cond_10

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5

    :cond_10
    move-object v2, v0

    :goto_5
    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$PageView;->invalidate()V

    .line 528
    :goto_6
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->startCounting()V

    .line 529
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    .line 530
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v0, :cond_11

    .line 1197
    .local v0, "it":Lcom/moran/reader/Book;
    const/4 v1, 0x0

    .line 530
    .local v1, "$i$a$-let-ReaderActivity$openChapter$2":I
    sget-object v2, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v0}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->currentFrac()F

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/moran/reader/Store;->updateBook(Landroid/content/Context;Ljava/lang/String;IF)V

    .line 531
    .end local v0    # "it":Lcom/moran/reader/Book;
    .end local v1    # "$i$a$-let-ReaderActivity$openChapter$2":I
    :cond_11
    return-void
.end method

.method static synthetic openChapter$default(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;ILjava/lang/Object;)V
    .locals 0

    .line 504
    and-int/lit8 p4, p4, 0x4

    if-eqz p4, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-direct {p0, p1, p2, p3}, Lcom/moran/reader/ReaderActivity;->openChapter(IZLjava/lang/Float;)V

    return-void
.end method

.method private final pageText()Ljava/lang/String;
    .locals 8

    .line 1082
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->layout:Landroid/text/StaticLayout;

    const-string v1, ""

    if-nez v0, :cond_0

    return-object v1

    .line 1083
    .local v0, "l":Landroid/text/StaticLayout;
    :cond_0
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    iget v3, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-static {v2, v3}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/moran/reader/ReaderActivity$Chap;

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    move-object v1, v2

    .line 1084
    .local v1, "s":Ljava/lang/String;
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    const/4 v3, 0x0

    const-string v4, "pageView"

    if-nez v2, :cond_2

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v2, v3

    :cond_2
    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$PageView;->getStartLine()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/StaticLayout;->getLineStart(I)I

    move-result v2

    .line 1085
    .local v2, "start":I
    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v5, :cond_3

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v5, v3

    :cond_3
    invoke-virtual {v5}, Lcom/moran/reader/ReaderActivity$PageView;->getEndLine()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v6, :cond_4

    invoke-static {v4}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    move-object v3, v6

    :goto_0
    invoke-virtual {v3}, Lcom/moran/reader/ReaderActivity$PageView;->getStartLine()I

    move-result v3

    invoke-static {v5, v3}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v3

    .line 1086
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    invoke-static {v3, v4}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v3

    .line 1085
    nop

    .line 1087
    .local v3, "endLine":I
    invoke-virtual {v0, v3}, Landroid/text/StaticLayout;->getLineEnd(I)I

    move-result v4

    .line 1088
    .local v4, "end":I
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x0

    invoke-static {v2, v6, v5}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v7

    invoke-static {v4, v6, v7}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v6

    invoke-virtual {v1, v5, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    const-string v6, "substring(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Ljava/lang/CharSequence;

    invoke-static {v5}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v5

    return-object v5

    .line 1083
    .end local v1    # "s":Ljava/lang/String;
    .end local v2    # "start":I
    .end local v3    # "endLine":I
    .end local v4    # "end":I
    :cond_5
    :goto_1
    return-object v1
.end method

.method private final paginate(Landroid/text/StaticLayout;I)[I
    .locals 7
    .param p1, "l"    # Landroid/text/StaticLayout;
    .param p2, "height"    # I

    .line 474
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 475
    .local v0, "starts":Ljava/util/ArrayList;
    const/4 v1, 0x0

    .line 476
    .local v1, "line":I
    :goto_0
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 477
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 478
    invoke-virtual {p1, v1}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v2

    .line 479
    .local v2, "top":I
    move v3, v1

    .line 480
    .local v3, "end":I
    :goto_1
    invoke-virtual {p1}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v4

    if-ge v3, v4, :cond_0

    invoke-virtual {p1, v3}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v4

    sub-int/2addr v4, v2

    if-gt v4, p2, :cond_0

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 481
    :cond_0
    if-ne v3, v1, :cond_1

    add-int/lit8 v3, v1, 0x1

    .line 482
    :cond_1
    move v1, v3

    .end local v2    # "top":I
    .end local v3    # "end":I
    goto :goto_0

    .line 484
    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 485
    :cond_3
    const/4 v2, 0x1

    .local v2, "i":I
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_2
    if-ge v2, v3, :cond_5

    .line 486
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    const-string v5, "get(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    add-int/lit8 v6, v2, -0x1

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v5

    if-gt v4, v5, :cond_4

    add-int/lit8 v4, v2, -0x1

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Number;

    invoke-virtual {v4}, Ljava/lang/Number;->intValue()I

    move-result v4

    add-int/lit8 v4, v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 485
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 488
    .end local v2    # "i":I
    :cond_5
    move-object v2, v0

    check-cast v2, Ljava/util/Collection;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toIntArray(Ljava/util/Collection;)[I

    move-result-object v2

    return-object v2
.end method

.method private final prepare(Lcom/moran/reader/Book;)V
    .locals 5
    .param p1, "b"    # Lcom/moran/reader/Book;

    .line 364
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->loadChapters(Lcom/moran/reader/Book;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    .line 365
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 366
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    const-string v2, "\u6ca1\u6709\u8bfb\u5230\u6b63\u6587"

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 367
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->finish()V

    .line 368
    return-void

    .line 370
    :cond_0
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->charPrefix:[I

    .line 371
    const/4 v0, 0x0

    .line 372
    .local v0, "acc":I
    const/4 v2, 0x0

    .local v2, "i":I
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    :goto_0
    if-ge v2, v3, :cond_1

    .line 373
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->charPrefix:[I

    aput v0, v4, v2

    .line 374
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v4}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v0, v4

    .line 372
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 376
    .end local v2    # "i":I
    :cond_1
    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v1

    iput v1, p0, Lcom/moran/reader/ReaderActivity;->totalChars:I

    .line 377
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const-string v2, ""

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 378
    :goto_1
    invoke-virtual {p1}, Lcom/moran/reader/Book;->getChapter()I

    move-result v1

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    const/4 v3, 0x0

    invoke-static {v1, v3, v2}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 379
    .local v1, "start":I
    iput v1, p0, Lcom/moran/reader/ReaderActivity;->index:I

    .line 380
    invoke-virtual {p1}, Lcom/moran/reader/Book;->getProgress()F

    move-result v2

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    invoke-direct {p0, v1, v3, v2}, Lcom/moran/reader/ReaderActivity;->openChapter(IZLjava/lang/Float;)V

    .line 381
    return-void
.end method

.method private final saveFavorite(Ljava/lang/String;Ljava/lang/String;)V
    .locals 15
    .param p1, "text"    # Ljava/lang/String;
    .param p2, "note"    # Ljava/lang/String;

    .line 1066
    move-object v0, p0

    iget-object v1, v0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-nez v1, :cond_0

    return-void

    .line 1067
    .local v1, "b":Lcom/moran/reader/Book;
    :cond_0
    sget-object v2, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v3, v0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/moran/reader/Store;->loadFavorites(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 1068
    .local v2, "list":Ljava/util/List;
    nop

    .line 1069
    new-instance v14, Lcom/moran/reader/Favorite;

    .line 1070
    invoke-virtual {v1}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v5

    .line 1071
    invoke-virtual {v1}, Lcom/moran/reader/Book;->getTitle()Ljava/lang/String;

    move-result-object v6

    .line 1072
    iget-object v3, v0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    iget v4, v0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-static {v3, v4}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moran/reader/ReaderActivity$Chap;

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/moran/reader/ReaderActivity$Chap;->getTitle()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_2

    :cond_1
    const-string v3, ""

    :cond_2
    move-object v7, v3

    .line 1073
    nop

    .line 1074
    nop

    .line 1069
    const/16 v12, 0x41

    const/4 v13, 0x0

    const/4 v4, 0x0

    const-wide/16 v10, 0x0

    move-object v3, v14

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    invoke-direct/range {v3 .. v13}, Lcom/moran/reader/Favorite;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;JILkotlin/jvm/internal/DefaultConstructorMarker;)V

    .line 1068
    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1077
    sget-object v3, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v3, v4, v2}, Lcom/moran/reader/Store;->saveFavorites(Landroid/content/Context;Ljava/util/List;)V

    .line 1078
    move-object/from16 v3, p2

    check-cast v3, Ljava/lang/CharSequence;

    invoke-static {v3}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "\u5df2\u6536\u85cf"

    goto :goto_0

    :cond_3
    const-string v3, "\u5df2\u6536\u85cf\u5e76\u8bb0\u5f55\u70b9\u8bc4"

    :goto_0
    invoke-direct {p0, v3}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 1079
    return-void
.end method

.method private final saveSettings()V
    .locals 7

    .line 335
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 336
    .local v0, "id":Ljava/lang/String;
    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    move-object v2, v1

    .local v2, "$this$saveSettings_u24lambda_u2410":Lorg/json/JSONObject;
    const/4 v3, 0x0

    .line 337
    .local v3, "$i$a$-apply-ReaderActivity$saveSettings$o$1":I
    iget v4, p0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    float-to-double v4, v4

    const-string v6, "fs"

    invoke-virtual {v2, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 338
    iget v4, p0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    float-to-double v4, v4

    const-string v6, "lh"

    invoke-virtual {v2, v6, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;D)Lorg/json/JSONObject;

    .line 339
    const-string v4, "m"

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->marginDp:I

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 340
    const-string v4, "mt"

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 341
    const-string v4, "mb"

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 342
    const-string v4, "bg"

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 343
    const-string v4, "mode"

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 344
    const-string v4, "qo"

    iget-boolean v5, p0, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 345
    const-string v4, "qc"

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 346
    nop

    .line 336
    .end local v2    # "$this$saveSettings_u24lambda_u2410":Lorg/json/JSONObject;
    .end local v3    # "$i$a$-apply-ReaderActivity$saveSettings$o$1":I
    nop

    .line 347
    .local v1, "o":Lorg/json/JSONObject;
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->sp:Landroid/content/SharedPreferences;

    if-nez v2, :cond_1

    const-string v2, "sp"

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v2, 0x0

    :cond_1
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "cfg_"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 348
    return-void

    .line 335
    .end local v0    # "id":Ljava/lang/String;
    .end local v1    # "o":Lorg/json/JSONObject;
    :cond_2
    :goto_0
    return-void
.end method

.method private final scheduleLongPress(FF)V
    .locals 4
    .param p1, "x"    # F
    .param p2, "y"    # F

    .line 263
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->cancelLongPress()V

    .line 264
    iput p1, p0, Lcom/moran/reader/ReaderActivity;->touchDownX:F

    .line 265
    iput p2, p0, Lcom/moran/reader/ReaderActivity;->touchDownY:F

    .line 266
    new-instance v0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda21;

    invoke-direct {v0, p0, p1, p2}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda21;-><init>(Lcom/moran/reader/ReaderActivity;FF)V

    .line 267
    .local v0, "r":Ljava/lang/Runnable;
    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->longPressRunnable:Ljava/lang/Runnable;

    .line 268
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->longPressHandler:Landroid/os/Handler;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 269
    return-void
.end method

.method private static final scheduleLongPress$lambda$7(Lcom/moran/reader/ReaderActivity;FF)V
    .locals 1
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$x"    # F
    .param p2, "$y"    # F

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 266
    invoke-direct {p0, p1, p2}, Lcom/moran/reader/ReaderActivity;->longPressAt(FF)V

    return-void
.end method

.method private final scrollFirstChapter()I
    .locals 3

    .line 552
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "scrollList"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    :cond_1
    if-nez v1, :cond_2

    iget v0, p0, Lcom/moran/reader/ReaderActivity;->index:I

    return v0

    :cond_2
    move-object v0, v1

    .line 553
    .local v0, "lm":Landroidx/recyclerview/widget/LinearLayoutManager;
    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v1

    .line 554
    .local v1, "pos":I
    const/4 v2, -0x1

    if-ne v1, v2, :cond_3

    iget v2, p0, Lcom/moran/reader/ReaderActivity;->index:I

    goto :goto_0

    :cond_3
    move v2, v1

    :goto_0
    return v2
.end method

.method private final scrollFrac()F
    .locals 7

    .line 558
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "scrollList"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    invoke-virtual {v0}, Landroidx/recyclerview/widget/RecyclerView;->getLayoutManager()Landroidx/recyclerview/widget/RecyclerView$LayoutManager;

    move-result-object v0

    instance-of v2, v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    if-eqz v2, :cond_1

    move-object v1, v0

    check-cast v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    :cond_1
    const/4 v0, 0x0

    if-nez v1, :cond_2

    return v0

    .line 559
    .local v1, "lm":Landroidx/recyclerview/widget/LinearLayoutManager;
    :cond_2
    invoke-virtual {v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->findFirstVisibleItemPosition()I

    move-result v2

    .line 560
    .local v2, "pos":I
    const/4 v3, -0x1

    if-ne v2, v3, :cond_3

    return v0

    .line 561
    :cond_3
    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->findViewByPosition(I)Landroid/view/View;

    move-result-object v3

    if-nez v3, :cond_4

    return v0

    .line 562
    .local v3, "v":Landroid/view/View;
    :cond_4
    invoke-virtual {v3}, Landroid/view/View;->getHeight()I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v4, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v4

    .line 563
    .local v4, "h":I
    invoke-virtual {v3}, Landroid/view/View;->getTop()I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    int-to-float v6, v4

    div-float/2addr v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v5, v0, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v0

    return v0
.end method

.method private final selectedFrom(Ljava/lang/String;II)Ljava/lang/String;
    .locals 4
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "a"    # I
    .param p3, "b"    # I

    .line 1033
    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    .line 1034
    .local v0, "lo":I
    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    invoke-static {v1, v2, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v1

    .line 1035
    .local v1, "hi":I
    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v3, "substring(...)"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-static {v2}, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    return-object v2
.end method

.method private final setMenuVisible(Z)V
    .locals 6
    .param p1, "v"    # Z

    .line 712
    iput-boolean p1, p0, Lcom/moran/reader/ReaderActivity;->menuVisible:Z

    .line 713
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, "toolbar"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_0
    check-cast v0, Landroid/view/View;

    .local v0, "$this$isVisible$iv":Landroid/view/View;
    const/4 v2, 0x0

    .line 1215
    .local v2, "$i$f$setVisible":I
    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz p1, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    move v5, v3

    :goto_0
    invoke-virtual {v0, v5}, Landroid/view/View;->setVisibility(I)V

    .line 1216
    nop

    .line 714
    .end local v0    # "$this$isVisible$iv":Landroid/view/View;
    .end local v2    # "$i$f$setVisible":I
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->bottomBar:Landroid/view/View;

    if-nez v0, :cond_2

    const-string v0, "bottomBar"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    move-object v1, v0

    :goto_1
    move-object v0, v1

    .restart local v0    # "$this$isVisible$iv":Landroid/view/View;
    const/4 v1, 0x0

    .line 1217
    .local v1, "$i$f$setVisible":I
    if-eqz p1, :cond_3

    move v3, v4

    :cond_3
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 1218
    nop

    .line 715
    .end local v0    # "$this$isVisible$iv":Landroid/view/View;
    .end local v1    # "$i$f$setVisible":I
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    .line 716
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->applyBarInsets()V

    .line 717
    new-instance v0, Landroidx/core/view/WindowInsetsControllerCompat;

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroidx/core/view/WindowInsetsControllerCompat;-><init>(Landroid/view/Window;Landroid/view/View;)V

    .line 718
    .local v0, "c":Landroidx/core/view/WindowInsetsControllerCompat;
    if-eqz p1, :cond_4

    .line 719
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->show(I)V

    .line 720
    invoke-virtual {v0, v4}, Landroidx/core/view/WindowInsetsControllerCompat;->setAppearanceLightStatusBars(Z)V

    goto :goto_2

    .line 722
    :cond_4
    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->setSystemBarsBehavior(I)V

    .line 723
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/core/view/WindowInsetsControllerCompat;->hide(I)V

    .line 725
    :goto_2
    return-void
.end method

.method private final showBookmarks()V
    .locals 14

    .line 1109
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-nez v0, :cond_0

    return-void

    .line 1110
    .local v0, "b":Lcom/moran/reader/Book;
    :cond_0
    sget-object v1, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-virtual {v1, v2}, Lcom/moran/reader/Store;->loadBookmarks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$filter$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1227
    .local v2, "$i$f$filter":I
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    check-cast v3, Ljava/util/Collection;

    .local v3, "destination$iv$iv":Ljava/util/Collection;
    move-object v4, v1

    .local v4, "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    const/4 v5, 0x0

    .line 1228
    .local v5, "$i$f$filterTo":I
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .local v7, "element$iv$iv":Ljava/lang/Object;
    move-object v8, v7

    check-cast v8, Lcom/moran/reader/Bookmark;

    .local v8, "it":Lcom/moran/reader/Bookmark;
    const/4 v9, 0x0

    .line 1110
    .local v9, "$i$a$-filter-ReaderActivity$showBookmarks$all$1":I
    invoke-virtual {v8}, Lcom/moran/reader/Bookmark;->getBookId()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v0}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    .line 1228
    .end local v8    # "it":Lcom/moran/reader/Bookmark;
    .end local v9    # "$i$a$-filter-ReaderActivity$showBookmarks$all$1":I
    if-eqz v8, :cond_1

    invoke-interface {v3, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1229
    .end local v7    # "element$iv$iv":Ljava/lang/Object;
    :cond_2
    nop

    .end local v3    # "destination$iv$iv":Ljava/util/Collection;
    .end local v4    # "$this$filterTo$iv$iv":Ljava/lang/Iterable;
    .end local v5    # "$i$f$filterTo":I
    check-cast v3, Ljava/util/List;

    .line 1227
    nop

    .end local v1    # "$this$filter$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$filter":I
    check-cast v3, Ljava/lang/Iterable;

    .line 1111
    move-object v1, v3

    .local v1, "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1230
    .local v2, "$i$f$sortedByDescending":I
    new-instance v3, Lcom/moran/reader/ReaderActivity$showBookmarks$$inlined$sortedByDescending$1;

    invoke-direct {v3}, Lcom/moran/reader/ReaderActivity$showBookmarks$$inlined$sortedByDescending$1;-><init>()V

    check-cast v3, Ljava/util/Comparator;

    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->sortedWith(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    .line 1111
    .end local v1    # "$this$sortedByDescending$iv":Ljava/lang/Iterable;
    .end local v2    # "$i$f$sortedByDescending":I
    nop

    .line 1110
    nop

    .line 1112
    .local v1, "all":Ljava/util/List;
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1113
    const-string v2, "\u8fd9\u672c\u4e66\u8fd8\u6ca1\u6709\u4e66\u7b7e"

    invoke-direct {p0, v2}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 1114
    return-void

    .line 1116
    :cond_3
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    .local v2, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v3, 0x0

    .line 1231
    .local v3, "$i$f$map":I
    new-instance v4, Ljava/util/ArrayList;

    const/16 v5, 0xa

    invoke-static {v2, v5}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .local v4, "destination$iv$iv":Ljava/util/Collection;
    move-object v5, v2

    .local v5, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v6, 0x0

    .line 1232
    .local v6, "$i$f$mapTo":I
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    .line 1233
    .local v8, "item$iv$iv":Ljava/lang/Object;
    move-object v9, v8

    check-cast v9, Lcom/moran/reader/Bookmark;

    .local v9, "it":Lcom/moran/reader/Bookmark;
    const/4 v10, 0x0

    .line 1116
    .local v10, "$i$a$-map-ReaderActivity$showBookmarks$labels$1":I
    invoke-virtual {v9}, Lcom/moran/reader/Bookmark;->getChapterTitle()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Lcom/moran/reader/Bookmark;->getText()Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x18

    invoke-static {v12, v13}, Lkotlin/text/StringsKt;->take(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "  \u00b7  "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 1233
    .end local v9    # "it":Lcom/moran/reader/Bookmark;
    .end local v10    # "$i$a$-map-ReaderActivity$showBookmarks$labels$1":I
    invoke-interface {v4, v9}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1234
    .end local v8    # "item$iv$iv":Ljava/lang/Object;
    :cond_4
    nop

    .end local v4    # "destination$iv$iv":Ljava/util/Collection;
    .end local v5    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v6    # "$i$f$mapTo":I
    check-cast v4, Ljava/util/List;

    .line 1231
    nop

    .end local v2    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v3    # "$i$f$map":I
    check-cast v4, Ljava/util/Collection;

    .line 1116
    move-object v2, v4

    .local v2, "$this$toTypedArray$iv":Ljava/util/Collection;
    const/4 v3, 0x0

    .line 1235
    .local v3, "$i$f$toTypedArray":I
    nop

    .line 1236
    .local v4, "thisCollection$iv":Ljava/util/Collection;
    const/4 v5, 0x0

    new-array v5, v5, [Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    .line 1116
    .end local v2    # "$this$toTypedArray$iv":Ljava/util/Collection;
    .end local v3    # "$i$f$toTypedArray":I
    .end local v4    # "thisCollection$iv":Ljava/util/Collection;
    check-cast v2, [Ljava/lang/String;

    .line 1117
    .local v2, "labels":[Ljava/lang/String;
    new-instance v3, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    invoke-direct {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1118
    const-string v4, "\u4e66\u7b7e"

    check-cast v4, Ljava/lang/CharSequence;

    invoke-virtual {v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 1119
    move-object v4, v2

    check-cast v4, [Ljava/lang/CharSequence;

    new-instance v5, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, v1, p0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda2;-><init>(Ljava/util/List;Lcom/moran/reader/ReaderActivity;)V

    invoke-virtual {v3, v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 1123
    const-string v4, "\u7ba1\u7406"

    check-cast v4, Ljava/lang/CharSequence;

    new-instance v5, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;-><init>(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;)V

    invoke-virtual {v3, v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 1124
    const-string v4, "\u5173\u95ed"

    check-cast v4, Ljava/lang/CharSequence;

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v3

    .line 1125
    invoke-virtual {v3}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 1126
    return-void
.end method

.method private static final showBookmarks$lambda$72(Ljava/util/List;Lcom/moran/reader/ReaderActivity;Landroid/content/DialogInterface;I)V
    .locals 3
    .param p0, "$all"    # Ljava/util/List;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p3, "which"    # I

    const-string p2, "$all"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "this$0"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1120
    invoke-interface {p0, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/moran/reader/Bookmark;

    .line 1121
    .local p2, "bm":Lcom/moran/reader/Bookmark;
    invoke-virtual {p2}, Lcom/moran/reader/Bookmark;->getChapter()I

    move-result v0

    invoke-virtual {p2}, Lcom/moran/reader/Bookmark;->getFrac()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {p1, v0, v2, v1}, Lcom/moran/reader/ReaderActivity;->openChapter(IZLjava/lang/Float;)V

    .line 1122
    return-void
.end method

.method private static final showBookmarks$lambda$73(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;Landroid/content/DialogInterface;I)V
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$b"    # Lcom/moran/reader/Book;

    const-string p2, "this$0"

    invoke-static {p0, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p2, "$b"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1123
    invoke-virtual {p1}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lcom/moran/reader/ReaderActivity;->manageBookmarks(Ljava/lang/String;)V

    return-void
.end method

.method private final showSettings()V
    .locals 31

    .line 728
    move-object/from16 v8, p0

    new-instance v0, Lcom/google/android/material/bottomsheet/BottomSheetDialog;

    move-object v1, v8

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;-><init>(Landroid/content/Context;)V

    move-object v9, v0

    .line 729
    .local v9, "sheet":Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    sget v1, Lcom/moran/reader/R$layout;->sheet_reader:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v10

    .line 730
    .local v10, "v":Landroid/view/View;
    invoke-virtual {v9, v10}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->setContentView(Landroid/view/View;)V

    .line 732
    sget v0, Lcom/moran/reader/R$id;->modeSwitch:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-string v11, "findViewById(...)"

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v12, v0

    check-cast v12, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 733
    .local v12, "modeSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    sget v0, Lcom/moran/reader/R$id;->fontSeek:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v13, v0

    check-cast v13, Landroid/widget/SeekBar;

    .line 734
    .local v13, "fontSeek":Landroid/widget/SeekBar;
    sget v0, Lcom/moran/reader/R$id;->lineSeek:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v14, v0

    check-cast v14, Landroid/widget/SeekBar;

    .line 735
    .local v14, "lineSeek":Landroid/widget/SeekBar;
    sget v0, Lcom/moran/reader/R$id;->marginSeek:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v15, v0

    check-cast v15, Landroid/widget/SeekBar;

    .line 736
    .local v15, "marginSeek":Landroid/widget/SeekBar;
    sget v0, Lcom/moran/reader/R$id;->marginTopSeek:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v7, v0

    check-cast v7, Landroid/widget/SeekBar;

    .line 737
    .local v7, "topSeek":Landroid/widget/SeekBar;
    sget v0, Lcom/moran/reader/R$id;->marginBottomSeek:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v6, v0

    check-cast v6, Landroid/widget/SeekBar;

    .line 738
    .local v6, "bottomSeek":Landroid/widget/SeekBar;
    sget v0, Lcom/moran/reader/R$id;->fontVal:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v5, v0

    check-cast v5, Landroid/widget/TextView;

    .line 739
    .local v5, "fontVal":Landroid/widget/TextView;
    sget v0, Lcom/moran/reader/R$id;->lineVal:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v4, v0

    check-cast v4, Landroid/widget/TextView;

    .line 740
    .local v4, "lineVal":Landroid/widget/TextView;
    sget v0, Lcom/moran/reader/R$id;->marginVal:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v3, v0

    check-cast v3, Landroid/widget/TextView;

    .line 741
    .local v3, "marginVal":Landroid/widget/TextView;
    sget v0, Lcom/moran/reader/R$id;->marginTopVal:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v2, v0

    check-cast v2, Landroid/widget/TextView;

    .line 742
    .local v2, "topVal":Landroid/widget/TextView;
    sget v0, Lcom/moran/reader/R$id;->marginBottomVal:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, v0

    check-cast v1, Landroid/widget/TextView;

    .line 743
    .local v1, "bottomVal":Landroid/widget/TextView;
    sget v0, Lcom/moran/reader/R$id;->hexInput:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v16, v9

    .end local v9    # "sheet":Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    .local v16, "sheet":Lcom/google/android/material/bottomsheet/BottomSheetDialog;
    move-object v9, v0

    check-cast v9, Landroid/widget/EditText;

    .line 744
    .local v9, "hex":Landroid/widget/EditText;
    sget v0, Lcom/moran/reader/R$id;->colorRow:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v17, v3

    .end local v3    # "marginVal":Landroid/widget/TextView;
    .local v17, "marginVal":Landroid/widget/TextView;
    move-object v3, v0

    check-cast v3, Landroid/widget/LinearLayout;

    .line 745
    .local v3, "colorRow":Landroid/widget/LinearLayout;
    sget v0, Lcom/moran/reader/R$id;->quoteSwitch:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v18, v3

    .end local v3    # "colorRow":Landroid/widget/LinearLayout;
    .local v18, "colorRow":Landroid/widget/LinearLayout;
    move-object v3, v0

    check-cast v3, Lcom/google/android/material/switchmaterial/SwitchMaterial;

    .line 746
    .local v3, "quoteSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    sget v0, Lcom/moran/reader/R$id;->quoteHex:I

    invoke-virtual {v10, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-static {v0, v11}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v19, v11

    move-object v11, v0

    check-cast v11, Landroid/widget/EditText;

    .line 756
    .local v11, "quoteHex":Landroid/widget/EditText;
    iget-object v0, v8, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    move-object/from16 v20, v1

    .end local v1    # "bottomVal":Landroid/widget/TextView;
    .local v20, "bottomVal":Landroid/widget/TextView;
    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {v12, v0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 757
    iget v0, v8, Lcom/moran/reader/ReaderActivity;->fontSize:F

    const/high16 v1, 0x41500000    # 13.0f

    sub-float/2addr v0, v1

    float-to-int v0, v0

    const/16 v1, 0x11

    move-object/from16 v21, v10

    .end local v10    # "v":Landroid/view/View;
    .local v21, "v":Landroid/view/View;
    const/4 v10, 0x0

    invoke-static {v0, v10, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {v13, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 758
    iget v0, v8, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    const v1, 0x3fa66666    # 1.3f

    sub-float/2addr v0, v1

    const v1, 0x3d4ccccd    # 0.05f

    div-float/2addr v0, v1

    float-to-int v0, v0

    const/16 v1, 0x16

    invoke-static {v0, v10, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {v14, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 759
    iget v0, v8, Lcom/moran/reader/ReaderActivity;->marginDp:I

    const/16 v22, 0x4

    add-int/lit8 v0, v0, -0x4

    const/16 v1, 0x20

    invoke-static {v0, v10, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {v15, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 760
    iget v0, v8, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    const/16 v1, 0x50

    invoke-static {v0, v10, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 761
    iget v0, v8, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    invoke-static {v0, v10, v1}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v0

    invoke-virtual {v6, v0}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 762
    iget-object v0, v8, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v9, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 763
    iget-boolean v0, v8, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    invoke-virtual {v3, v0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 764
    iget-object v0, v8, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v11, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 765
    move-object/from16 v23, v20

    .end local v20    # "bottomVal":Landroid/widget/TextView;
    .local v23, "bottomVal":Landroid/widget/TextView;
    move-object v1, v5

    move-object/from16 v20, v2

    .end local v2    # "topVal":Landroid/widget/TextView;
    .local v20, "topVal":Landroid/widget/TextView;
    move-object/from16 v2, p0

    move-object v10, v3

    move-object/from16 v24, v17

    move-object/from16 v25, v18

    .end local v3    # "quoteSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    .end local v17    # "marginVal":Landroid/widget/TextView;
    .end local v18    # "colorRow":Landroid/widget/LinearLayout;
    .local v10, "quoteSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    .local v24, "marginVal":Landroid/widget/TextView;
    .local v25, "colorRow":Landroid/widget/LinearLayout;
    move-object v3, v4

    move-object/from16 v18, v4

    .end local v4    # "lineVal":Landroid/widget/TextView;
    .local v18, "lineVal":Landroid/widget/TextView;
    move-object/from16 v4, v24

    move-object/from16 v26, v11

    move-object v11, v5

    .end local v5    # "fontVal":Landroid/widget/TextView;
    .local v11, "fontVal":Landroid/widget/TextView;
    .local v26, "quoteHex":Landroid/widget/EditText;
    move-object/from16 v5, v20

    move-object/from16 v27, v9

    move-object v9, v6

    .end local v6    # "bottomSeek":Landroid/widget/SeekBar;
    .local v9, "bottomSeek":Landroid/widget/SeekBar;
    .local v27, "hex":Landroid/widget/EditText;
    move-object/from16 v6, v23

    invoke-static/range {v1 .. v6}, Lcom/moran/reader/ReaderActivity;->showSettings$showValues(Landroid/widget/TextView;Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 774
    new-instance v0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda24;

    invoke-direct {v0, v8}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda24;-><init>(Lcom/moran/reader/ReaderActivity;)V

    invoke-virtual {v12, v0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 778
    new-instance v0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, v8}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda25;-><init>(Lcom/moran/reader/ReaderActivity;)V

    invoke-virtual {v10, v0}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 782
    nop

    .line 783
    new-instance v0, Lcom/moran/reader/ReaderActivity$SimpleSeek;

    .line 782
    new-instance v1, Lcom/moran/reader/ReaderActivity$showSettings$3;

    invoke-direct {v1, v11}, Lcom/moran/reader/ReaderActivity$showSettings$3;-><init>(Landroid/widget/TextView;)V

    move-object v6, v1

    check-cast v6, Lkotlin/jvm/functions/Function1;

    new-instance v28, Lcom/moran/reader/ReaderActivity$showSettings$4;

    move-object/from16 v1, v28

    move-object v3, v11

    move-object/from16 v4, v18

    move-object/from16 v5, v24

    move-object/from16 v29, v12

    move-object v12, v6

    .end local v12    # "modeSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    .local v29, "modeSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    move-object/from16 v6, v20

    move-object/from16 v30, v10

    move-object v10, v7

    .end local v7    # "topSeek":Landroid/widget/SeekBar;
    .local v10, "topSeek":Landroid/widget/SeekBar;
    .local v30, "quoteSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    move-object/from16 v7, v23

    invoke-direct/range {v1 .. v7}, Lcom/moran/reader/ReaderActivity$showSettings$4;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object/from16 v1, v28

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 783
    invoke-direct {v0, v8, v12, v1}, Lcom/moran/reader/ReaderActivity$SimpleSeek;-><init>(Lcom/moran/reader/ReaderActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 782
    invoke-virtual {v13, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 789
    nop

    .line 790
    new-instance v0, Lcom/moran/reader/ReaderActivity$SimpleSeek;

    .line 789
    new-instance v1, Lcom/moran/reader/ReaderActivity$showSettings$5;

    move-object/from16 v12, v18

    .end local v18    # "lineVal":Landroid/widget/TextView;
    .local v12, "lineVal":Landroid/widget/TextView;
    invoke-direct {v1, v12}, Lcom/moran/reader/ReaderActivity$showSettings$5;-><init>(Landroid/widget/TextView;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function1;

    new-instance v18, Lcom/moran/reader/ReaderActivity$showSettings$6;

    move-object/from16 v1, v18

    move-object v4, v12

    move-object/from16 v28, v13

    move-object v13, v7

    .end local v13    # "fontSeek":Landroid/widget/SeekBar;
    .local v28, "fontSeek":Landroid/widget/SeekBar;
    move-object/from16 v7, v23

    invoke-direct/range {v1 .. v7}, Lcom/moran/reader/ReaderActivity$showSettings$6;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object/from16 v1, v18

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 790
    invoke-direct {v0, v8, v13, v1}, Lcom/moran/reader/ReaderActivity$SimpleSeek;-><init>(Lcom/moran/reader/ReaderActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 789
    invoke-virtual {v14, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 796
    nop

    .line 797
    new-instance v0, Lcom/moran/reader/ReaderActivity$SimpleSeek;

    .line 796
    new-instance v1, Lcom/moran/reader/ReaderActivity$showSettings$7;

    move-object/from16 v13, v24

    .end local v24    # "marginVal":Landroid/widget/TextView;
    .local v13, "marginVal":Landroid/widget/TextView;
    invoke-direct {v1, v13}, Lcom/moran/reader/ReaderActivity$showSettings$7;-><init>(Landroid/widget/TextView;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function1;

    new-instance v18, Lcom/moran/reader/ReaderActivity$showSettings$8;

    move-object/from16 v1, v18

    move-object v5, v13

    move-object/from16 v24, v14

    move-object v14, v7

    .end local v14    # "lineSeek":Landroid/widget/SeekBar;
    .local v24, "lineSeek":Landroid/widget/SeekBar;
    move-object/from16 v7, v23

    invoke-direct/range {v1 .. v7}, Lcom/moran/reader/ReaderActivity$showSettings$8;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object/from16 v1, v18

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 797
    invoke-direct {v0, v8, v14, v1}, Lcom/moran/reader/ReaderActivity$SimpleSeek;-><init>(Lcom/moran/reader/ReaderActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 796
    invoke-virtual {v15, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 803
    nop

    .line 804
    new-instance v0, Lcom/moran/reader/ReaderActivity$SimpleSeek;

    .line 803
    new-instance v1, Lcom/moran/reader/ReaderActivity$showSettings$9;

    move-object/from16 v14, v20

    .end local v20    # "topVal":Landroid/widget/TextView;
    .local v14, "topVal":Landroid/widget/TextView;
    invoke-direct {v1, v14}, Lcom/moran/reader/ReaderActivity$showSettings$9;-><init>(Landroid/widget/TextView;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function1;

    new-instance v18, Lcom/moran/reader/ReaderActivity$showSettings$10;

    move-object/from16 v1, v18

    move-object v6, v14

    move-object/from16 v20, v15

    move-object v15, v7

    .end local v15    # "marginSeek":Landroid/widget/SeekBar;
    .local v20, "marginSeek":Landroid/widget/SeekBar;
    move-object/from16 v7, v23

    invoke-direct/range {v1 .. v7}, Lcom/moran/reader/ReaderActivity$showSettings$10;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object/from16 v1, v18

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 804
    invoke-direct {v0, v8, v15, v1}, Lcom/moran/reader/ReaderActivity$SimpleSeek;-><init>(Lcom/moran/reader/ReaderActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 803
    invoke-virtual {v10, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 810
    nop

    .line 811
    new-instance v0, Lcom/moran/reader/ReaderActivity$SimpleSeek;

    .line 810
    new-instance v1, Lcom/moran/reader/ReaderActivity$showSettings$11;

    move-object/from16 v15, v23

    .end local v23    # "bottomVal":Landroid/widget/TextView;
    .local v15, "bottomVal":Landroid/widget/TextView;
    invoke-direct {v1, v15}, Lcom/moran/reader/ReaderActivity$showSettings$11;-><init>(Landroid/widget/TextView;)V

    move-object v7, v1

    check-cast v7, Lkotlin/jvm/functions/Function1;

    new-instance v18, Lcom/moran/reader/ReaderActivity$showSettings$12;

    move-object/from16 v1, v18

    move-object/from16 v23, v10

    move-object v10, v7

    .end local v10    # "topSeek":Landroid/widget/SeekBar;
    .local v23, "topSeek":Landroid/widget/SeekBar;
    move-object v7, v15

    invoke-direct/range {v1 .. v7}, Lcom/moran/reader/ReaderActivity$showSettings$12;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object/from16 v1, v18

    check-cast v1, Lkotlin/jvm/functions/Function1;

    .line 811
    invoke-direct {v0, v8, v10, v1}, Lcom/moran/reader/ReaderActivity$SimpleSeek;-><init>(Lcom/moran/reader/ReaderActivity;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V

    check-cast v0, Landroid/widget/SeekBar$OnSeekBarChangeListener;

    .line 810
    invoke-virtual {v9, v0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 824
    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "#FFFFFF"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v2, "#F5EFE0"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "#E3EDE0"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "#2B2B2B"

    aput-object v2, v0, v1

    const-string v1, "#000000"

    aput-object v1, v0, v22

    invoke-static {v0}, Lkotlin/collections/CollectionsKt;->listOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/lang/Iterable;

    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    const/4 v2, 0x0

    .line 1219
    .local v2, "$i$f$forEach":I
    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .local v4, "element$iv":Ljava/lang/Object;
    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    .local v5, "c":Ljava/lang/String;
    const/4 v6, 0x0

    .line 825
    .local v6, "$i$a$-forEach-ReaderActivity$showSettings$13":I
    new-instance v0, Landroid/widget/Button;

    move-object v7, v8

    check-cast v7, Landroid/content/Context;

    invoke-direct {v0, v7}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v7, v0

    .line 826
    .local v7, "b":Landroid/widget/Button;
    const-string v0, " "

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 827
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object v0, v8

    check-cast v0, Lcom/moran/reader/ReaderActivity;

    .line 1197
    .local v0, "$this$showSettings_u24lambda_u2442_u24lambda_u2440":Lcom/moran/reader/ReaderActivity;
    const/4 v10, 0x0

    .line 827
    .local v10, "$i$a$-runCatching-ReaderActivity$showSettings$13$1":I
    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v18

    .end local v0    # "$this$showSettings_u24lambda_u2442_u24lambda_u2440":Lcom/moran/reader/ReaderActivity;
    .end local v10    # "$i$a$-runCatching-ReaderActivity$showSettings$13$1":I
    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    sget-object v10, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    const/4 v10, -0x1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_0

    move-object v0, v10

    :cond_0
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setBackgroundColor(I)V

    .line 828
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x46

    move-object/from16 v18, v1

    .end local v1    # "$this$forEach$iv":Ljava/lang/Iterable;
    .local v18, "$this$forEach$iv":Ljava/lang/Iterable;
    const/high16 v1, 0x3f800000    # 1.0f

    move/from16 v22, v2

    const/4 v2, 0x0

    .end local v2    # "$i$f$forEach":I
    .local v22, "$i$f$forEach":I
    invoke-direct {v0, v2, v10, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    check-cast v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 829
    new-instance v0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda26;

    move-object/from16 v1, v27

    .end local v27    # "hex":Landroid/widget/EditText;
    .local v1, "hex":Landroid/widget/EditText;
    invoke-direct {v0, v5, v8, v1}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda26;-><init>(Ljava/lang/String;Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;)V

    invoke-virtual {v7, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 830
    move-object v0, v7

    check-cast v0, Landroid/view/View;

    move-object/from16 v10, v25

    .end local v25    # "colorRow":Landroid/widget/LinearLayout;
    .local v10, "colorRow":Landroid/widget/LinearLayout;
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 831
    nop

    .line 1219
    .end local v5    # "c":Ljava/lang/String;
    .end local v6    # "$i$a$-forEach-ReaderActivity$showSettings$13":I
    .end local v7    # "b":Landroid/widget/Button;
    move-object/from16 v1, v18

    move/from16 v2, v22

    .end local v4    # "element$iv":Ljava/lang/Object;
    goto :goto_0

    .line 1220
    .end local v10    # "colorRow":Landroid/widget/LinearLayout;
    .end local v18    # "$this$forEach$iv":Ljava/lang/Iterable;
    .end local v22    # "$i$f$forEach":I
    .local v1, "$this$forEach$iv":Ljava/lang/Iterable;
    .restart local v2    # "$i$f$forEach":I
    .restart local v25    # "colorRow":Landroid/widget/LinearLayout;
    .restart local v27    # "hex":Landroid/widget/EditText;
    :cond_1
    move-object/from16 v18, v1

    move/from16 v22, v2

    move-object/from16 v1, v27

    .line 832
    .end local v2    # "$i$f$forEach":I
    .end local v27    # "hex":Landroid/widget/EditText;
    .local v1, "hex":Landroid/widget/EditText;
    sget v0, Lcom/moran/reader/R$id;->hexApply:I

    move-object/from16 v2, v21

    .end local v21    # "v":Landroid/view/View;
    .local v2, "v":Landroid/view/View;
    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v3, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda27;

    invoke-direct {v3, v8, v1}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda27;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 836
    sget v0, Lcom/moran/reader/R$id;->quoteApply:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    new-instance v3, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda28;

    move-object/from16 v5, v26

    move-object/from16 v4, v30

    .end local v26    # "quoteHex":Landroid/widget/EditText;
    .end local v30    # "quoteSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    .local v4, "quoteSwitch":Lcom/google/android/material/switchmaterial/SwitchMaterial;
    .local v5, "quoteHex":Landroid/widget/EditText;
    invoke-direct {v3, v8, v5, v4}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda28;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Lcom/google/android/material/switchmaterial/SwitchMaterial;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 848
    sget v0, Lcom/moran/reader/R$id;->paletteRow:I

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    move-object/from16 v3, v19

    invoke-static {v0, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/LinearLayout;

    .line 849
    .local v0, "paletteRow":Landroid/widget/LinearLayout;
    invoke-direct {v8, v0}, Lcom/moran/reader/ReaderActivity;->fillPalette(Landroid/widget/LinearLayout;)V

    .line 850
    sget v3, Lcom/moran/reader/R$id;->shuffleColors:I

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/Button;

    new-instance v6, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda1;

    invoke-direct {v6, v8, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda1;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/LinearLayout;)V

    invoke-virtual {v3, v6}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 852
    move-object/from16 v0, v8
    move-object v1, v2
    move-object/from16 v3, v16
    invoke-static {v0, v1, v3}, Lcom/moran/reader/V2ReaderMenu;->installSettings(Landroid/app/Activity;Landroid/view/View;Lcom/google/android/material/bottomsheet/BottomSheetDialog;)V

    invoke-virtual/range {v16 .. v16}, Lcom/google/android/material/bottomsheet/BottomSheetDialog;->show()V

    .line 853
    return-void
.end method

.method private static final showSettings$lambda$38(Lcom/moran/reader/ReaderActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "checked"    # Z

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 775
    if-eqz p2, :cond_0

    const-string p1, "scroll"

    goto :goto_0

    :cond_0
    const-string p1, "page"

    :goto_0
    iput-object p1, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    .line 776
    invoke-static {p0}, Lcom/moran/reader/ReaderActivity;->showSettings$reload(Lcom/moran/reader/ReaderActivity;)V

    .line 777
    return-void
.end method

.method private static final showSettings$lambda$39(Lcom/moran/reader/ReaderActivity;Landroid/widget/CompoundButton;Z)V
    .locals 0
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "checked"    # Z

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 779
    iput-boolean p2, p0, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    .line 780
    invoke-static {p0}, Lcom/moran/reader/ReaderActivity;->showSettings$reload(Lcom/moran/reader/ReaderActivity;)V

    .line 781
    return-void
.end method

.method private static final showSettings$lambda$42$lambda$41(Ljava/lang/String;Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 1
    .param p0, "$c"    # Ljava/lang/String;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "$hex"    # Landroid/widget/EditText;
    .param p3, "it"    # Landroid/view/View;

    const-string v0, "$c"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$hex"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 829
    invoke-static {p1, p2, p0}, Lcom/moran/reader/ReaderActivity;->showSettings$setBg(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    return-void
.end method

.method private static final showSettings$lambda$43(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Landroid/view/View;)V
    .locals 2
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$hex"    # Landroid/widget/EditText;
    .param p2, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$hex"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 833
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->normalizeHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 834
    .local v0, "norm":Ljava/lang/String;
    if-nez v0, :cond_0

    const-string v1, "\u989c\u8272\u683c\u5f0f\u5e94\u4e3a #RRGGBB"

    invoke-direct {p0, v1}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, p1, v0}, Lcom/moran/reader/ReaderActivity;->showSettings$setBg(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Ljava/lang/String;)V

    .line 835
    :goto_0
    return-void
.end method

.method private static final showSettings$lambda$44(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Lcom/google/android/material/switchmaterial/SwitchMaterial;Landroid/view/View;)V
    .locals 2
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$quoteHex"    # Landroid/widget/EditText;
    .param p2, "$quoteSwitch"    # Lcom/google/android/material/switchmaterial/SwitchMaterial;
    .param p3, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$quoteHex"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$quoteSwitch"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 837
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->normalizeHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 838
    .local v0, "norm":Ljava/lang/String;
    if-nez v0, :cond_0

    .line 839
    const-string v1, "\u989c\u8272\u683c\u5f0f\u5e94\u4e3a #RRGGBB"

    invoke-direct {p0, v1}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    goto :goto_0

    .line 841
    :cond_0
    iput-object v0, p0, Lcom/moran/reader/ReaderActivity;->quoteColor:Ljava/lang/String;

    .line 842
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/moran/reader/ReaderActivity;->quoteOn:Z

    .line 843
    invoke-virtual {p2, v1}, Lcom/google/android/material/switchmaterial/SwitchMaterial;->setChecked(Z)V

    .line 844
    invoke-static {p0}, Lcom/moran/reader/ReaderActivity;->showSettings$reload(Lcom/moran/reader/ReaderActivity;)V

    .line 846
    :goto_0
    return-void
.end method

.method private static final showSettings$lambda$45(Lcom/moran/reader/ReaderActivity;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 1
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$paletteRow"    # Landroid/widget/LinearLayout;
    .param p2, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$paletteRow"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 850
    invoke-direct {p0, p1}, Lcom/moran/reader/ReaderActivity;->fillPalette(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private static final showSettings$reload(Lcom/moran/reader/ReaderActivity;)V
    .locals 4
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;

    .line 768
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->currentFrac()F

    move-result v0

    .line 769
    .local v0, "frac":F
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->saveSettings()V

    .line 770
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moran/reader/ReaderActivity;->countsReady:Z

    .line 771
    iget v2, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    invoke-direct {p0, v2, v1, v3}, Lcom/moran/reader/ReaderActivity;->openChapter(IZLjava/lang/Float;)V

    .line 772
    return-void
.end method

.method private static final showSettings$setBg(Lcom/moran/reader/ReaderActivity;Landroid/widget/EditText;Ljava/lang/String;)V
    .locals 1
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "hex"    # Landroid/widget/EditText;
    .param p2, "c"    # Ljava/lang/String;

    .line 819
    iput-object p2, p0, Lcom/moran/reader/ReaderActivity;->bgColor:Ljava/lang/String;

    .line 820
    move-object v0, p2

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 821
    invoke-static {p0}, Lcom/moran/reader/ReaderActivity;->showSettings$reload(Lcom/moran/reader/ReaderActivity;)V

    .line 822
    return-void
.end method

.method private static final showSettings$showValues(Landroid/widget/TextView;Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 3
    .param p0, "fontVal"    # Landroid/widget/TextView;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "lineVal"    # Landroid/widget/TextView;
    .param p3, "marginVal"    # Landroid/widget/TextView;
    .param p4, "topVal"    # Landroid/widget/TextView;
    .param p5, "bottomVal"    # Landroid/widget/TextView;

    .line 749
    iget v0, p1, Lcom/moran/reader/ReaderActivity;->fontSize:F

    float-to-int v0, v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "sp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 750
    sget-object v0, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, p1, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {v1, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%.2f \u500d"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "format(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 751
    iget v0, p1, Lcom/moran/reader/ReaderActivity;->marginDp:I

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "dp"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 752
    iget v0, p1, Lcom/moran/reader/ReaderActivity;->marginTopDp:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 753
    iget v0, p1, Lcom/moran/reader/ReaderActivity;->marginBottomDp:I

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 754
    return-void
.end method

.method private final showTextActionsFor(II)V
    .locals 30
    .param p1, "chapterIndex"    # I
    .param p2, "off0"    # I

    .line 914
    move-object/from16 v8, p0

    iget-object v0, v8, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    move/from16 v9, p1

    invoke-static {v0, v9}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/moran/reader/ReaderActivity$Chap;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    move-object v7, v0

    .line 915
    .local v7, "full":Ljava/lang/String;
    move-object v0, v7

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 916
    :cond_1
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    move/from16 v6, p2

    invoke-static {v6, v2, v0}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v22

    .line 917
    .local v22, "off":I
    move/from16 v0, v22

    move v5, v0

    .line 918
    .local v5, "pa":I
    :goto_0
    const/16 v0, 0xa

    if-lez v5, :cond_2

    add-int/lit8 v3, v5, -0x1

    invoke-virtual {v7, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v0, :cond_2

    add-int/lit8 v5, v5, -0x1

    goto :goto_0

    .line 919
    :cond_2
    move/from16 v3, v22

    move v4, v3

    .line 920
    .local v4, "pb":I
    :goto_1
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v4, v3, :cond_3

    invoke-virtual {v7, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v3, v0, :cond_3

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 922
    :cond_3
    const/16 v3, 0x9c4

    .line 923
    .local v3, "chunk":I
    new-instance v0, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v0}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    .line 924
    .local v0, "winStart":Lkotlin/jvm/internal/Ref$IntRef;
    if-le v5, v3, :cond_5

    .line 925
    move-object v10, v7

    check-cast v10, Ljava/lang/CharSequence;

    sub-int v12, v5, v3

    const/4 v14, 0x4

    const/4 v15, 0x0

    const/16 v11, 0xa

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v10

    .line 926
    .local v10, "idx":I
    if-gez v10, :cond_4

    move v11, v2

    goto :goto_2

    :cond_4
    add-int/lit8 v11, v10, 0x1

    :goto_2
    iput v11, v0, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 928
    .end local v10    # "idx":I
    :cond_5
    new-instance v10, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v15, v10

    .local v15, "winEnd":Lkotlin/jvm/internal/Ref$IntRef;
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v10

    iput v10, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 929
    add-int v10, v4, v3

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_7

    .line 930
    move-object/from16 v16, v7

    check-cast v16, Ljava/lang/CharSequence;

    add-int v18, v4, v3

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v17, 0xa

    const/16 v19, 0x0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v10

    .line 931
    .restart local v10    # "idx":I
    if-gez v10, :cond_6

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    goto :goto_3

    :cond_6
    move v11, v10

    :goto_3
    iput v11, v15, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 934
    .end local v10    # "idx":I
    :cond_7
    new-instance v10, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v14, v10

    .local v14, "absSelA":Lkotlin/jvm/internal/Ref$IntRef;
    iput v5, v14, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 935
    new-instance v10, Lkotlin/jvm/internal/Ref$IntRef;

    invoke-direct {v10}, Lkotlin/jvm/internal/Ref$IntRef;-><init>()V

    move-object v13, v10

    .local v13, "absSelB":Lkotlin/jvm/internal/Ref$IntRef;
    iput v4, v13, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 937
    new-instance v10, Landroid/widget/TextView;

    move-object v11, v8

    check-cast v11, Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v11, v10

    .local v11, "$this$showTextActionsFor_u24lambda_u2454":Landroid/widget/TextView;
    const/4 v12, 0x0

    .line 938
    .local v12, "$i$a$-apply-ReaderActivity$showTextActionsFor$tv$1":I
    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v11, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 939
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 940
    const/16 v2, 0x18

    const/16 v1, 0x10

    invoke-virtual {v11, v2, v1, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 941
    nop

    .line 937
    .end local v11    # "$this$showTextActionsFor_u24lambda_u2454":Landroid/widget/TextView;
    .end local v12    # "$i$a$-apply-ReaderActivity$showTextActionsFor$tv$1":I
    move-object/from16 v23, v10

    .line 942
    .local v23, "tv":Landroid/widget/TextView;
    new-instance v1, Landroid/widget/TextView;

    move-object v10, v8

    check-cast v10, Landroid/content/Context;

    invoke-direct {v1, v10}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    move-object v10, v1

    .local v10, "$this$showTextActionsFor_u24lambda_u2455":Landroid/widget/TextView;
    const/4 v11, 0x0

    .line 943
    .local v11, "$i$a$-apply-ReaderActivity$showTextActionsFor$hint$1":I
    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 944
    const v12, -0x777778

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTextColor(I)V

    .line 945
    const/16 v12, 0xc

    move/from16 v24, v4

    const/4 v4, 0x0

    .end local v4    # "pb":I
    .local v24, "pb":I
    invoke-virtual {v10, v2, v4, v2, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 946
    nop

    .line 942
    .end local v10    # "$this$showTextActionsFor_u24lambda_u2455":Landroid/widget/TextView;
    .end local v11    # "$i$a$-apply-ReaderActivity$showTextActionsFor$hint$1":I
    move-object/from16 v25, v1

    .line 947
    .local v25, "hint":Landroid/widget/TextView;
    new-instance v1, Landroid/widget/Button;

    move-object v2, v8

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v2, v1

    .line 1197
    .local v2, "$this$showTextActionsFor_u24lambda_u2456":Landroid/widget/Button;
    const/4 v4, 0x0

    .line 947
    .local v4, "$i$a$-apply-ReaderActivity$showTextActionsFor$upBtn$1":I
    const-string v10, "\u2191 \u52a0\u8f7d\u4e0a\u6587"

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v2, v10}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .end local v2    # "$this$showTextActionsFor_u24lambda_u2456":Landroid/widget/Button;
    .end local v4    # "$i$a$-apply-ReaderActivity$showTextActionsFor$upBtn$1":I
    move-object v4, v1

    .line 948
    .local v4, "upBtn":Landroid/widget/Button;
    new-instance v1, Landroid/widget/Button;

    move-object v2, v8

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    move-object v2, v1

    .line 1197
    .local v2, "$this$showTextActionsFor_u24lambda_u2457":Landroid/widget/Button;
    const/4 v10, 0x0

    .line 948
    .local v10, "$i$a$-apply-ReaderActivity$showTextActionsFor$downBtn$1":I
    const-string v11, "\u2193 \u52a0\u8f7d\u4e0b\u6587"

    check-cast v11, Ljava/lang/CharSequence;

    invoke-virtual {v2, v11}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    .line 949
    .end local v10    # "$i$a$-apply-ReaderActivity$showTextActionsFor$downBtn$1":I
    .local v2, "downBtn":Landroid/widget/Button;
    new-instance v1, Landroid/widget/ScrollView;

    move-object v10, v8

    check-cast v10, Landroid/content/Context;

    invoke-direct {v1, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    move-object v10, v1

    .line 1197
    .local v10, "$this$showTextActionsFor_u24lambda_u2458":Landroid/widget/ScrollView;
    const/4 v11, 0x0

    .line 949
    .local v11, "$i$a$-apply-ReaderActivity$showTextActionsFor$sc$1":I
    move-object/from16 v12, v23

    check-cast v12, Landroid/view/View;

    invoke-virtual {v10, v12}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .end local v10    # "$this$showTextActionsFor_u24lambda_u2458":Landroid/widget/ScrollView;
    .end local v11    # "$i$a$-apply-ReaderActivity$showTextActionsFor$sc$1":I
    move-object/from16 v26, v1

    .line 950
    .local v26, "sc":Landroid/widget/ScrollView;
    new-instance v1, Landroid/widget/LinearLayout;

    move-object v10, v8

    check-cast v10, Landroid/content/Context;

    invoke-direct {v1, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move-object v10, v1

    .local v10, "$this$showTextActionsFor_u24lambda_u2459":Landroid/widget/LinearLayout;
    const/4 v11, 0x0

    .line 951
    .local v11, "$i$a$-apply-ReaderActivity$showTextActionsFor$col$1":I
    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 952
    move-object v12, v4

    check-cast v12, Landroid/view/View;

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 953
    nop

    .line 954
    move-object/from16 v12, v26

    check-cast v12, Landroid/view/View;

    .line 955
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    .line 956
    nop

    .line 957
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->getResources()Landroid/content/res/Resources;

    move-result-object v16

    invoke-virtual/range {v16 .. v16}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v9

    iget v9, v9, Landroid/util/DisplayMetrics;->heightPixels:I

    move-object/from16 v17, v13

    move-object/from16 v16, v14

    .end local v13    # "absSelB":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v14    # "absSelA":Lkotlin/jvm/internal/Ref$IntRef;
    .local v16, "absSelA":Lkotlin/jvm/internal/Ref$IntRef;
    .local v17, "absSelB":Lkotlin/jvm/internal/Ref$IntRef;
    int-to-double v13, v9

    const-wide/high16 v18, 0x3fe0000000000000L    # 0.5

    mul-double v13, v13, v18

    double-to-int v9, v13

    .line 955
    const/4 v13, -0x1

    invoke-direct {v6, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    check-cast v6, Landroid/view/ViewGroup$LayoutParams;

    .line 953
    invoke-virtual {v10, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    move-object v6, v2

    check-cast v6, Landroid/view/View;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 961
    move-object/from16 v6, v25

    check-cast v6, Landroid/view/View;

    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 962
    nop

    .line 950
    .end local v10    # "$this$showTextActionsFor_u24lambda_u2459":Landroid/widget/LinearLayout;
    .end local v11    # "$i$a$-apply-ReaderActivity$showTextActionsFor$col$1":I
    move-object v9, v1

    .line 991
    .local v9, "col":Landroid/widget/LinearLayout;
    new-instance v1, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda14;

    move-object v10, v1

    move-object v11, v0

    move-object v12, v7

    move-object/from16 v27, v17

    .end local v17    # "absSelB":Lkotlin/jvm/internal/Ref$IntRef;
    .local v27, "absSelB":Lkotlin/jvm/internal/Ref$IntRef;
    move v13, v3

    move-object/from16 v28, v16

    .end local v16    # "absSelA":Lkotlin/jvm/internal/Ref$IntRef;
    .local v28, "absSelA":Lkotlin/jvm/internal/Ref$IntRef;
    move-object/from16 v14, v23

    move-object/from16 v29, v15

    .end local v15    # "winEnd":Lkotlin/jvm/internal/Ref$IntRef;
    .local v29, "winEnd":Lkotlin/jvm/internal/Ref$IntRef;
    move-object/from16 v15, v28

    move-object/from16 v16, v27

    move-object/from16 v17, v29

    move-object/from16 v18, v25

    move-object/from16 v19, v4

    move-object/from16 v20, v2

    move-object/from16 v21, v26

    invoke-direct/range {v10 .. v21}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda14;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;)V

    invoke-virtual {v4, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 998
    new-instance v1, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda15;

    move-object v10, v1

    move-object/from16 v11, v28

    move-object/from16 v13, v29

    move v14, v3

    move-object/from16 v15, v23

    move-object/from16 v16, v0

    move-object/from16 v17, v27

    invoke-direct/range {v10 .. v21}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda15;-><init>(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;)V

    invoke-virtual {v2, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1006
    move-object/from16 v10, v23

    move-object v11, v7

    move-object v12, v0

    move-object/from16 v14, v25

    move-object/from16 v15, v28

    move-object/from16 v16, v27

    move-object/from16 v17, v4

    move-object/from16 v18, v2

    move-object/from16 v19, v26

    move/from16 v20, v5

    invoke-static/range {v10 .. v20}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$render(Landroid/widget/TextView;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;I)V

    .line 1008
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v6, v8

    check-cast v6, Landroid/content/Context;

    invoke-direct {v1, v6}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1009
    const-string v6, "\u9009\u62e9\u6587\u5b57\uff08\u62d6\u4e24\u7aef\u5706\u70b9\u9009\u62e9\uff09"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v1, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1010
    move-object v6, v9

    check-cast v6, Landroid/view/View;

    invoke-virtual {v1, v6}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1011
    const-string v6, "\u590d\u5236"

    check-cast v6, Ljava/lang/CharSequence;

    const/4 v10, 0x0

    invoke-virtual {v1, v6, v10}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1012
    const-string v6, "\u6536\u85cf"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v1, v6, v10}, Landroidx/appcompat/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1013
    const-string v6, "\u5173\u95ed"

    check-cast v6, Ljava/lang/CharSequence;

    invoke-virtual {v1, v6, v10}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1014
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object v1

    const-string v6, "create(...)"

    invoke-static {v1, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1008
    move-object v10, v1

    .line 1015
    .local v10, "dlg":Landroidx/appcompat/app/AlertDialog;
    new-instance v11, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda16;

    .end local v0    # "winStart":Lkotlin/jvm/internal/Ref$IntRef;
    .local v12, "winStart":Lkotlin/jvm/internal/Ref$IntRef;
    move-object v0, v11

    move-object v13, v2

    .end local v2    # "downBtn":Landroid/widget/Button;
    .local v13, "downBtn":Landroid/widget/Button;
    move-object/from16 v2, p0

    move v14, v3

    .end local v3    # "chunk":I
    .local v14, "chunk":I
    move-object v3, v7

    move-object/from16 v16, v4

    move/from16 v15, v24

    .end local v4    # "upBtn":Landroid/widget/Button;
    .end local v24    # "pb":I
    .local v15, "pb":I
    .local v16, "upBtn":Landroid/widget/Button;
    move-object/from16 v4, v28

    move/from16 v17, v5

    .end local v5    # "pa":I
    .local v17, "pa":I
    move-object/from16 v5, v27

    move-object/from16 v6, v23

    move-object/from16 v18, v7

    .end local v7    # "full":Ljava/lang/String;
    .local v18, "full":Ljava/lang/String;
    move-object v7, v12

    invoke-direct/range {v0 .. v7}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda16;-><init>(Landroidx/appcompat/app/AlertDialog;Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;)V

    invoke-virtual {v10, v11}, Landroidx/appcompat/app/AlertDialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    .line 1029
    invoke-virtual {v10}, Landroidx/appcompat/app/AlertDialog;->show()V

    .line 1030
    return-void

    .line 914
    .end local v9    # "col":Landroid/widget/LinearLayout;
    .end local v10    # "dlg":Landroidx/appcompat/app/AlertDialog;
    .end local v12    # "winStart":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v13    # "downBtn":Landroid/widget/Button;
    .end local v14    # "chunk":I
    .end local v15    # "pb":I
    .end local v16    # "upBtn":Landroid/widget/Button;
    .end local v17    # "pa":I
    .end local v18    # "full":Ljava/lang/String;
    .end local v22    # "off":I
    .end local v23    # "tv":Landroid/widget/TextView;
    .end local v25    # "hint":Landroid/widget/TextView;
    .end local v26    # "sc":Landroid/widget/ScrollView;
    .end local v27    # "absSelB":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v28    # "absSelA":Lkotlin/jvm/internal/Ref$IntRef;
    .end local v29    # "winEnd":Lkotlin/jvm/internal/Ref$IntRef;
    :cond_8
    :goto_4
    return-void
.end method

.method private static final showTextActionsFor$lambda$61(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 22
    .param p0, "$winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p1, "$full"    # Ljava/lang/String;
    .param p2, "$chunk"    # I
    .param p3, "$tv"    # Landroid/widget/TextView;
    .param p4, "$absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p5, "$absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p6, "$winEnd"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p7, "$hint"    # Landroid/widget/TextView;
    .param p8, "$upBtn"    # Landroid/widget/Button;
    .param p9, "$downBtn"    # Landroid/widget/Button;
    .param p10, "$sc"    # Landroid/widget/ScrollView;
    .param p11, "it"    # Landroid/view/View;

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move/from16 v13, p2

    move-object/from16 v14, p3

    move-object/from16 v15, p4

    move-object/from16 v10, p5

    const-string v0, "$winStart"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$full"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tv"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelA"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelB"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winEnd"

    move-object/from16 v9, p6

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$hint"

    move-object/from16 v8, p7

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$upBtn"

    move-object/from16 v7, p8

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$downBtn"

    move-object/from16 v6, p9

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$sc"

    move-object/from16 v5, p10

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 992
    invoke-static {v14, v15, v11, v10}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$persistSelection(Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;)V

    .line 993
    iget v4, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 994
    .local v4, "anchor":I
    move-object/from16 v16, v12

    check-cast v16, Ljava/lang/CharSequence;

    iget v0, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int/2addr v0, v13

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v18

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v17, 0xa

    const/16 v19, 0x0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->lastIndexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v16

    .line 995
    .local v16, "idx":I
    iget v0, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    if-le v0, v13, :cond_1

    if-gez v16, :cond_0

    goto :goto_0

    :cond_0
    add-int/lit8 v1, v16, 0x1

    :cond_1
    :goto_0
    iput v1, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 996
    move-object/from16 v0, p3

    move-object/from16 v1, p1

    move-object/from16 v2, p0

    move-object/from16 v3, p6

    move/from16 v17, v4

    .end local v4    # "anchor":I
    .local v17, "anchor":I
    move-object/from16 v4, p7

    move-object/from16 v5, p4

    move-object/from16 v6, p5

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move/from16 v10, v17

    invoke-static/range {v0 .. v10}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$render(Landroid/widget/TextView;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;I)V

    .line 997
    return-void
.end method

.method private static final showTextActionsFor$lambda$62(Lkotlin/jvm/internal/Ref$IntRef;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;ILandroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;Landroid/view/View;)V
    .locals 22
    .param p0, "$absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p1, "$full"    # Ljava/lang/String;
    .param p2, "$winEnd"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "$chunk"    # I
    .param p4, "$tv"    # Landroid/widget/TextView;
    .param p5, "$winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p6, "$absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p7, "$hint"    # Landroid/widget/TextView;
    .param p8, "$upBtn"    # Landroid/widget/Button;
    .param p9, "$downBtn"    # Landroid/widget/Button;
    .param p10, "$sc"    # Landroid/widget/ScrollView;
    .param p11, "it"    # Landroid/view/View;

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move-object/from16 v13, p2

    move-object/from16 v14, p4

    move-object/from16 v15, p5

    move-object/from16 v10, p6

    const-string v0, "$absSelA"

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$full"

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winEnd"

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tv"

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winStart"

    invoke-static {v15, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelB"

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$hint"

    move-object/from16 v9, p7

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$upBtn"

    move-object/from16 v8, p8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$downBtn"

    move-object/from16 v7, p9

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$sc"

    move-object/from16 v6, p10

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 999
    invoke-static {v14, v11, v15, v10}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$persistSelection(Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;)V

    .line 1000
    iget v5, v11, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1001
    .local v5, "anchor":I
    move-object/from16 v16, v12

    check-cast v16, Ljava/lang/CharSequence;

    iget v0, v13, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    add-int v0, v0, p3

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Lkotlin/ranges/RangesKt;->coerceAtMost(II)I

    move-result v18

    const/16 v20, 0x4

    const/16 v21, 0x0

    const/16 v17, 0xa

    const/16 v19, 0x0

    invoke-static/range {v16 .. v21}, Lkotlin/text/StringsKt;->indexOf$default(Ljava/lang/CharSequence;CIZILjava/lang/Object;)I

    move-result v16

    .line 1002
    .local v16, "idx":I
    iget v0, v13, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1

    if-gez v16, :cond_0

    goto :goto_0

    :cond_0
    move/from16 v0, v16

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v0

    :goto_1
    iput v0, v13, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 1003
    move-object/from16 v0, p4

    move-object/from16 v1, p1

    move-object/from16 v2, p5

    move-object/from16 v3, p2

    move-object/from16 v4, p7

    move/from16 v17, v5

    .end local v5    # "anchor":I
    .local v17, "anchor":I
    move-object/from16 v5, p0

    move-object/from16 v6, p6

    move-object/from16 v7, p8

    move-object/from16 v8, p9

    move-object/from16 v9, p10

    move/from16 v10, v17

    invoke-static/range {v0 .. v10}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$render(Landroid/widget/TextView;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;I)V

    .line 1004
    return-void
.end method

.method private static final showTextActionsFor$lambda$65(Landroidx/appcompat/app/AlertDialog;Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/content/DialogInterface;)V
    .locals 16
    .param p0, "$dlg"    # Landroidx/appcompat/app/AlertDialog;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "$full"    # Ljava/lang/String;
    .param p3, "$absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p4, "$absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p5, "$tv"    # Landroid/widget/TextView;
    .param p6, "$winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p7, "it"    # Landroid/content/DialogInterface;

    move-object/from16 v8, p0

    const-string v0, "$dlg"

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    move-object/from16 v9, p1

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$full"

    move-object/from16 v10, p2

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelA"

    move-object/from16 v11, p3

    invoke-static {v11, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelB"

    move-object/from16 v12, p4

    invoke-static {v12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tv"

    move-object/from16 v13, p5

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winStart"

    move-object/from16 v14, p6

    invoke-static {v14, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1016
    const/4 v0, -0x1

    invoke-virtual {v8, v0}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v15

    new-instance v7, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda19;

    move-object v0, v7

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move-object/from16 v5, p0

    move-object/from16 v6, p5

    move-object v9, v7

    move-object/from16 v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda19;-><init>(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;)V

    invoke-virtual {v15, v9}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1022
    const/4 v0, -0x3

    invoke-virtual {v8, v0}, Landroidx/appcompat/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v9

    new-instance v15, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda20;

    move-object v0, v15

    invoke-direct/range {v0 .. v7}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda20;-><init>(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;)V

    invoke-virtual {v9, v15}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1028
    return-void
.end method

.method private static final showTextActionsFor$lambda$65$lambda$63(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V
    .locals 2
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$full"    # Ljava/lang/String;
    .param p2, "$absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "$absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p4, "$dlg"    # Landroidx/appcompat/app/AlertDialog;
    .param p5, "$tv"    # Landroid/widget/TextView;
    .param p6, "$winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p7, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$full"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelA"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelB"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dlg"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tv"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winStart"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1017
    invoke-static {p5, p2, p6, p3}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$persistSelection(Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;)V

    .line 1018
    iget v0, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v1, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-direct {p0, p1, v0, v1}, Lcom/moran/reader/ReaderActivity;->selectedFrom(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->copyText(Ljava/lang/String;)V

    .line 1019
    const-string v0, "\u5df2\u590d\u5236"

    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 1020
    invoke-virtual {p4}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1021
    return-void
.end method

.method private static final showTextActionsFor$lambda$65$lambda$64(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroidx/appcompat/app/AlertDialog;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Landroid/view/View;)V
    .locals 2
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p1, "$full"    # Ljava/lang/String;
    .param p2, "$absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "$absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p4, "$dlg"    # Landroidx/appcompat/app/AlertDialog;
    .param p5, "$tv"    # Landroid/widget/TextView;
    .param p6, "$winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p7, "it"    # Landroid/view/View;

    const-string v0, "this$0"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$full"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelA"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$absSelB"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$dlg"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$tv"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winStart"

    invoke-static {p6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1023
    invoke-static {p5, p2, p6, p3}, Lcom/moran/reader/ReaderActivity;->showTextActionsFor$persistSelection(Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;)V

    .line 1024
    iget v0, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v1, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-direct {p0, p1, v0, v1}, Lcom/moran/reader/ReaderActivity;->selectedFrom(Ljava/lang/String;II)Ljava/lang/String;

    move-result-object v0

    .line 1025
    .local v0, "sel":Ljava/lang/String;
    invoke-virtual {p4}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    .line 1026
    invoke-direct {p0, v0}, Lcom/moran/reader/ReaderActivity;->chooseFavorite(Ljava/lang/String;)V

    .line 1027
    return-void
.end method

.method private static final showTextActionsFor$persistSelection(Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;)V
    .locals 4
    .param p0, "tv"    # Landroid/widget/TextView;
    .param p1, "absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p2, "winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;

    .line 965
    invoke-virtual {p0}, Landroid/widget/TextView;->getSelectionStart()I

    move-result v0

    .line 966
    .local v0, "st":I
    invoke-virtual {p0}, Landroid/widget/TextView;->getSelectionEnd()I

    move-result v1

    .line 967
    .local v1, "en":I
    if-ltz v0, :cond_0

    if-ltz v1, :cond_0

    .line 968
    iget v2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p1, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 969
    iget v2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    add-int/2addr v2, v3

    iput v2, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    .line 971
    :cond_0
    return-void
.end method

.method private static final showTextActionsFor$render(Landroid/widget/TextView;Ljava/lang/String;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/TextView;Lkotlin/jvm/internal/Ref$IntRef;Lkotlin/jvm/internal/Ref$IntRef;Landroid/widget/Button;Landroid/widget/Button;Landroid/widget/ScrollView;I)V
    .locals 5
    .param p0, "tv"    # Landroid/widget/TextView;
    .param p1, "full"    # Ljava/lang/String;
    .param p2, "winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "winEnd"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p4, "hint"    # Landroid/widget/TextView;
    .param p5, "absSelA"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p6, "absSelB"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p7, "upBtn"    # Landroid/widget/Button;
    .param p8, "downBtn"    # Landroid/widget/Button;
    .param p9, "sc"    # Landroid/widget/ScrollView;
    .param p10, "anchor"    # I

    .line 974
    iget v0, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v1, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "substring(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 975
    iget v0, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v1, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u5df2\u52a0\u8f7d "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " \u5b57 / \u5168\u7ae0 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " \u5b57"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 976
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    instance-of v1, v0, Landroid/text/Spannable;

    if-eqz v1, :cond_0

    check-cast v0, Landroid/text/Spannable;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 977
    .local v0, "sp2":Landroid/text/Spannable;
    :goto_0
    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 978
    iget v2, p5, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v3, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int/2addr v2, v3

    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v3

    invoke-static {v2, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    .line 979
    .local v2, "a":I
    iget v3, p6, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    iget v4, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int/2addr v3, v4

    invoke-interface {v0}, Landroid/text/Spannable;->length()I

    move-result v4

    invoke-static {v3, v1, v4}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v3

    .line 980
    .local v3, "b":I
    if-eq v2, v3, :cond_1

    invoke-static {v0, v2, v3}, Landroid/text/Selection;->setSelection(Landroid/text/Spannable;II)V

    .line 982
    .end local v2    # "a":I
    .end local v3    # "b":I
    :cond_1
    iget v2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    const/4 v3, 0x1

    if-lez v2, :cond_2

    move v2, v3

    goto :goto_1

    :cond_2
    move v2, v1

    :goto_1
    invoke-virtual {p7, v2}, Landroid/widget/Button;->setEnabled(Z)V

    .line 983
    iget v2, p3, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v2, v4, :cond_3

    move v1, v3

    :cond_3
    invoke-virtual {p8, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 984
    new-instance v1, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p10, p2, p9}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;ILkotlin/jvm/internal/Ref$IntRef;Landroid/widget/ScrollView;)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    .line 989
    return-void
.end method

.method private static final showTextActionsFor$render$lambda$60(Landroid/widget/TextView;ILkotlin/jvm/internal/Ref$IntRef;Landroid/widget/ScrollView;)V
    .locals 4
    .param p0, "$tv"    # Landroid/widget/TextView;
    .param p1, "$anchor"    # I
    .param p2, "$winStart"    # Lkotlin/jvm/internal/Ref$IntRef;
    .param p3, "$sc"    # Landroid/widget/ScrollView;

    const-string v0, "$tv"

    invoke-static {p0, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$winStart"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$sc"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 985
    invoke-virtual {p0}, Landroid/widget/TextView;->requestFocus()Z

    .line 986
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget v2, p2, Lkotlin/jvm/internal/Ref$IntRef;->element:I

    sub-int v2, p1, v2

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->length()I

    move-result v3

    invoke-static {v2, v1, v3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v1

    .line 987
    .local v0, "line":I
    :goto_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getLayout()Landroid/text/Layout;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-virtual {v2, v0}, Landroid/text/Layout;->getLineTop(I)I

    move-result v2

    goto :goto_1

    :cond_1
    move v2, v1

    :goto_1
    invoke-static {v2, v1}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    invoke-virtual {p3, v1, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 988
    return-void
.end method

.method private final showToc()V
    .locals 9

    .line 1186
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    check-cast v0, Ljava/lang/Iterable;

    .local v0, "$this$map$iv":Ljava/lang/Iterable;
    const/4 v1, 0x0

    .line 1247
    .local v1, "$i$f$map":I
    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0xa

    invoke-static {v0, v3}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .local v2, "destination$iv$iv":Ljava/util/Collection;
    move-object v3, v0

    .local v3, "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    const/4 v4, 0x0

    .line 1248
    .local v4, "$i$f$mapTo":I
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    .line 1249
    .local v6, "item$iv$iv":Ljava/lang/Object;
    move-object v7, v6

    check-cast v7, Lcom/moran/reader/ReaderActivity$Chap;

    .local v7, "it":Lcom/moran/reader/ReaderActivity$Chap;
    const/4 v8, 0x0

    .line 1186
    .local v8, "$i$a$-map-ReaderActivity$showToc$titles$1":I
    invoke-virtual {v7}, Lcom/moran/reader/ReaderActivity$Chap;->getTitle()Ljava/lang/String;

    move-result-object v7

    .line 1249
    .end local v7    # "it":Lcom/moran/reader/ReaderActivity$Chap;
    .end local v8    # "$i$a$-map-ReaderActivity$showToc$titles$1":I
    invoke-interface {v2, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1250
    .end local v6    # "item$iv$iv":Ljava/lang/Object;
    :cond_0
    nop

    .end local v2    # "destination$iv$iv":Ljava/util/Collection;
    .end local v3    # "$this$mapTo$iv$iv":Ljava/lang/Iterable;
    .end local v4    # "$i$f$mapTo":I
    check-cast v2, Ljava/util/List;

    .line 1247
    nop

    .end local v0    # "$this$map$iv":Ljava/lang/Iterable;
    .end local v1    # "$i$f$map":I
    check-cast v2, Ljava/util/Collection;

    .line 1186
    move-object v0, v2

    .local v0, "$this$toTypedArray$iv":Ljava/util/Collection;
    const/4 v1, 0x0

    .line 1251
    .local v1, "$i$f$toTypedArray":I
    nop

    .line 1252
    .local v2, "thisCollection$iv":Ljava/util/Collection;
    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    .line 1186
    .end local v0    # "$this$toTypedArray$iv":Ljava/util/Collection;
    .end local v1    # "$i$f$toTypedArray":I
    .end local v2    # "thisCollection$iv":Ljava/util/Collection;
    check-cast v0, [Ljava/lang/String;

    .line 1187
    .local v0, "titles":[Ljava/lang/String;
    new-instance v1, Landroidx/appcompat/app/AlertDialog$Builder;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1188
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u76ee\u5f55\uff08\u5171 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " \u7ae0\uff09"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1189
    move-object v2, v0

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda9;-><init>(Lcom/moran/reader/ReaderActivity;)V

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1190
    const-string v2, "\u53d6\u6d88"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 1191
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    .line 1192
    return-void
.end method

.method private static final showToc$lambda$81(Lcom/moran/reader/ReaderActivity;Landroid/content/DialogInterface;I)V
    .locals 6
    .param p0, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "which"    # I

    const-string p1, "this$0"

    invoke-static {p0, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1189
    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v0, p0

    move v1, p2

    invoke-static/range {v0 .. v5}, Lcom/moran/reader/ReaderActivity;->openChapter$default(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;ILjava/lang/Object;)V

    return-void
.end method

.method private final spToPx(F)F
    .locals 1
    .param p1, "v"    # F

    .line 359
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr v0, p1

    return v0
.end method

.method private final startCounting()V
    .locals 12

    .line 627
    iget-boolean v0, p0, Lcom/moran/reader/ReaderActivity;->countsReady:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chapterCounts:[I

    array-length v0, v0

    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v0, v1, :cond_0

    return-void

    .line 628
    :cond_0
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->countGen:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/moran/reader/ReaderActivity;->countGen:I

    .line 629
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->countGen:I

    .line 630
    .local v0, "gen":I
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/moran/reader/ReaderActivity;->countsReady:Z

    .line 631
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    const/4 v2, 0x0

    const-string v3, "pageView"

    if-nez v1, :cond_1

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_1
    invoke-virtual {v1}, Lcom/moran/reader/ReaderActivity$PageView;->getWidth()I

    move-result v1

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginPx()I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    sub-int v7, v1, v4

    .line 632
    .local v7, "width":I
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v1, :cond_2

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_2
    move-object v2, v1

    :goto_0
    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$PageView;->getHeight()I

    move-result v1

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginTopPx()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->getMarginBottomPx()I

    move-result v2

    sub-int v8, v1, v2

    .line 633
    .local v8, "height":I
    if-lez v7, :cond_4

    if-gtz v8, :cond_3

    goto :goto_1

    .line 634
    :cond_3
    iget-object v9, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    .line 635
    .local v9, "snapshot":Ljava/util/List;
    new-instance v10, Ljava/lang/Thread;

    .line 654
    new-instance v11, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda18;

    move-object v1, v11

    move-object v2, v9

    move-object v3, p0

    move v4, v8

    move v5, v7

    move v6, v0

    invoke-direct/range {v1 .. v6}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda18;-><init>(Ljava/util/List;Lcom/moran/reader/ReaderActivity;III)V

    .line 635
    invoke-direct {v10, v11}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 654
    invoke-virtual {v10}, Ljava/lang/Thread;->start()V

    .line 655
    return-void

    .line 633
    .end local v9    # "snapshot":Ljava/util/List;
    :cond_4
    :goto_1
    return-void
.end method

.method private static final startCounting$lambda$36(Ljava/util/List;Lcom/moran/reader/ReaderActivity;III)V
    .locals 16
    .param p0, "$snapshot"    # Ljava/util/List;
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "$height"    # I
    .param p3, "$width"    # I
    .param p4, "$gen"    # I

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v0, "$snapshot"

    invoke-static {v1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "this$0"

    invoke-static {v2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 636
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v0

    new-array v3, v0, [I

    .line 637
    .local v3, "counts":[I
    const/4 v0, 0x0

    .local v0, "i":I
    invoke-interface/range {p0 .. p0}, Ljava/util/List;->size()I

    move-result v4

    move v5, v0

    .end local v0    # "i":I
    .local v5, "i":I
    :goto_0
    if-ge v5, v4, :cond_2

    .line 638
    const/4 v6, 0x1

    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    move-object/from16 v0, p1

    .local v0, "$this$startCounting_u24lambda_u2436_u24lambda_u2434":Lcom/moran/reader/ReaderActivity;
    const/4 v7, 0x0

    .line 639
    .local v7, "$i$a$-runCatching-ReaderActivity$startCounting$1$l$1":I
    new-instance v8, Landroid/text/TextPaint;

    invoke-direct {v8, v6}, Landroid/text/TextPaint;-><init>(I)V

    move-object v9, v8

    .line 1197
    .local v9, "$this$startCounting_u24lambda_u2436_u24lambda_u2434_u24lambda_u2433":Landroid/text/TextPaint;
    const/4 v10, 0x0

    .line 639
    .local v10, "$i$a$-apply-ReaderActivity$startCounting$1$l$1$tp$1":I
    iget v11, v0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    invoke-direct {v0, v11}, Lcom/moran/reader/ReaderActivity;->spToPx(F)F

    move-result v11

    invoke-virtual {v9, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-static {v0}, Lcom/moran/reader/FontStore;->getTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-static {v9, v11}, Lcom/moran/reader/FontStore;->applyTypeface(Landroid/graphics/Paint;Landroid/graphics/Typeface;)V

    .line 640
    .end local v9    # "$this$startCounting_u24lambda_u2436_u24lambda_u2434_u24lambda_u2433":Landroid/text/TextPaint;
    .end local v10    # "$i$a$-apply-ReaderActivity$startCounting$1$l$1$tp$1":I
    .local v8, "tp":Landroid/text/TextPaint;
    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v9}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v9}, Lcom/moran/reader/ReaderActivity;->buildSpannable(Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v9

    .line 641
    .local v9, "ss":Landroid/text/SpannableString;
    move-object v10, v9

    check-cast v10, Ljava/lang/CharSequence;

    invoke-virtual {v9}, Landroid/text/SpannableString;->length()I

    move-result v11
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v12, 0x0

    move/from16 v13, p3

    :try_start_1
    invoke-static {v10, v12, v11, v8, v13}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object v10

    .line 642
    iget v11, v0, Lcom/moran/reader/ReaderActivity;->lineHeight:F

    const/high16 v14, 0x3f800000    # 1.0f

    sub-float/2addr v11, v14

    iget v15, v0, Lcom/moran/reader/ReaderActivity;->fontSize:F

    invoke-direct {v0, v15}, Lcom/moran/reader/ReaderActivity;->spToPx(F)F

    move-result v15

    mul-float/2addr v11, v15

    invoke-virtual {v10, v11, v14}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object v10

    .line 643
    const/4 v12, 0x1

    invoke-virtual {v10, v12}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object v10

    .line 644
    invoke-virtual {v10}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object v10

    .line 638
    .end local v0    # "$this$startCounting_u24lambda_u2436_u24lambda_u2434":Lcom/moran/reader/ReaderActivity;
    .end local v7    # "$i$a$-runCatching-ReaderActivity$startCounting$1$l$1":I
    .end local v8    # "tp":Landroid/text/TextPaint;
    .end local v9    # "ss":Landroid/text/SpannableString;
    invoke-static {v10}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    :catchall_1
    move-exception v0

    move/from16 v13, p3

    :goto_1
    sget-object v7, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {v0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 645
    :goto_2
    invoke-static {v0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    const/4 v0, 0x0

    :cond_0
    check-cast v0, Landroid/text/StaticLayout;

    .line 638
    nop

    .line 646
    .local v0, "l":Landroid/text/StaticLayout;
    if-nez v0, :cond_1

    move v7, v6

    move/from16 v6, p2

    goto :goto_3

    :cond_1
    move/from16 v6, p2

    invoke-direct {v2, v0, v6}, Lcom/moran/reader/ReaderActivity;->countPages(Landroid/text/StaticLayout;I)I

    move-result v7

    :goto_3
    aput v7, v3, v5

    .line 637
    .end local v0    # "l":Landroid/text/StaticLayout;
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    move/from16 v6, p2

    move/from16 v13, p3

    .line 648
    .end local v5    # "i":I
    new-instance v0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda17;

    move/from16 v4, p4

    invoke-direct {v0, v4, v2, v3}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda17;-><init>(ILcom/moran/reader/ReaderActivity;[I)V

    invoke-virtual {v2, v0}, Lcom/moran/reader/ReaderActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 654
    return-void
.end method

.method private static final startCounting$lambda$36$lambda$35(ILcom/moran/reader/ReaderActivity;[I)V
    .locals 1
    .param p0, "$gen"    # I
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "$counts"    # [I

    const-string v0, "this$0"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$counts"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 649
    iget v0, p1, Lcom/moran/reader/ReaderActivity;->countGen:I

    if-eq p0, v0, :cond_0

    return-void

    .line 650
    :cond_0
    iput-object p2, p1, Lcom/moran/reader/ReaderActivity;->chapterCounts:[I

    .line 651
    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/moran/reader/ReaderActivity;->countsReady:Z

    .line 652
    invoke-direct {p1}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    .line 653
    return-void
.end method

.method private final toast(Ljava/lang/String;)V
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 696
    move-object v0, p0

    check-cast v0, Landroid/content/Context;

    move-object v1, p1

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private final turnPage(I)V
    .locals 8
    .param p1, "dir"    # I

    .line 606
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 607
    :cond_0
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    add-int/2addr v0, p1

    .line 608
    .local v0, "target":I
    if-gez v0, :cond_2

    .line 609
    iget v1, p0, Lcom/moran/reader/ReaderActivity;->index:I

    if-lez v1, :cond_1

    iget v1, p0, Lcom/moran/reader/ReaderActivity;->index:I

    add-int/lit8 v3, v1, -0x1

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/moran/reader/ReaderActivity;->openChapter$default(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;ILjava/lang/Object;)V

    goto :goto_0

    :cond_1
    const-string v1, "\u5df2\u7ecf\u662f\u7b2c\u4e00\u9875"

    invoke-direct {p0, v1}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 610
    :goto_0
    return-void

    .line 612
    :cond_2
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    invoke-static {v1}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v1

    if-le v0, v1, :cond_4

    .line 613
    iget v1, p0, Lcom/moran/reader/ReaderActivity;->index:I

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result v2

    if-ge v1, v2, :cond_3

    iget v1, p0, Lcom/moran/reader/ReaderActivity;->index:I

    add-int/lit8 v3, v1, 0x1

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v7}, Lcom/moran/reader/ReaderActivity;->openChapter$default(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;ILjava/lang/Object;)V

    goto :goto_1

    :cond_3
    const-string v1, "\u5df2\u7ecf\u662f\u6700\u540e\u4e00\u9875"

    invoke-direct {p0, v1}, Lcom/moran/reader/ReaderActivity;->toast(Ljava/lang/String;)V

    .line 614
    :goto_1
    return-void

    .line 616
    :cond_4
    iput v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    .line 617
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    const/4 v2, 0x0

    const-string v3, "pageView"

    if-nez v1, :cond_5

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_5
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->page:I

    aget v4, v4, v5

    invoke-virtual {v1, v4}, Lcom/moran/reader/ReaderActivity$PageView;->setStartLine(I)V

    .line 618
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v1, :cond_6

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v1, v2

    :cond_6
    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->page:I

    add-int/lit8 v5, v5, 0x1

    if-ltz v5, :cond_7

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v6

    if-gt v5, v6, :cond_7

    aget v4, v4, v5

    goto :goto_3

    .line 1197
    :cond_7
    move v4, v5

    .local v4, "it":I
    const/4 v5, 0x0

    .line 618
    .local v5, "$i$a$-getOrElse-ReaderActivity$turnPage$1":I
    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->layout:Landroid/text/StaticLayout;

    if-eqz v6, :cond_8

    invoke-virtual {v6}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v6

    goto :goto_2

    :cond_8
    const/4 v6, 0x0

    :goto_2
    move v4, v6

    .end local v4    # "it":I
    .end local v5    # "$i$a$-getOrElse-ReaderActivity$turnPage$1":I
    :goto_3
    invoke-virtual {v1, v4}, Lcom/moran/reader/ReaderActivity$PageView;->setEndLine(I)V

    .line 619
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v1, :cond_9

    invoke-static {v3}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_9
    move-object v2, v1

    :goto_4
    invoke-virtual {v2}, Lcom/moran/reader/ReaderActivity$PageView;->invalidate()V

    .line 620
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->updatePageLabel()V

    .line 621
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v1, :cond_a

    .line 1197
    .local v1, "it":Lcom/moran/reader/Book;
    const/4 v2, 0x0

    .line 621
    .local v2, "$i$a$-let-ReaderActivity$turnPage$2":I
    sget-object v3, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v4, p0

    check-cast v4, Landroid/content/Context;

    invoke-virtual {v1}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v5

    iget v6, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->currentFrac()F

    move-result v7

    invoke-virtual {v3, v4, v5, v6, v7}, Lcom/moran/reader/Store;->updateBook(Landroid/content/Context;Ljava/lang/String;IF)V

    .line 622
    .end local v1    # "it":Lcom/moran/reader/Book;
    .end local v2    # "$i$a$-let-ReaderActivity$turnPage$2":I
    :cond_a
    return-void
.end method

.method private final updatePageLabel()V
    .locals 11

    .line 672
    iget-boolean v0, p0, Lcom/moran/reader/ReaderActivity;->menuVisible:Z

    const/4 v1, 0x0

    const-string v2, "pageLabel"

    if-eqz v0, :cond_1

    .line 673
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_0

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 674
    return-void

    .line 676
    :cond_1
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    move-object v0, v1

    :cond_2
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 677
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    const-string v4, "scroll"

    invoke-static {v0, v4}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v4, 0x1

    if-eqz v0, :cond_6

    .line 678
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->scrollFirstChapter()I

    move-result v0

    .line 679
    .local v0, "ci":I
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->scrollFrac()F

    move-result v5

    .line 680
    .local v5, "f":F
    iget-object v6, p0, Lcom/moran/reader/ReaderActivity;->charPrefix:[I

    if-ltz v0, :cond_3

    invoke-static {v6}, Lkotlin/collections/ArraysKt;->getLastIndex([I)I

    move-result v7

    if-gt v0, v7, :cond_3

    aget v6, v6, v0

    goto :goto_1

    :cond_3
    move v6, v0

    .line 1197
    .local v6, "it":I
    const/4 v7, 0x0

    .line 680
    .local v7, "$i$a$-getOrElse-ReaderActivity$updatePageLabel$before$1":I
    move v6, v3

    .line 681
    .end local v7    # "$i$a$-getOrElse-ReaderActivity$updatePageLabel$before$1":I
    .local v6, "before":I
    :goto_1
    iget-object v7, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-static {v7, v0}, Lkotlin/collections/CollectionsKt;->getOrNull(Ljava/util/List;I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/moran/reader/ReaderActivity$Chap;

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_4

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v3

    .line 682
    .local v3, "len":I
    :cond_4
    int-to-float v7, v6

    int-to-float v8, v3

    mul-float/2addr v8, v5

    add-float/2addr v7, v8

    float-to-double v7, v7

    const-wide/high16 v9, 0x4059000000000000L    # 100.0

    mul-double/2addr v7, v9

    iget v9, p0, Lcom/moran/reader/ReaderActivity;->totalChars:I

    int-to-double v9, v9

    div-double/2addr v7, v9

    .line 683
    .local v7, "pct":D
    iget-object v9, p0, Lcom/moran/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v9, :cond_5

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    move-object v1, v9

    :goto_2
    sget-object v2, Lkotlin/jvm/internal/StringCompanionObject;->INSTANCE:Lkotlin/jvm/internal/StringCompanionObject;

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v9

    filled-new-array {v9}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9, v4}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    const-string v9, "%.2f%%"

    invoke-static {v2, v9, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "format(...)"

    invoke-static {v2, v4}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 684
    return-void

    .line 686
    .end local v0    # "ci":I
    .end local v3    # "len":I
    .end local v5    # "f":F
    .end local v6    # "before":I
    .end local v7    # "pct":D
    :cond_6
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    .line 687
    :cond_7
    iget-boolean v0, p0, Lcom/moran/reader/ReaderActivity;->countsReady:Z

    const-string v3, "/"

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->chapterCounts:[I

    array-length v0, v0

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->chaps:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v0, v5, :cond_a

    .line 688
    const/4 v0, 0x0

    .line 689
    .local v0, "before":I
    const/4 v5, 0x0

    .local v5, "i":I
    iget v6, p0, Lcom/moran/reader/ReaderActivity;->index:I

    :goto_3
    if-ge v5, v6, :cond_8

    iget-object v7, p0, Lcom/moran/reader/ReaderActivity;->chapterCounts:[I

    aget v7, v7, v5

    add-int/2addr v0, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 690
    .end local v5    # "i":I
    :cond_8
    iget-object v5, p0, Lcom/moran/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v5, :cond_9

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_4

    :cond_9
    move-object v1, v5

    :goto_4
    iget v2, p0, Lcom/moran/reader/ReaderActivity;->page:I

    add-int/2addr v2, v0

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/moran/reader/ReaderActivity;->chapterCounts:[I

    invoke-static {v4}, Lkotlin/collections/ArraysKt;->sum([I)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .end local v0    # "before":I
    goto :goto_6

    .line 692
    :cond_a
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    if-nez v0, :cond_b

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    move-object v1, v0

    :goto_5
    iget v0, p0, Lcom/moran/reader/ReaderActivity;->page:I

    add-int/2addr v0, v4

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->pageStarts:[I

    array-length v2, v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 694
    :goto_6
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 16
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .line 129
    move-object/from16 v0, p0

    invoke-super/range {p0 .. p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 130
    sget v1, Lcom/moran/reader/R$layout;->activity_reader:I

    invoke-virtual {v0, v1}, Lcom/moran/reader/ReaderActivity;->setContentView(I)V

    .line 131
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Landroidx/core/view/WindowCompat;->setDecorFitsSystemWindows(Landroid/view/Window;Z)V

    .line 132
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1c

    const/4 v4, 0x1

    if-lt v1, v3, :cond_0

    .line 133
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v3

    move-object v5, v3

    .local v5, "$this$onCreate_u24lambda_u240":Landroid/view/WindowManager$LayoutParams;
    const/4 v6, 0x0

    .line 134
    .local v6, "$i$a$-apply-ReaderActivity$onCreate$1":I
    nop

    .line 135
    nop

    .line 134
    iput v4, v5, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 136
    nop

    .line 133
    .end local v5    # "$this$onCreate_u24lambda_u240":Landroid/view/WindowManager$LayoutParams;
    .end local v6    # "$i$a$-apply-ReaderActivity$onCreate$1":I
    invoke-virtual {v1, v3}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 138
    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 139
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 141
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 142
    .local v1, "tvAttr":Landroid/util/TypedValue;
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v5, 0x10102eb

    invoke-virtual {v3, v5, v1, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 143
    iget v3, v1, Landroid/util/TypedValue;->data:I

    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    invoke-static {v3, v5}, Landroid/util/TypedValue;->complexToDimensionPixelSize(ILandroid/util/DisplayMetrics;)I

    move-result v3

    iput v3, v0, Lcom/moran/reader/ReaderActivity;->baseBarHeight:I

    .line 144
    sget v3, Lcom/moran/reader/R$id;->readerRoot:I

    invoke-virtual {v0, v3}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    .line 145
    .local v3, "root":Landroid/view/View;
    new-instance v5, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda4;

    invoke-direct {v5, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda4;-><init>(Lcom/moran/reader/ReaderActivity;)V

    invoke-static {v3, v5}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 151
    sget v5, Lcom/moran/reader/R$id;->pageHost:I

    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    const-string v6, "findViewById(...)"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/FrameLayout;

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->pageHost:Landroid/widget/FrameLayout;

    .line 152
    sget v5, Lcom/moran/reader/R$id;->scrollList:I

    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    .line 153
    sget v5, Lcom/moran/reader/R$id;->toolbar:I

    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroidx/appcompat/widget/Toolbar;

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 154
    sget v5, Lcom/moran/reader/R$id;->bottomBar:I

    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->bottomBar:Landroid/view/View;

    .line 155
    sget v5, Lcom/moran/reader/R$id;->chapter:I

    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->label:Landroid/widget/TextView;

    .line 156
    sget v5, Lcom/moran/reader/R$id;->pageLabel:I

    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->pageLabel:Landroid/widget/TextView;

    .line 158
    new-instance v5, Lcom/moran/reader/ReaderActivity$PageView;

    move-object v6, v0

    check-cast v6, Landroid/content/Context;

    invoke-direct {v5, v0, v6}, Lcom/moran/reader/ReaderActivity$PageView;-><init>(Lcom/moran/reader/ReaderActivity;Landroid/content/Context;)V

    iput-object v5, v0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    .line 159
    iget-object v5, v0, Lcom/moran/reader/ReaderActivity;->pageHost:Landroid/widget/FrameLayout;

    if-nez v5, :cond_1

    const-string v5, "pageHost"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    .line 160
    :cond_1
    iget-object v7, v0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    const-string v8, "pageView"

    if-nez v7, :cond_2

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    :cond_2
    check-cast v7, Landroid/view/View;

    .line 161
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    .line 162
    nop

    .line 163
    nop

    .line 161
    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    check-cast v9, Landroid/view/ViewGroup$LayoutParams;

    .line 159
    invoke-virtual {v5, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    iget-object v5, v0, Lcom/moran/reader/ReaderActivity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    if-nez v5, :cond_3

    const-string v5, "toolbar"

    invoke-static {v5}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v5, 0x0

    :cond_3
    invoke-virtual {v0, v5}, Lcom/moran/reader/ReaderActivity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 168
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object v5

    if-eqz v5, :cond_4

    invoke-virtual {v5, v4}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 169
    :cond_4
    const-string v4, "reader"

    invoke-virtual {v0, v4, v2}, Lcom/moran/reader/ReaderActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v4

    const-string v5, "getSharedPreferences(...)"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v4, v0, Lcom/moran/reader/ReaderActivity;->sp:Landroid/content/SharedPreferences;

    .line 171
    move-object v4, v0

    check-cast v4, Landroid/content/Context;

    invoke-static {v4}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v4

    .line 172
    .local v4, "slop":I
    new-instance v5, Landroid/view/GestureDetector;

    move-object v7, v0

    check-cast v7, Landroid/content/Context;

    new-instance v9, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;

    invoke-direct {v9, v0}, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;-><init>(Lcom/moran/reader/ReaderActivity;)V

    check-cast v9, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v5, v7, v9}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 199
    .local v5, "detector":Landroid/view/GestureDetector;
    iget-object v7, v0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v7, :cond_5

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v7, 0x0

    :cond_5
    new-instance v9, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0, v4, v5}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;-><init>(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;)V

    invoke-virtual {v7, v9}, Lcom/moran/reader/ReaderActivity$PageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 205
    new-instance v7, Landroid/view/GestureDetector;

    move-object v9, v0

    check-cast v9, Landroid/content/Context;

    new-instance v10, Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;

    invoke-direct {v10, v0}, Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;-><init>(Lcom/moran/reader/ReaderActivity;)V

    check-cast v10, Landroid/view/GestureDetector$OnGestureListener;

    invoke-direct {v7, v9, v10}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 214
    .local v7, "scrollDetector":Landroid/view/GestureDetector;
    iget-object v9, v0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    const-string v10, "scrollList"

    if-nez v9, :cond_6

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    :cond_6
    new-instance v11, Lcom/moran/reader/ReaderActivity$onCreate$4;

    invoke-direct {v11, v0, v4, v7}, Lcom/moran/reader/ReaderActivity$onCreate$4;-><init>(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;)V

    check-cast v11, Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;

    invoke-virtual {v9, v11}, Landroidx/recyclerview/widget/RecyclerView;->addOnItemTouchListener(Landroidx/recyclerview/widget/RecyclerView$OnItemTouchListener;)V

    .line 225
    iget-object v9, v0, Lcom/moran/reader/ReaderActivity;->scrollList:Landroidx/recyclerview/widget/RecyclerView;

    if-nez v9, :cond_7

    invoke-static {v10}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v9, 0x0

    :cond_7
    new-instance v10, Lcom/moran/reader/ReaderActivity$onCreate$5;

    invoke-direct {v10, v0}, Lcom/moran/reader/ReaderActivity$onCreate$5;-><init>(Lcom/moran/reader/ReaderActivity;)V

    check-cast v10, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;

    invoke-virtual {v9, v10}, Landroidx/recyclerview/widget/RecyclerView;->addOnScrollListener(Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;)V

    .line 236
    sget v9, Lcom/moran/reader/R$id;->prev:I

    invoke-virtual {v0, v9}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Button;

    new-instance v10, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda6;

    invoke-direct {v10, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda6;-><init>(Lcom/moran/reader/ReaderActivity;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 237
    sget v9, Lcom/moran/reader/R$id;->next:I

    invoke-virtual {v0, v9}, Lcom/moran/reader/ReaderActivity;->findViewById(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Landroid/widget/Button;

    new-instance v10, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda7;

    invoke-direct {v10, v0}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda7;-><init>(Lcom/moran/reader/ReaderActivity;)V

    invoke-virtual {v9, v10}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->getIntent()Landroid/content/Intent;

    move-result-object v9

    const-string v10, "book_id"

    invoke-virtual {v9, v10}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 240
    .local v9, "id":Ljava/lang/String;
    if-nez v9, :cond_8

    const/4 v13, 0x0

    goto :goto_1

    :cond_8
    sget-object v10, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v11, v0

    check-cast v11, Landroid/content/Context;

    invoke-virtual {v10, v11}, Lcom/moran/reader/Store;->loadBooks(Landroid/content/Context;)Ljava/util/List;

    move-result-object v10

    check-cast v10, Ljava/lang/Iterable;

    .local v10, "$this$firstOrNull$iv":Ljava/lang/Iterable;
    const/4 v11, 0x0

    .line 1195
    .local v11, "$i$f$firstOrNull":I
    invoke-interface {v10}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_9
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_a

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    .local v13, "element$iv":Ljava/lang/Object;
    move-object v14, v13

    check-cast v14, Lcom/moran/reader/Book;

    .local v14, "it":Lcom/moran/reader/Book;
    const/4 v15, 0x0

    .line 240
    .local v15, "$i$a$-firstOrNull-ReaderActivity$onCreate$b$1":I
    invoke-virtual {v14}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6, v9}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    .line 1195
    .end local v14    # "it":Lcom/moran/reader/Book;
    .end local v15    # "$i$a$-firstOrNull-ReaderActivity$onCreate$b$1":I
    if-eqz v6, :cond_9

    goto :goto_0

    .line 1196
    .end local v13    # "element$iv":Ljava/lang/Object;
    :cond_a
    const/4 v13, 0x0

    .end local v10    # "$this$firstOrNull$iv":Ljava/lang/Iterable;
    .end local v11    # "$i$f$firstOrNull":I
    :goto_0
    check-cast v13, Lcom/moran/reader/Book;

    .line 240
    :goto_1
    move-object v6, v13

    .line 241
    .local v6, "b":Lcom/moran/reader/Book;
    if-nez v6, :cond_b

    .line 242
    invoke-virtual/range {p0 .. p0}, Lcom/moran/reader/ReaderActivity;->finish()V

    .line 243
    return-void

    .line 245
    :cond_b
    iput-object v6, v0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    .line 246
    invoke-virtual {v6}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10}, Lcom/moran/reader/ReaderActivity;->loadSettings(Ljava/lang/String;)V

    .line 247
    iget-object v10, v0, Lcom/moran/reader/ReaderActivity;->pageView:Lcom/moran/reader/ReaderActivity$PageView;

    if-nez v10, :cond_c

    invoke-static {v8}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v10, 0x0

    :cond_c
    new-instance v8, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda8;

    invoke-direct {v8, v0, v6}, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda8;-><init>(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;)V

    invoke-virtual {v10, v8}, Lcom/moran/reader/ReaderActivity$PageView;->post(Ljava/lang/Runnable;)Z

    .line 248
    invoke-direct {v0, v2}, Lcom/moran/reader/ReaderActivity;->setMenuVisible(Z)V

    .line 249
    return-void
.end method

.method protected onResume()V
    .locals 1

    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    invoke-static {}, Lcom/moran/reader/FontStore;->consumeChanged()Z

    move-result v0

    if-eqz v0, :cond_font_resume

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->recreate()V

    :cond_font_resume
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 5
    .param p1, "menu"    # Landroid/view/Menu;

    const-string v0, "menu"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v2, 0x1

    return v2

    .line 1161
    const-string v0, "\u76ee\u5f55"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2, v1, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1162
    const-string v0, "\u67d3\u8272\u89c4\u5219"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    invoke-interface {p1, v1, v3, v2, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1163
    const-string v0, "\u9605\u8bfb\u8bbe\u7f6e"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v4, 0x3

    invoke-interface {p1, v1, v4, v3, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1164
    const-string v0, "\u6dfb\u52a0\u4e66\u7b7e"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x4

    invoke-interface {p1, v1, v3, v4, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1165
    const-string v0, "\u4e66\u7b7e"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v4, 0x5

    invoke-interface {p1, v1, v4, v3, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    .line 1166
    const-string v0, "\u5b57\u4f53"

    check-cast v0, Ljava/lang/CharSequence;

    const/4 v3, 0x6

    const/4 v4, 0x5

    invoke-interface {p1, v1, v3, v4, v0}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    return v2
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4
    .param p1, "item"    # Landroid/view/MenuItem;

    const-string v0, "item"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1170
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_font_item

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/moran/reader/FontPickerActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Lcom/moran/reader/ReaderActivity;->startActivity(Landroid/content/Intent;)V

    const/4 v0, 0x1

    return v0

    :cond_font_item
    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    .line 1171
    :sswitch_0
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity;->finish()V

    goto :goto_0

    .line 1180
    :sswitch_1
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->showBookmarks()V

    goto :goto_0

    .line 1179
    :sswitch_2
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->addBookmark()V

    goto :goto_0

    .line 1178
    :sswitch_3
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->showSettings()V

    goto :goto_0

    .line 1173
    :sswitch_4
    sget-object v0, Lcom/moran/reader/RulesUi;->INSTANCE:Lcom/moran/reader/RulesUi;

    move-object v1, p0

    check-cast v1, Landroid/app/Activity;

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_1

    :cond_0
    const-string v2, ""

    :cond_1
    new-instance v3, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;

    invoke-direct {v3, p0}, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;-><init>(Lcom/moran/reader/ReaderActivity;)V

    check-cast v3, Lkotlin/jvm/functions/Function0;

    invoke-virtual {v0, v1, v2, v3}, Lcom/moran/reader/RulesUi;->show(Landroid/app/Activity;Ljava/lang/String;Lkotlin/jvm/functions/Function0;)V

    goto :goto_0

    .line 1172
    :sswitch_5
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->showToc()V

    .line 1182
    :goto_0
    const/4 v0, 0x1

    return v0

    :sswitch_data_0
    .sparse-switch
        0x1 -> :sswitch_5
        0x2 -> :sswitch_4
        0x3 -> :sswitch_3
        0x4 -> :sswitch_2
        0x5 -> :sswitch_1
        0x102002c -> :sswitch_0
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 7

    .line 1148
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->mode:Ljava/lang/String;

    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1149
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->scrollFirstChapter()I

    move-result v0

    .line 1150
    .local v0, "ci":I
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->scrollFrac()F

    move-result v1

    .line 1151
    .local v1, "f":F
    iput v0, p0, Lcom/moran/reader/ReaderActivity;->index:I

    .line 1152
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v2, :cond_0

    .line 1197
    .local v2, "it":Lcom/moran/reader/Book;
    const/4 v3, 0x0

    .line 1152
    .local v3, "$i$a$-let-ReaderActivity$onPause$1":I
    sget-object v4, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v5, p0

    check-cast v5, Landroid/content/Context;

    invoke-virtual {v2}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6, v0, v1}, Lcom/moran/reader/Store;->updateBook(Landroid/content/Context;Ljava/lang/String;IF)V

    .end local v2    # "it":Lcom/moran/reader/Book;
    .end local v3    # "$i$a$-let-ReaderActivity$onPause$1":I
    goto :goto_0

    .end local v0    # "ci":I
    .end local v1    # "f":F
    :cond_0
    goto :goto_0

    .line 1154
    :cond_1
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity;->book:Lcom/moran/reader/Book;

    if-eqz v0, :cond_2

    .line 1197
    .local v0, "it":Lcom/moran/reader/Book;
    const/4 v1, 0x0

    .line 1154
    .local v1, "$i$a$-let-ReaderActivity$onPause$2":I
    sget-object v2, Lcom/moran/reader/Store;->INSTANCE:Lcom/moran/reader/Store;

    move-object v3, p0

    check-cast v3, Landroid/content/Context;

    invoke-virtual {v0}, Lcom/moran/reader/Book;->getId()Ljava/lang/String;

    move-result-object v4

    iget v5, p0, Lcom/moran/reader/ReaderActivity;->index:I

    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->currentFrac()F

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Lcom/moran/reader/Store;->updateBook(Landroid/content/Context;Ljava/lang/String;IF)V

    .line 1156
    .end local v0    # "it":Lcom/moran/reader/Book;
    .end local v1    # "$i$a$-let-ReaderActivity$onPause$2":I
    :cond_2
    :goto_0
    invoke-direct {p0}, Lcom/moran/reader/ReaderActivity;->cancelLongPress()V

    invoke-static {p0}, Lcom/moran/reader/V2ReaderFix;->noteLastBookFromActivity(Landroid/app/Activity;)V

    .line 1157
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 1158
    return-void
.end method
