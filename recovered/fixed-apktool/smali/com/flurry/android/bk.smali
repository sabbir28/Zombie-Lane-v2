.class final Lcom/flurry/android/bk;
.super Lcom/flurry/android/aj;
.source "SourceFile"


# direct methods
.method constructor <init>(Lcom/flurry/android/AdUnit;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/android/aj;-><init>(Lcom/flurry/android/AdUnit;)V

    return-void
.end method


# virtual methods
.method final a(Landroid/content/Context;Landroid/view/ViewGroup;)V
    .locals 3

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v1, Lcom/flurry/android/FlurryFullscreenTakeoverActivity;

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "frameIndex"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    invoke-static {p1, v0}, Lcom/flurry/android/ac;->a(Landroid/content/Context;Landroid/content/Intent;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void

    :cond_0
    const-string v0, "FlurryAgent"

    const-string v1, "Unable to launch FlurryFullscreenTakeoverActivity. Fix by declaring this Activity in your AndroidManifest.xml"

    invoke-static {v0, v1}, Lcom/flurry/android/bm;->b(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
