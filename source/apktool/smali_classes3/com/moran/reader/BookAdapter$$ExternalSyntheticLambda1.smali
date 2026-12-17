.class public final synthetic Lcom/moran/reader/BookAdapter$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lcom/moran/reader/BookAdapter;

.field public final synthetic f$1:Lcom/moran/reader/Book;


# direct methods
.method public synthetic constructor <init>(Lcom/moran/reader/BookAdapter;Lcom/moran/reader/Book;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/moran/reader/BookAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/moran/reader/BookAdapter;

    iput-object p2, p0, Lcom/moran/reader/BookAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/moran/reader/Book;

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/moran/reader/BookAdapter$$ExternalSyntheticLambda1;->f$0:Lcom/moran/reader/BookAdapter;

    iget-object v1, p0, Lcom/moran/reader/BookAdapter$$ExternalSyntheticLambda1;->f$1:Lcom/moran/reader/Book;

    invoke-static {v0, v1, p1}, Lcom/moran/reader/BookAdapter;->$r8$lambda$Qh85l6xGkfoerdvqm7hQqdNv2BQ(Lcom/moran/reader/BookAdapter;Lcom/moran/reader/Book;Landroid/view/View;)Z

    move-result p1

    return p1
.end method
