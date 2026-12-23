.class final Lcom/flurry/android/ad;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/mobclix/android/sdk/MobclixFullScreenAdViewListener;


# instance fields
.field private synthetic a:Lcom/flurry/android/ag;


# direct methods
.method constructor <init>(Lcom/flurry/android/ag;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/android/ad;->a:Lcom/flurry/android/ag;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final keywords()Ljava/lang/String;
    .locals 2

    const-string v0, "FlurryAgent"

    const-string v1, "Mobclix keyword callback."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method

.method public final onDismissAd(Lcom/mobclix/android/sdk/MobclixFullScreenAdView;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ad;->a:Lcom/flurry/android/ag;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ag;->onAdClosed(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Mobclix Interstitial ad dismissed."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onFailedLoad(Lcom/mobclix/android/sdk/MobclixFullScreenAdView;I)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ad;->a:Lcom/flurry/android/ag;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ag;->onAdUnFilled(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Mobclix Interstitial ad failed to load."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onFinishLoad(Lcom/mobclix/android/sdk/MobclixFullScreenAdView;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ad;->a:Lcom/flurry/android/ag;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ag;->onAdFilled(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Mobclix Interstitial ad successfully loaded."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final onPresentAd(Lcom/mobclix/android/sdk/MobclixFullScreenAdView;)V
    .locals 2

    iget-object v0, p0, Lcom/flurry/android/ad;->a:Lcom/flurry/android/ag;

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/android/ag;->onAdShown(Ljava/util/Map;)V

    const-string v0, "FlurryAgent"

    const-string v1, "Mobclix Interstitial ad successfully shown."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final query()Ljava/lang/String;
    .locals 2

    const-string v0, "FlurryAgent"

    const-string v1, "Mobclix query callback."

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    return-object v0
.end method
