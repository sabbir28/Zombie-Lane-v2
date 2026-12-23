.class final Lcom/flurry/android/q;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field private synthetic a:Lcom/flurry/android/bf;


# direct methods
.method constructor <init>(Lcom/flurry/android/bf;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/q;->a:Lcom/flurry/android/bf;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/q;->a:Lcom/flurry/android/bf;

    iget-object v0, v0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->h(Lcom/flurry/android/ap;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/q;->a:Lcom/flurry/android/bf;

    iget-object v0, v0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->i(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/q;->a:Lcom/flurry/android/bf;

    iget-object v0, v0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->i(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebChromeClient;->onHideCustomView()V

    :cond_0
    return-void
.end method
