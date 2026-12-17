.class public final synthetic Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lkotlin/jvm/internal/Ref$IntRef;

.field public final synthetic f$3:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;ILkotlin/jvm/internal/Ref$IntRef;Landroid/widget/ScrollView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$0:Landroid/widget/TextView;

    iput p2, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$1:I

    iput-object p3, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$2:Lkotlin/jvm/internal/Ref$IntRef;

    iput-object p4, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$3:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$0:Landroid/widget/TextView;

    iget v1, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$1:I

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$2:Lkotlin/jvm/internal/Ref$IntRef;

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda0;->f$3:Landroid/widget/ScrollView;

    invoke-static {v0, v1, v2, v3}, Lcom/moran/reader/ReaderActivity;->$r8$lambda$XyH5co91fTlatc5jfr-U61PDUYE(Landroid/widget/TextView;ILkotlin/jvm/internal/Ref$IntRef;Landroid/widget/ScrollView;)V

    return-void
.end method
