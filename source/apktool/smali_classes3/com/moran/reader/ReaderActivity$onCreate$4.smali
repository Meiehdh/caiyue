.class public final Lcom/moran/reader/ReaderActivity$onCreate$4;
.super Landroidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener;
.source "ReaderActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moran/reader/ReaderActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/moran/reader/ReaderActivity$onCreate$4",
        "Landroidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener;",
        "onInterceptTouchEvent",
        "",
        "rv",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "e",
        "Landroid/view/MotionEvent;",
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
.field final synthetic $scrollDetector:Landroid/view/GestureDetector;

.field final synthetic $slop:I

.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "$slop"    # I
    .param p3, "$scrollDetector"    # Landroid/view/GestureDetector;

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->this$0:Lcom/moran/reader/ReaderActivity;

    iput p2, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->$slop:I

    iput-object p3, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->$scrollDetector:Landroid/view/GestureDetector;

    .line 214
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$SimpleOnItemTouchListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onInterceptTouchEvent(Landroidx/recyclerview/widget/RecyclerView;Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "rv"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p2, "e"    # Landroid/view/MotionEvent;

    const-string v0, "rv"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "e"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 216
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$getMode$p(Lcom/moran/reader/ReaderActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 217
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->this$0:Lcom/moran/reader/ReaderActivity;

    iget v1, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->$slop:I

    invoke-static {v0, p2, v1}, Lcom/moran/reader/ReaderActivity;->access$onReaderTouch(Lcom/moran/reader/ReaderActivity;Landroid/view/MotionEvent;I)V

    .line 218
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$4;->$scrollDetector:Landroid/view/GestureDetector;

    invoke-virtual {v0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 220
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
