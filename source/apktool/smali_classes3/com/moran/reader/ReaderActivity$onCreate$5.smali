.class public final Lcom/moran/reader/ReaderActivity$onCreate$5;
.super Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;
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
        "\u0000%\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J \u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t2\u0006\u0010\n\u001a\u00020\tH\u0016R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u000b"
    }
    d2 = {
        "com/moran/reader/ReaderActivity$onCreate$5",
        "Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;",
        "lastAt",
        "",
        "onScrolled",
        "",
        "rv",
        "Landroidx/recyclerview/widget/RecyclerView;",
        "dx",
        "",
        "dy",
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
.field private lastAt:J

.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/moran/reader/ReaderActivity;)V
    .locals 0
    .param p1, "$receiver"    # Lcom/moran/reader/ReaderActivity;

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$onCreate$5;->this$0:Lcom/moran/reader/ReaderActivity;

    .line 225
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$OnScrollListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onScrolled(Landroidx/recyclerview/widget/RecyclerView;II)V
    .locals 6
    .param p1, "rv"    # Landroidx/recyclerview/widget/RecyclerView;
    .param p2, "dx"    # I
    .param p3, "dy"    # I

    const-string v0, "rv"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 228
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$5;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$getMode$p(Lcom/moran/reader/ReaderActivity;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "scroll"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 230
    .local v0, "now":J
    iget-wide v2, p0, Lcom/moran/reader/ReaderActivity$onCreate$5;->lastAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x50

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    .line 231
    :cond_1
    iput-wide v0, p0, Lcom/moran/reader/ReaderActivity$onCreate$5;->lastAt:J

    .line 232
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$onCreate$5;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/ReaderActivity;->access$updatePageLabel(Lcom/moran/reader/ReaderActivity;)V

    .line 233
    return-void
.end method
