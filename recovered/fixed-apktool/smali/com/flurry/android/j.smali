.class final Lcom/flurry/android/j;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/google/ads/AdListener;


# instance fields
.field private synthetic a:Lcom/flurry/android/ab;


# direct methods
.method constructor <init>(Lcom/flurry/android/ab;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onDismissScreen(Lcom/google/ads/Ad;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ab;->onAdClosed(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Admob Interstitial dismissed from screen."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onFailedToReceiveAd(Lcom/google/ads/Ad;Lcom/google/ads/AdRequest$ErrorCode;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ab;->onAdUnFilled(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Admob Interstitial failed to receive takeover."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onLeaveApplication(Lcom/google/ads/Ad;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ab;->onAdClicked(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Admob Interstitial leave application."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onPresentScreen(Lcom/google/ads/Ad;)V
    .locals 2

    const-string v0, "FlurryAgent"

    const-string v1, "Admob Interstitial present on screen."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onReceiveAd(Lcom/google/ads/Ad;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ab;->onAdFilled(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Admob Interstitial received takeover."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ab;->onAdShown(Ljava/util/Map;)V

    iget-object v0, p0, Lcom/flurry/android/j;->a:Lcom/flurry/android/ab;

    invoke-static {v0}, Lcom/flurry/android/ab;->a(Lcom/flurry/android/ab;)Lcom/google/ads/InterstitialAd;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/ads/InterstitialAd;->show()V

    return-void
.end method
