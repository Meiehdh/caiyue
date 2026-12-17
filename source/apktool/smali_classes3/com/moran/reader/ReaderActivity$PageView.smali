.class final Lcom/moran/reader/ReaderActivity$PageView;
.super Landroid/view/View;
.source "ReaderActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moran/reader/ReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PageView"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000.\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0008\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0082\u0004\u0018\u00002\u00020\u0001B\r\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0002\u0010\u0004J\u0010\u0010\u0014\u001a\u00020\u00152\u0006\u0010\u0016\u001a\u00020\u0017H\u0014R\u001a\u0010\u0005\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0007\u0010\u0008\"\u0004\u0008\t\u0010\nR\u001c\u0010\u000b\u001a\u0004\u0018\u00010\u000cX\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\r\u0010\u000e\"\u0004\u0008\u000f\u0010\u0010R\u001a\u0010\u0011\u001a\u00020\u0006X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0012\u0010\u0008\"\u0004\u0008\u0013\u0010\n\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/moran/reader/ReaderActivity$PageView;",
        "Landroid/view/View;",
        "ctx",
        "Landroid/content/Context;",
        "(Lcom/moran/reader/ReaderActivity;Landroid/content/Context;)V",
        "endLine",
        "",
        "getEndLine",
        "()I",
        "setEndLine",
        "(I)V",
        "layout",
        "Landroid/text/StaticLayout;",
        "getLayout",
        "()Landroid/text/StaticLayout;",
        "setLayout",
        "(Landroid/text/StaticLayout;)V",
        "startLine",
        "getStartLine",
        "setStartLine",
        "onDraw",
        "",
        "canvas",
        "Landroid/graphics/Canvas;",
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
.field private endLine:I

.field private layout:Landroid/text/StaticLayout;

.field private startLine:I

.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method public constructor <init>(Lcom/moran/reader/ReaderActivity;Landroid/content/Context;)V
    .locals 1
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .param p2, "ctx"    # Landroid/content/Context;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")V"
        }
    .end annotation

    const-string v0, "ctx"

    invoke-static {p2, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 106
    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public final getEndLine()I
    .locals 1

    .line 109
    iget v0, p0, Lcom/moran/reader/ReaderActivity$PageView;->endLine:I

    return v0
.end method

.method public final getLayout()Landroid/text/StaticLayout;
    .locals 1

    .line 107
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$PageView;->layout:Landroid/text/StaticLayout;

    return-object v0
.end method

.method public final getStartLine()I
    .locals 1

    .line 108
    iget v0, p0, Lcom/moran/reader/ReaderActivity$PageView;->startLine:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    const-string v0, "canvas"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 112
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    invoke-static {p1, p0}, Lcom/moran/reader/V2ReaderFix;->drawPageTexture(Landroid/graphics/Canvas;Landroid/view/View;)V

    .line 113
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$PageView;->layout:Landroid/text/StaticLayout;

    if-nez v0, :cond_0

    return-void

    .line 114
    .local v0, "l":Landroid/text/StaticLayout;
    :cond_0
    invoke-virtual {v0}, Landroid/text/StaticLayout;->getLineCount()I

    move-result v1

    if-nez v1, :cond_1

    return-void

    .line 115
    :cond_1
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v1}, Lcom/moran/reader/ReaderActivity;->access$getMarginTopPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v1

    .line 116
    .local v1, "top":I
    iget v2, p0, Lcom/moran/reader/ReaderActivity$PageView;->endLine:I

    if-lez v2, :cond_2

    .line 117
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity$PageView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getMarginBottomPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/moran/reader/ReaderActivity$PageView;->endLine:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Landroid/text/StaticLayout;->getLineBottom(I)I

    move-result v3

    add-int/2addr v3, v1

    iget v4, p0, Lcom/moran/reader/ReaderActivity$PageView;->startLine:I

    invoke-virtual {v0, v4}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    goto :goto_0

    .line 118
    :cond_2
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity$PageView;->getHeight()I

    move-result v2

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getMarginBottomPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v3

    sub-int/2addr v2, v3

    .line 116
    :goto_0
    nop

    .line 119
    .local v2, "bottom":I
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 120
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getMarginPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v3

    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity$PageView;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v5}, Lcom/moran/reader/ReaderActivity;->access$getMarginPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v5

    sub-int/2addr v4, v5

    add-int/lit8 v5, v1, 0x1

    invoke-static {v2, v5}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v5

    invoke-static {p1, v3, v1, v4, v5}, Lcom/moran/reader/V2ReaderFix;->clipPage(Landroid/graphics/Canvas;IIII)V

    .line 121
    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$PageView;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getMarginPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v3

    int-to-float v3, v3

    iget v4, p0, Lcom/moran/reader/ReaderActivity$PageView;->startLine:I

    invoke-virtual {v0, v4}, Landroid/text/StaticLayout;->getLineTop(I)I

    move-result v4

    sub-int v4, v1, v4

    int-to-float v4, v4

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 122
    invoke-virtual {v0, p1}, Landroid/text/StaticLayout;->draw(Landroid/graphics/Canvas;)V

    .line 123
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 124
    return-void
.end method

.method public final setEndLine(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 109
    iput p1, p0, Lcom/moran/reader/ReaderActivity$PageView;->endLine:I

    return-void
.end method

.method public final setLayout(Landroid/text/StaticLayout;)V
    .locals 0
    .param p1, "<set-?>"    # Landroid/text/StaticLayout;

    .line 107
    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$PageView;->layout:Landroid/text/StaticLayout;

    return-void
.end method

.method public final setStartLine(I)V
    .locals 0
    .param p1, "<set-?>"    # I

    .line 108
    iput p1, p0, Lcom/moran/reader/ReaderActivity$PageView;->startLine:I

    return-void
.end method
