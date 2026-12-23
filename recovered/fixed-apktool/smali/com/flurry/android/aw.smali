.class final Lcom/flurry/android/aw;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/jumptap/adtag/JtAdViewListener;


# instance fields
.field private synthetic a:Lcom/flurry/android/g;


# direct methods
.method constructor <init>(Lcom/flurry/android/g;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/aw;->a:Lcom/flurry/android/g;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAdError(Lcom/jumptap/adtag/JtAdView;II)V
    .locals 2

    const-string v0, "FlurryAgent"

    const-string v1, "Jumptap Interstitial error."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onFocusChange(Lcom/jumptap/adtag/JtAdView;IZ)V
    .locals 2

    const-string v0, "FlurryAgent"

    const-string v1, "Jumptap Interstitial focus changed."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onInterstitialDismissed(Lcom/jumptap/adtag/JtAdView;I)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/aw;->a:Lcom/flurry/android/g;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/g;->onAdClosed(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Jumptap Interstitial dismissed."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onNewAd(Lcom/jumptap/adtag/JtAdView;ILjava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/aw;->a:Lcom/flurry/android/g;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/g;->onAdFilled(Ljava/util/Map;)V

    iget-object v0, p0, Lcom/flurry/android/aw;->a:Lcom/flurry/android/g;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/g;->onAdShown(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Jumptap Interstitial new ad."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onNoAdFound(Lcom/jumptap/adtag/JtAdView;I)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/aw;->a:Lcom/flurry/android/g;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/g;->onAdUnFilled(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Jumptap Interstitial no ad found."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
