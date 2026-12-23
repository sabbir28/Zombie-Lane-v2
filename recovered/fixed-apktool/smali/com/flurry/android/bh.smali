.class final Lcom/flurry/android/bh;
.super Lcom/flurry/android/aj;
.source "SourceFile"


# instance fields
.field private b:Ljava/lang/String;

.field private c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/flurry/android/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Lcom/flurry/android/r;Lcom/flurry/android/AdUnit;)V
    .locals 1

    invoke-direct {p0, p2}, Lcom/flurry/android/aj;-><init>(Lcom/flurry/android/AdUnit;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/android/bh;->b:Ljava/lang/String;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/flurry/android/bh;->c:Ljava/lang/ref/WeakReference;

    return-void
.end method


# virtual methods
.method final a(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 7

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/flurry/android/bh;->c:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/r;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/flurry/android/FlurryAgent;->b()Lcom/flurry/android/bo;

    move-result-object v1

    iget-object v3, v1, Lcom/flurry/android/bo;->d:Lcom/flurry/android/bn;

    iget-object v4, p0, Lcom/flurry/android/bh;->a:Ljava/lang/String;

    invoke-virtual {v3, v1, p1, p2, v4}, Lcom/flurry/android/bn;->a(Lcom/flurry/android/bo;Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;)Lcom/flurry/android/x;

    move-result-object v4

    invoke-virtual {v4}, Lcom/flurry/android/x;->removeAllViews()V

    invoke-virtual {v0, p1}, Lcom/flurry/android/r;->initLayout(Landroid/content/Context;)V

    invoke-virtual {v4}, Lcom/flurry/android/x;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq p2, v1, :cond_2

    invoke-virtual {v4}, Lcom/flurry/android/x;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    iget-object v1, v0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    if-eqz v1, :cond_1

    iget-object v1, v0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v1}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v5, 0x1

    if-ge v1, v5, :cond_4

    :cond_1
    move v1, v3

    :goto_1
    invoke-virtual {p2, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    :cond_2
    invoke-virtual {v0}, Lcom/flurry/android/r;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-nez v1, :cond_3

    invoke-virtual {v4, v0}, Lcom/flurry/android/x;->addView(Landroid/view/View;)V

    :cond_3
    invoke-virtual {v0, p2, v4}, Lcom/flurry/android/r;->a(Landroid/view/ViewGroup;Lcom/flurry/android/x;)V

    const-string v1, "rendered"

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/flurry/android/r;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_4
    iget-object v1, v0, Lcom/flurry/android/r;->c:Lcom/flurry/android/AdUnit;

    invoke-virtual {v1}, Lcom/flurry/android/AdUnit;->c()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/android/AdFrame;

    invoke-virtual {v1}, Lcom/flurry/android/AdFrame;->d()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/android/AdSpaceLayout;->e()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v5

    const/4 v6, 0x3

    if-ne v5, v6, :cond_6

    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x74

    if-ne v5, v6, :cond_5

    move v1, v2

    goto :goto_1

    :cond_5
    invoke-virtual {v1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x62

    if-ne v1, v2, :cond_6

    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    goto :goto_1

    :cond_6
    move v1, v3

    goto :goto_1
.end method
