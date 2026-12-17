.class public final synthetic Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lcom/moran/reader/ReaderActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/view/GestureDetector;


# direct methods
.method public synthetic constructor <init>(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;->f$0:Lcom/moran/reader/ReaderActivity;

    iput p2, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;->f$1:I

    iput-object p3, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;->f$2:Landroid/view/GestureDetector;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;->f$0:Lcom/moran/reader/ReaderActivity;

    iget v1, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;->f$1:I

    iget-object v2, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda5;->f$2:Landroid/view/GestureDetector;

    invoke-static {v0, v1, v2, p1, p2}, Lcom/moran/reader/ReaderActivity;->$r8$lambda$m04k1Q379ZpHrfoA-3fXFHqhmzg(Lcom/moran/reader/ReaderActivity;ILandroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
