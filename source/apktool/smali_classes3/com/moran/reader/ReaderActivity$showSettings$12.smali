.class final Lcom/moran/reader/ReaderActivity$showSettings$12;
.super Lkotlin/jvm/internal/Lambda;
.source "ReaderActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moran/reader/ReaderActivity;->showSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function1<",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0000\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\n\u00a2\u0006\u0002\u0008\u0004"
    }
    d2 = {
        "<anonymous>",
        "",
        "p",
        "",
        "invoke"
    }
    k = 0x3
    mv = {
        0x1,
        0x9,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $bottomVal:Landroid/widget/TextView;

.field final synthetic $fontVal:Landroid/widget/TextView;

.field final synthetic $lineVal:Landroid/widget/TextView;

.field final synthetic $marginVal:Landroid/widget/TextView;

.field final synthetic $topVal:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 1

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->this$0:Lcom/moran/reader/ReaderActivity;

    iput-object p2, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$fontVal:Landroid/widget/TextView;

    iput-object p3, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$lineVal:Landroid/widget/TextView;

    iput-object p4, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$marginVal:Landroid/widget/TextView;

    iput-object p5, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$topVal:Landroid/widget/TextView;

    iput-object p6, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$bottomVal:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1
    .param p1, "p1"    # Ljava/lang/Object;

    .line 810
    move-object v0, p1

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/moran/reader/ReaderActivity$showSettings$12;->invoke(I)V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke(I)V
    .locals 7
    .param p1, "p"    # I

    .line 812
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0, p1}, Lcom/moran/reader/ReaderActivity;->access$setMarginBottomDp$p(Lcom/moran/reader/ReaderActivity;I)V

    .line 813
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$fontVal:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->this$0:Lcom/moran/reader/ReaderActivity;

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$lineVal:Landroid/widget/TextView;

    iget-object v4, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$marginVal:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$topVal:Landroid/widget/TextView;

    iget-object v6, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->$bottomVal:Landroid/widget/TextView;

    invoke-static/range {v1 .. v6}, Lcom/moran/reader/ReaderActivity;->access$showSettings$showValues(Landroid/widget/TextView;Lcom/moran/reader/ReaderActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 814
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$showSettings$12;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$showSettings$reload(Lcom/moran/reader/ReaderActivity;)V

    .line 815
    return-void
.end method
