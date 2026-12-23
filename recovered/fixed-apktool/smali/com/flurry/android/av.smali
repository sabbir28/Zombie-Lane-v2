.class final Lcom/flurry/android/av;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private synthetic a:Lcom/flurry/android/bj;

.field private synthetic b:I

.field private synthetic c:Lcom/flurry/android/ap;


# direct methods
.method constructor <init>(Lcom/flurry/android/ap;Lcom/flurry/android/bj;I)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    iput-object p2, p0, Lcom/flurry/android/av;->a:Lcom/flurry/android/bj;

    iput p3, p0, Lcom/flurry/android/av;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 7

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    const-string/jumbo v0, "sourceEvent"

    iget-object v1, p0, Lcom/flurry/android/av;->a:Lcom/flurry/android/bj;

    iget-object v1, v1, Lcom/flurry/android/bj;->a:Ljava/lang/String;

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    const-string/jumbo v1, "userConfirmed"

    iget-object v3, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    iget-object v3, v3, Lcom/flurry/android/ap;->c:Lcom/flurry/android/AdUnit;

    iget-object v4, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    iget-object v4, v4, Lcom/flurry/android/ap;->b:Lcom/flurry/android/bl;

    iget-object v5, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    iget v5, v5, Lcom/flurry/android/ap;->d:I

    iget v6, p0, Lcom/flurry/android/av;->b:I

    add-int/lit8 v6, v6, 0x1

    invoke-virtual/range {v0 .. v6}, Lcom/flurry/android/ap;->a(Ljava/lang/String;Ljava/util/Map;Lcom/flurry/android/AdUnit;Lcom/flurry/android/bl;II)V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object v0, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->o(Lcom/flurry/android/ap;)Lcom/flurry/android/az;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    invoke-virtual {v0}, Lcom/flurry/android/ap;->b()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/av;->c:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->o(Lcom/flurry/android/ap;)Lcom/flurry/android/az;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/android/az;->start()V

    :cond_0
    return-void
.end method
