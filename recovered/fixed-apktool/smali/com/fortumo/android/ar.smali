.class final Lcom/fortumo/android/ar;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/aq;


# direct methods
.method constructor <init>(Lcom/fortumo/android/aq;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v0, v0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->d(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/dp;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, "ServiceFetcher seems to be null in onServiceConnected(), Activity probably lost, aborting .."

    invoke-static {v0}, Lcom/fortumo/android/eo;->c(Ljava/lang/String;)I

    iget-object v0, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v0, v0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->e(Lcom/fortumo/android/FortumoActivity;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v0, v0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;Z)Z

    iget-object v0, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v0, v0, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v0, v0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->d(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/dp;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v1, v1, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v1, v1, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    iget-object v2, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v2, v2, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v2, v2, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v2}, Lcom/fortumo/android/FortumoActivity;->h(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/fortumo/android/ar;->a:Lcom/fortumo/android/aq;

    iget-object v3, v3, Lcom/fortumo/android/aq;->a:Lcom/fortumo/android/ap;

    iget-object v3, v3, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v3}, Lcom/fortumo/android/FortumoActivity;->i(Lcom/fortumo/android/FortumoActivity;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/fortumo/android/dp;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method
