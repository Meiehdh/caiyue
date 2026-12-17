.class public final Lcom/moran/reader/ReaderActivity$onCreate$detector$1;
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
        "\u0000!\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J*\u0010\u0002\u001a\u00020\u00032\u0008\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0006\u0010\u0006\u001a\u00020\u00052\u0006\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\u0008H\u0016J\u0010\u0010\n\u001a\u00020\u00032\u0006\u0010\u000b\u001a\u00020\u0005H\u0016\u00a8\u0006\u000c"
    }
    d2 = {
        "com/moran/reader/ReaderActivity$onCreate$detector$1",
        "Landroid/view/GestureDetector$SimpleOnGestureListener;",
        "onFling",
        "",
        "e1",
        "Landroid/view/MotionEvent;",
        "e2",
        "velocityX",
        "",
        "velocityY",
        "onSingleTapUp",
        "e",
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

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    .line 172
    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 4
    .param p1, "e1"    # Landroid/view/MotionEvent;
    .param p2, "e2"    # Landroid/view/MotionEvent;
    .param p3, "velocityX"    # F
    .param p4, "velocityY"    # F

    const-string v0, "e2"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 190
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 191
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    sub-float/2addr v1, v2

    .line 192
    .local v1, "dx":F
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const/high16 v3, 0x42700000    # 60.0f

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    .line 193
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    const/4 v2, 0x0

    cmpg-float v2, v1, v2

    const/4 v3, 0x1

    if-gez v2, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    invoke-static {v0, v2}, Lcom/moran/reader/ReaderActivity;->access$turnPage(Lcom/moran/reader/ReaderActivity;I)V

    .line 194
    return v3

    .line 196
    :cond_2
    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 5
    .param p1, "e"    # Landroid/view/MotionEvent;

    const-string v0, "e"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 174
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$getMenuVisible$p(Lcom/moran/reader/ReaderActivity;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_3

    .line 175
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$getPageHost$p(Lcom/moran/reader/ReaderActivity;)Landroid/widget/FrameLayout;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "pageHost"

    invoke-static {v0}, Lkotlin/jvm/internal/Intrinsics;->throwUninitializedPropertyAccessException(Ljava/lang/String;)V

    const/4 v0, 0x0

    :cond_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    .line 176
    .local v0, "w":I
    nop

    .line 177
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    int-to-float v3, v0

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    cmpg-float v2, v2, v3

    if-gez v2, :cond_1

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    const/4 v3, -0x1

    invoke-static {v2, v3}, Lcom/moran/reader/ReaderActivity;->access$turnPage(Lcom/moran/reader/ReaderActivity;I)V

    goto :goto_0

    .line 178
    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    int-to-float v3, v0

    const v4, 0x3f333333    # 0.7f

    mul-float/2addr v3, v4

    cmpl-float v2, v2, v3

    if-lez v2, :cond_2

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2, v1}, Lcom/moran/reader/ReaderActivity;->access$turnPage(Lcom/moran/reader/ReaderActivity;I)V

    goto :goto_0

    .line 179
    :cond_2
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2, v1}, Lcom/moran/reader/ReaderActivity;->access$setMenuVisible(Lcom/moran/reader/ReaderActivity;Z)V

    .end local v0    # "w":I
    goto :goto_0

    .line 182
    :cond_3
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$detector$1;->this$0:Lcom/moran/reader/ReaderActivity;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcom/moran/reader/ReaderActivity;->access$setMenuVisible(Lcom/moran/reader/ReaderActivity;Z)V

    .line 184
    :goto_0
    return v1
.end method
