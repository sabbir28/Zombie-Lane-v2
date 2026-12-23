.class final Lcom/flurry/android/ag;
.super Lcom/flurry/android/AdNetworkView;
.source "SourceFile"


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;Lcom/flurry/android/AdCreative;)V
    .locals 4

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/flurry/android/AdNetworkView;-><init>(Landroid/content/Context;Lcom/flurry/android/bo;Lcom/flurry/android/bl;Lcom/flurry/android/AdCreative;)V

    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x80

    invoke-virtual {v1, v2, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :goto_0
    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    const-string v1, "com.mobclix.APPLICATION_ID"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/flurry/android/ag;->sAdNetworkApiKey:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "MobclixTestApp"

    const-string v1, "com.mobclix.APPLICATION_ID not set in manifest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/flurry/android/ag;->setFocusable(Z)V

    return-void

    :catch_0
    move-exception v1

    const-string v1, "FlurryAgent"

    const-string v2, "Cannot find manifest for app"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method


# virtual methods
.method public final initLayout(Landroid/content/Context;)V
    .locals 7

    const/16 v3, 0x140

    const/16 v1, 0xfa

    const/high16 v6, 0x3f000000    # 0.5f

    const/16 v4, 0x12c

    const/16 v2, 0x32

    iget-object v0, p0, Lcom/flurry/android/ag;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v0}, Lcom/flurry/android/AdCreative;->getFormat()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v5, "takeover"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/mobclix/android/sdk/MobclixFullScreenAdView;

    check-cast p1, Landroid/app/Activity;

    invoke-direct {v0, p1}, Lcom/mobclix/android/sdk/MobclixFullScreenAdView;-><init>(Landroid/app/Activity;)V

    new-instance v1, Lcom/flurry/android/ad;

    invoke-direct {v1, p0}, Lcom/flurry/android/ad;-><init>(Lcom/flurry/android/ag;)V

    invoke-virtual {v0, v1}, Lcom/mobclix/android/sdk/MobclixFullScreenAdView;->addMobclixAdViewListener(Lcom/mobclix/android/sdk/MobclixFullScreenAdViewListener;)Z

    invoke-virtual {v0}, Lcom/mobclix/android/sdk/MobclixFullScreenAdView;->requestAndDisplayAd()V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/flurry/android/ag;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v0}, Lcom/flurry/android/AdCreative;->getHeight()I

    move-result v0

    iget-object v5, p0, Lcom/flurry/android/ag;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v5}, Lcom/flurry/android/AdCreative;->getWidth()I

    move-result v5

    if-lt v5, v3, :cond_2

    if-lt v0, v2, :cond_2

    const-string v0, "FlurryAgent"

    const-string v5, "Determined Mobclix AdSize as BANNER"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/mobclix/android/sdk/MobclixMMABannerXLAdView;

    check-cast p1, Landroid/app/Activity;

    invoke-direct {v0, p1}, Lcom/mobclix/android/sdk/MobclixMMABannerXLAdView;-><init>(Landroid/content/Context;)V

    :goto_1
    new-instance v5, Lcom/flurry/android/am;

    invoke-direct {v5, p0}, Lcom/flurry/android/am;-><init>(Lcom/flurry/android/ag;)V

    invoke-virtual {v0, v5}, Lcom/mobclix/android/sdk/MobclixAdView;->addMobclixAdViewListener(Lcom/mobclix/android/sdk/MobclixAdViewListener;)Z

    instance-of v5, v0, Lcom/mobclix/android/sdk/MobclixMMABannerXLAdView;

    if-eqz v5, :cond_1

    :cond_1
    instance-of v5, v0, Lcom/mobclix/android/sdk/MobclixIABRectangleMAdView;

    if-eqz v5, :cond_4

    move v2, v3

    :goto_2
    invoke-virtual {p0}, Lcom/flurry/android/ag;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    int-to-float v2, v2

    mul-float/2addr v2, v3

    add-float/2addr v2, v6

    float-to-int v2, v2

    int-to-float v1, v1

    mul-float/2addr v1, v3

    add-float/2addr v1, v6

    float-to-int v1, v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3}, Lcom/mobclix/android/sdk/MobclixAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/mobclix/android/sdk/MobclixAdView;->setForegroundGravity(I)V

    invoke-virtual {p0, v0}, Lcom/flurry/android/ag;->addView(Landroid/view/View;)V

    const-wide/16 v1, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/mobclix/android/sdk/MobclixAdView;->setRefreshTime(J)V

    goto :goto_0

    :cond_2
    if-lt v5, v4, :cond_3

    if-lt v0, v1, :cond_3

    const-string v0, "FlurryAgent"

    const-string v5, "Determined Mobclix AdSize as IAB_RECT"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/mobclix/android/sdk/MobclixIABRectangleMAdView;

    check-cast p1, Landroid/app/Activity;

    invoke-direct {v0, p1}, Lcom/mobclix/android/sdk/MobclixIABRectangleMAdView;-><init>(Landroid/content/Context;)V

    goto :goto_1

    :cond_3
    const-string v0, "FlurryAgent"

    const-string v5, "Could not find Mobclix AdSize that matches size"

    invoke-static {v0, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_1

    :cond_4
    move v1, v2

    move v2, v4

    goto :goto_2
.end method
