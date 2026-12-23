.class final Lcom/flurry/android/t;
.super Landroid/app/Dialog;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/flurry/android/bf;


# direct methods
.method constructor <init>(Lcom/flurry/android/bf;Landroid/content/Context;I)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/t;->a:Lcom/flurry/android/bf;

    invoke-direct {p0, p2, p3}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public final dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/flurry/android/t;->a:Lcom/flurry/android/bf;

    iget-object v1, v1, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/t;->a:Lcom/flurry/android/bf;

    iget-object v0, v0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    :cond_0
    return v0
.end method

.method public final dispatchTrackballEvent(Landroid/view/MotionEvent;)Z
    .locals 2

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/flurry/android/t;->a:Lcom/flurry/android/bf;

    iget-object v1, v1, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v1}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v0, p0, Lcom/flurry/android/t;->a:Lcom/flurry/android/bf;

    iget-object v0, v0, Lcom/flurry/android/bf;->a:Lcom/flurry/android/ap;

    invoke-static {v0}, Lcom/flurry/android/ap;->g(Lcom/flurry/android/ap;)Landroid/app/Activity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/Activity;->dispatchTrackballEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    :cond_0
    return v0
.end method
