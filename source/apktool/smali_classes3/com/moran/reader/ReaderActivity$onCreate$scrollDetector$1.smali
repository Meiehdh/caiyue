.class public final Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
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
        "\u0000\u0017\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016\u00a8\u0006\u0006"
    }
    d2 = {
        "com/moran/reader/ReaderActivity$onCreate$scrollDetector$1",
        "Landroid/view/GestureDetector$SimpleOnGestureListener;",
        "onSingleTapUp",
        "",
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
.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/moran/reader/ReaderActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/moran/reader/ReaderActivity;

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    .line 205
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "e"    # Landroid/view/MotionEvent;

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 207
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$getMode$p(Lcom/moran/reader/ReaderActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 208
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$onCreate$scrollDetector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v1}, Lcom/moran/reader/ReaderActivity;->access$getMenuVisible$p(Lcom/moran/reader/ReaderActivity;)Z

    move-result v1

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    invoke-static {v0, v1}, Lcom/moran/reader/ReaderActivity;->access$setMenuVisible(Lcom/moran/reader/ReaderActivity;Z)V

    .line 209
    return v2

    .line 211
    :cond_0
    const/4 v0, 0x0

    return v0
.end method
