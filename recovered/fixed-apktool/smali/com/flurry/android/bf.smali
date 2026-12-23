.class final Lcom/flurry/android/bf;
.super Landroid/webkit/WebChromeClient;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/flurry/android/ap;


# direct methods
.method synthetic constructor <init>(Lcom/flurry/android/ap;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/flurry/android/bf;-><init>(Lcom/flurry/android/ap;B)V

    return-void
.end method

.method private constructor <init>(Lcom/flurry/android/ap;B)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final onHideCustomView()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->h(Lcom/flurry/android/ap;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->l(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->l(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_2
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->j(Lcom/flurry/android/ap;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->j(Lcom/flurry/android/ap;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->h(Lcom/flurry/android/ap;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->hide()V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    :cond_3
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, v2}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/app/Dialog;)Landroid/app/Dialog;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->m(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient$CustomViewCallback;

    move-result-object v0

    invoke-interface {v0}, Landroid/webkit/WebChromeClient$CustomViewCallback;->onCustomViewHidden()V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->n(Lcom/flurry/android/ap;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/app/Activity;->setRequestedOrientation(I)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, v2}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/webkit/WebChromeClient$CustomViewCallback;)Landroid/webkit/WebChromeClient$CustomViewCallback;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, v2}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, v2}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/view/View;)Landroid/view/View;

    goto/16 :goto_0
.end method

.method public final onShowCustomView(Landroid/view/View;ILandroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 5

    const/4 v4, -0x1

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->h(Lcom/flurry/android/ap;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->i(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->i(Lcom/flurry/android/ap;)Landroid/webkit/WebChromeClient;

    move-result-object v0

    invoke-virtual {v0}, Landroid/webkit/WebChromeClient;->onHideCustomView()V

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, p1}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/view/View;)Landroid/view/View;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, p2}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;I)I

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0, p3}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/webkit/WebChromeClient$CustomViewCallback;)Landroid/webkit/WebChromeClient$CustomViewCallback;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    new-instance v1, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v2}, Lcom/flurry/android/ap;->f(Lcom/flurry/android/ap;)Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-static {v0, v1}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/widget/FrameLayout;)Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->j(Lcom/flurry/android/ap;)Landroid/widget/FrameLayout;

    move-result-object v0

    const/high16 v1, -0x1000000

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->j(Lcom/flurry/android/ap;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->h(Lcom/flurry/android/ap;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    invoke-direct {v2, v4, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->j(Lcom/flurry/android/ap;)Landroid/widget/FrameLayout;

    move-result-object v1

    invoke-virtual {v0, v1, v4, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;II)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    new-instance v1, Lcom/flurry/android/t;

    iget-object v2, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v2}, Lcom/flurry/android/ap;->f(Lcom/flurry/android/ap;)Landroid/content/Context;

    move-result-object v2

    const v3, 0x1030011

    invoke-direct {v1, p0, v2, v3}, Lcom/flurry/android/t;-><init>(Lcom/flurry/android/bf;Landroid/content/Context;I)V

    invoke-static {v0, v1}, Lcom/flurry/android/ap;->a(Lcom/flurry/android/ap;Landroid/app/Dialog;)Landroid/app/Dialog;

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/view/Window;->setType(I)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    new-instance v1, Lcom/flurry/android/s;

    invoke-direct {v1, p0}, Lcom/flurry/android/s;-><init>(Lcom/flurry/android/bf;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnShowListener(Landroid/content/DialogInterface$OnShowListener;)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    new-instance v1, Lcom/flurry/android/q;

    invoke-direct {v1, p0}, Lcom/flurry/android/q;-><init>(Lcom/flurry/android/bf;)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->k(Lcom/flurry/android/ap;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    :cond_2
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p2}, Landroid/app/Activity;->setRequestedOrientation(I)V

    goto/16 :goto_0
.end method

.method public final onShowCustomView(Landroid/view/View;Landroid/webkit/WebChromeClient$CustomViewCallback;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Activity;->getRequestedOrientation()I

    move-result v0

    invoke-virtual {p0, p1, v0, p2}, Lcom/flurry/android/bf;->onShowCustomView(Landroid/view/View;ILandroid/webkit/WebChromeClient$CustomViewCallback;)V

    goto :goto_0
.end method
