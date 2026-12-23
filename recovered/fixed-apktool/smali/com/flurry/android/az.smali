.class final Lcom/flurry/android/az;
.super Landroid/widget/VideoView;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, p1}, Landroid/widget/VideoView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/flurry/android/az;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Lcom/flurry/android/az;->setFocusableInTouchMode(Z)V

    return-void
.end method


# virtual methods
.method public final seekTo(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/az;->getCurrentPosition()I

    move-result v0

    if-ge p1, v0, :cond_0

    invoke-super {p0, p1}, Landroid/widget/VideoView;->seekTo(I)V

    :cond_0
    return-void
.end method
