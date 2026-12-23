.class final Lcom/flurry/android/au;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# instance fields
.field private synthetic a:Lcom/flurry/android/ap;


# direct methods
.method constructor <init>(Lcom/flurry/android/ap;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/au;->a:Lcom/flurry/android/ap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismiss(Landroid/content/DialogInterface;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/au;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->b(Lcom/flurry/android/ap;)Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/au;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->b(Lcom/flurry/android/ap;)Landroid/webkit/WebView;

    move-result-object v0

    const-string v1, "javascript:if(window.mraid){window.mraid.close();};"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method
