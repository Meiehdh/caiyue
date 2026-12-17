.class final Lcom/moran/reader/ReaderActivity$ScrollAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ReaderActivity.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/moran/reader/ReaderActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "ScrollAdapter"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0010\u0008\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0082\u0004\u0018\u00002\u0010\u0012\u000c\u0012\n0\u0002R\u00060\u0000R\u00020\u00030\u0001:\u0001\u0012B\u0005\u00a2\u0006\u0002\u0010\u0004J\u0008\u0010\t\u001a\u00020\u0007H\u0016J \u0010\n\u001a\u00020\u000b2\u000e\u0010\u000c\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\r\u001a\u00020\u0007H\u0016J \u0010\u000e\u001a\n0\u0002R\u00060\u0000R\u00020\u00032\u0006\u0010\u000f\u001a\u00020\u00102\u0006\u0010\u0011\u001a\u00020\u0007H\u0016R\u001a\u0010\u0005\u001a\u000e\u0012\u0004\u0012\u00020\u0007\u0012\u0004\u0012\u00020\u00080\u0006X\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013"
    }
    d2 = {
        "Lcom/moran/reader/ReaderActivity$ScrollAdapter;",
        "Landroidx/recyclerview/widget/RecyclerView$Adapter;",
        "Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;",
        "Lcom/moran/reader/ReaderActivity;",
        "(Lcom/moran/reader/ReaderActivity;)V",
        "cache",
        "Landroid/util/LruCache;",
        "",
        "Landroid/text/SpannableString;",
        "getItemCount",
        "onBindViewHolder",
        "",
        "holder",
        "position",
        "onCreateViewHolder",
        "parent",
        "Landroid/view/ViewGroup;",
        "viewType",
        "VH",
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
.field private final cache:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/Integer;",
            "Landroid/text/SpannableString;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method public constructor <init>(Lcom/moran/reader/ReaderActivity;)V
    .locals 2
    .param p1, "this$0"    # Lcom/moran/reader/ReaderActivity;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 566
    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 567
    new-instance v0, Landroid/util/LruCache;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, Landroid/util/LruCache;-><init>(I)V

    iput-object v0, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->cache:Landroid/util/LruCache;

    .line 566
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 580
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$getChaps$p(Lcom/moran/reader/ReaderActivity;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 1
    .param p1, "p0"    # Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .param p2, "p1"    # I

    .line 566
    move-object v0, p1

    check-cast v0, Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;

    invoke-virtual {p0, v0, p2}, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->onBindViewHolder(Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;I)V

    return-void
.end method

.method public onBindViewHolder(Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;I)V
    .locals 6
    .param p1, "holder"    # Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;
    .param p2, "position"    # I

    const-string v0, "holder"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 583
    iget-object v0, p1, Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;->itemView:Landroid/view/View;

    const-string v1, "null cannot be cast to non-null type android.widget.TextView"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/widget/TextView;

    .line 584
    .local v0, "tv":Landroid/widget/TextView;
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->cache:Landroid/util/LruCache;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/text/SpannableString;

    .line 585
    .local v1, "ss":Landroid/text/SpannableString;
    if-nez v1, :cond_0

    .line 586
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getChaps$p(Lcom/moran/reader/ReaderActivity;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/moran/reader/ReaderActivity$Chap;

    invoke-virtual {v3}, Lcom/moran/reader/ReaderActivity$Chap;->getText()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/moran/reader/ReaderActivity;->access$buildSpannable(Lcom/moran/reader/ReaderActivity;Ljava/lang/String;)Landroid/text/SpannableString;

    move-result-object v1

    .line 587
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->cache:Landroid/util/LruCache;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 589
    :cond_0
    move-object v2, v1

    check-cast v2, Ljava/lang/CharSequence;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 590
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/ReaderActivity;->access$fgColorInt(Lcom/moran/reader/ReaderActivity;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 591
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/ReaderActivity;->access$getFontSize$p(Lcom/moran/reader/ReaderActivity;)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/FontStore;->getTypeface(Landroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 592
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/ReaderActivity;->access$getLineHeight$p(Lcom/moran/reader/ReaderActivity;)F

    move-result v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v2, v3

    iget-object v4, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v5}, Lcom/moran/reader/ReaderActivity;->access$getFontSize$p(Lcom/moran/reader/ReaderActivity;)F

    move-result v5

    invoke-static {v4, v5}, Lcom/moran/reader/ReaderActivity;->access$spToPx(Lcom/moran/reader/ReaderActivity;F)F

    move-result v4

    mul-float/2addr v2, v4

    invoke-virtual {v0, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 593
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/ReaderActivity;->access$getMarginPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v2

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getMarginTopPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v3

    iget-object v4, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v4}, Lcom/moran/reader/ReaderActivity;->access$getMarginPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v4

    iget-object v5, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v5}, Lcom/moran/reader/ReaderActivity;->access$getMarginBottomPx(Lcom/moran/reader/ReaderActivity;)I

    move-result v5

    invoke-virtual {v0, v2, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 594
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v2}, Lcom/moran/reader/ReaderActivity;->access$bgColorInt(Lcom/moran/reader/ReaderActivity;)I

    move-result v2

    invoke-static {v0, v2}, Lcom/moran/reader/V2ReaderFix;->setScrollBackground(Landroid/widget/TextView;I)V

    .line 595
    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0, v2}, Lcom/moran/reader/V2Select;->installScroll(Landroid/widget/TextView;Lcom/moran/reader/ReaderActivity;)V

    .line 596
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 1
    .param p1, "p0"    # Landroid/view/ViewGroup;
    .param p2, "p1"    # I

    .line 566
    invoke-virtual {p0, p1, p2}, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;

    return-object v0
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;
    .locals 4
    .param p1, "parent"    # Landroid/view/ViewGroup;
    .param p2, "viewType"    # I

    const-string v0, "parent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 572
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$ScrollAdapter;->this$0:Lcom/moran/reader/ReaderActivity;

    check-cast v1, Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 573
    .local v0, "tv":Landroid/widget/TextView;
    new-instance v1, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;

    .line 574
    nop

    .line 575
    nop

    .line 573
    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroidx/recyclerview/widget/RecyclerView$LayoutParams;-><init>(II)V

    check-cast v1, Landroid/view/ViewGroup$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 577
    new-instance v1, Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;

    invoke-direct {v1, p0, v0}, Lcom/moran/reader/ReaderActivity$ScrollAdapter$VH;-><init>(Lcom/moran/reader/ReaderActivity$ScrollAdapter;Landroid/widget/TextView;)V

    return-object v1
.end method
