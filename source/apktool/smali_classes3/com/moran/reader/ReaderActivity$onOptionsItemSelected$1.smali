.class final Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;
.super Lkotlin/jvm/internal/Lambda;
.source "ReaderActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/moran/reader/ReaderActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/Lambda;",
        "Lkotlin/jvm/functions/Function0<",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0008\n\u0000\n\u0002\u0010\u0002\n\u0000\u0010\u0000\u001a\u00020\u0001H\n\u00a2\u0006\u0002\u0008\u0002"
    }
    d2 = {
        "<anonymous>",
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
.field final synthetic this$0:Lcom/moran/reader/ReaderActivity;


# direct methods
.method constructor <init>(Lcom/moran/reader/ReaderActivity;)V
    .locals 1

    iput-object p1, p0, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;->this$0:Lcom/moran/reader/ReaderActivity;

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/Lambda;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    .line 1173
    invoke-virtual {p0}, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .locals 5

    .line 1174
    iget-object v0, p0, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v0}, Lcom/moran/reader/ReaderActivity;->access$currentFrac(Lcom/moran/reader/ReaderActivity;)F

    move-result v0

    .line 1175
    .local v0, "frac":F
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;->this$0:Lcom/moran/reader/ReaderActivity;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/moran/reader/ReaderActivity;->access$setCountsReady$p(Lcom/moran/reader/ReaderActivity;Z)V

    .line 1176
    iget-object v1, p0, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;->this$0:Lcom/moran/reader/ReaderActivity;

    iget-object v3, p0, Lcom/moran/reader/ReaderActivity$onOptionsItemSelected$1;->this$0:Lcom/moran/reader/ReaderActivity;

    invoke-static {v3}, Lcom/moran/reader/ReaderActivity;->access$getIndex$p(Lcom/moran/reader/ReaderActivity;)I

    move-result v3

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v1, v3, v2, v4}, Lcom/moran/reader/ReaderActivity;->access$openChapter(Lcom/moran/reader/ReaderActivity;IZLjava/lang/Float;)V

    .line 1177
    return-void
.end method
