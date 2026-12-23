.class final Lcom/fortumo/android/bf;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bf;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 4

    invoke-virtual {p1}, Landroid/widget/AdapterView;->getAdapter()Landroid/widget/Adapter;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/da;

    invoke-virtual {v0, p3}, Lcom/fortumo/android/da;->getItem(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/cz;

    if-eqz v0, :cond_0

    const-string v1, "Offer selected"

    invoke-static {v1}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    const-string v1, "Offer\'s download started"

    invoke-static {v1}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/fortumo/android/cz;->e()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/bf;->a:Lcom/fortumo/android/FortumoActivity;

    const/16 v3, 0xd

    invoke-virtual {v2, v3}, Lcom/fortumo/android/FortumoActivity;->dismissDialog(I)V

    iget-object v2, p0, Lcom/fortumo/android/bf;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    iget-object v2, p0, Lcom/fortumo/android/bf;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v2}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/FortumoService;

    move-result-object v2

    iget-object v3, p0, Lcom/fortumo/android/bf;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v3}, Lcom/fortumo/android/FortumoActivity;->g(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/cz;Ljava/lang/String;)V

    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    iget-object v1, p0, Lcom/fortumo/android/bf;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v1, v0}, Lcom/fortumo/android/FortumoActivity;->startActivity(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
