.class public final synthetic Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lcom/moran/reader/ReaderActivity;

.field public final synthetic f$1:Lcom/moran/reader/Book;


# direct methods
.method public synthetic constructor <init>(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;->f$0:Lcom/moran/reader/ReaderActivity;

    iput-object p2, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;->f$1:Lcom/moran/reader/Book;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;->f$0:Lcom/moran/reader/ReaderActivity;

    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$$ExternalSyntheticLambda3;->f$1:Lcom/moran/reader/Book;

    invoke-static {v0, v1, p1, p2}, Lcom/moran/reader/ReaderActivity;->$r8$lambda$M9IU3QlNmtII76LKK2tuC4DoOAA(Lcom/moran/reader/ReaderActivity;Lcom/moran/reader/Book;Landroid/content/DialogInterface;I)V

    return-void
.end method
