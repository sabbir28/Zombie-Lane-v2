.class final Lcom/fortumo/android/aq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/fortumo/android/ap;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ap;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->d(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/dp;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "ServiceFetcher is null, creating one"

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;)I

    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoActivity;->a()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->e(Lcom/fortumo/android/FortumoActivity;)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->f(Lcom/fortumo/android/FortumoActivity;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->g(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/FortumoService;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v1, v1, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->g(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v2, v2, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v2}, Lcom/fortumo/android/FortumoActivity;->h(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v3, v3, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v3}, Lcom/fortumo/android/FortumoActivity;->i(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/fortumo/android/FortumoService;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;Z)Z

    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    new-instance v1, Lcom/fortumo/android/ar;

    invoke-direct {v1, p0}, Lcom/fortumo/android/ar;-><init>(Lcom/fortumo/android/aq;)V

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_0
.end method
