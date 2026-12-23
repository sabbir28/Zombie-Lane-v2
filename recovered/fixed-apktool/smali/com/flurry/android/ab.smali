.class final Lcom/flurry/android/ab;
.super Lcom/flurry/android/AdNetworkView;
.source "SourceFile"


# static fields
.field private static e:Z


# instance fields
.field private f:Lcom/google/ads/InterstitialAd;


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

    const-string v1, "com.flurry.admob.MY_AD_UNIT_ID"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey:Ljava/lang/String;

    const-string v1, "com.flurry.admob.MYTEST_AD_DEVICE_ID"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    const-string v1, "com.flurry.admob.test"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/flurry/android/ab;->e:Z

    sget-object v0, Lcom/flurry/android/ab;->sAdNetworkApiKey:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "FlurryAgent"

    const-string v1, "com.flurry.admob.MY_AD_UNIT_ID not set in manifest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/flurry/android/ab;->setFocusable(Z)V

    return-void

    :catch_0
    move-exception v1

    const-string v1, "FlurryAgent"

    const-string v2, "Cannot find manifest for app"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method static synthetic a(Lcom/flurry/android/ab;)Lcom/google/ads/InterstitialAd;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/ab;->f:Lcom/google/ads/InterstitialAd;

    return-object v0
.end method


# virtual methods
.method public final initLayout(Landroid/content/Context;)V
    .locals 6

    const/16 v1, 0x140

    const/16 v0, 0x32

    const/high16 v5, 0x3f000000    # 0.5f

    iget-object v2, p0, Lcom/flurry/android/ab;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v2}, Lcom/flurry/android/AdCreative;->getFormat()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v3, "takeover"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/google/ads/InterstitialAd;

    check-cast p1, Landroid/app/Activity;

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Lcom/google/ads/InterstitialAd;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/flurry/android/ab;->f:Lcom/google/ads/InterstitialAd;

    new-instance v0, Lcom/flurry/android/j;

    invoke-direct {v0, p0}, Lcom/flurry/android/j;-><init>(Lcom/flurry/android/ab;)V

    iget-object v1, p0, Lcom/flurry/android/ab;->f:Lcom/google/ads/InterstitialAd;

    invoke-virtual {v1, v0}, Lcom/google/ads/InterstitialAd;->setAdListener(Lcom/google/ads/AdListener;)V

    new-instance v0, Lcom/google/ads/AdRequest;

    invoke-direct {v0}, Lcom/google/ads/AdRequest;-><init>()V

    sget-boolean v1, Lcom/flurry/android/ab;->e:Z

    if-eqz v1, :cond_0

    const-string v1, "FlurryAgent"

    const-string v2, "Admob AdView set to Test Mode."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/google/ads/AdRequest;->TEST_EMULATOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/ads/AdRequest;->addTestDevice(Ljava/lang/String;)Lcom/google/ads/AdRequest;

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    const-string v2, ""

    if-eq v1, v2, :cond_0

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/ads/AdRequest;->addTestDevice(Ljava/lang/String;)Lcom/google/ads/AdRequest;

    :cond_0
    iget-object v1, p0, Lcom/flurry/android/ab;->f:Lcom/google/ads/InterstitialAd;

    invoke-virtual {v1, v0}, Lcom/google/ads/InterstitialAd;->loadAd(Lcom/google/ads/AdRequest;)V

    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v3, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v3, v3

    iget v4, v2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v3, v4

    float-to-int v3, v3

    iget v4, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v4, v4

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float v2, v4, v2

    float-to-int v2, v2

    sget-object v4, Lcom/google/ads/AdSize;->IAB_LEADERBOARD:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getWidth()I

    move-result v4

    if-lt v2, v4, :cond_5

    sget-object v4, Lcom/google/ads/AdSize;->IAB_LEADERBOARD:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getHeight()I

    move-result v4

    if-lt v3, v4, :cond_5

    const-string v2, "FlurryAgent"

    const-string v3, "Determined Admob AdSize as IAB_LEADERBOARD"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Lcom/google/ads/AdSize;->IAB_LEADERBOARD:Lcom/google/ads/AdSize;

    :goto_1
    if-eqz v2, :cond_9

    new-instance v3, Lcom/google/ads/AdView;

    check-cast p1, Landroid/app/Activity;

    sget-object v4, Lcom/flurry/android/ab;->sAdNetworkApiKey:Ljava/lang/String;

    invoke-direct {v3, p1, v2, v4}, Lcom/google/ads/AdView;-><init>(Landroid/app/Activity;Lcom/google/ads/AdSize;Ljava/lang/String;)V

    sget-object v4, Lcom/google/ads/AdSize;->BANNER:Lcom/google/ads/AdSize;

    invoke-virtual {v2, v4}, Lcom/google/ads/AdSize;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :cond_2
    sget-object v4, Lcom/google/ads/AdSize;->IAB_MRECT:Lcom/google/ads/AdSize;

    invoke-virtual {v2, v4}, Lcom/google/ads/AdSize;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v1, 0x12c

    const/16 v0, 0xfa

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/android/ab;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, v1

    mul-float/2addr v1, v2

    add-float/2addr v1, v5

    float-to-int v1, v1

    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v5

    float-to-int v0, v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2}, Lcom/google/ads/AdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xe

    invoke-virtual {v3, v0}, Lcom/google/ads/AdView;->setGravity(I)V

    new-instance v0, Lcom/flurry/android/bg;

    invoke-direct {v0, p0}, Lcom/flurry/android/bg;-><init>(Lcom/flurry/android/ab;)V

    invoke-virtual {v3, v0}, Lcom/google/ads/AdView;->setAdListener(Lcom/google/ads/AdListener;)V

    invoke-virtual {p0, v3}, Lcom/flurry/android/ab;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/google/ads/AdRequest;

    invoke-direct {v0}, Lcom/google/ads/AdRequest;-><init>()V

    sget-boolean v1, Lcom/flurry/android/ab;->e:Z

    if-eqz v1, :cond_4

    const-string v1, "FlurryAgent"

    const-string v2, "Admob AdView set to Test Mode."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v1, Lcom/google/ads/AdRequest;->TEST_EMULATOR:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/ads/AdRequest;->addTestDevice(Ljava/lang/String;)Lcom/google/ads/AdRequest;

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    if-eqz v1, :cond_4

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    const-string v2, ""

    if-eq v1, v2, :cond_4

    sget-object v1, Lcom/flurry/android/ab;->sAdNetworkApiKey2:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/google/ads/AdRequest;->addTestDevice(Ljava/lang/String;)Lcom/google/ads/AdRequest;

    :cond_4
    invoke-virtual {v3, v0}, Lcom/google/ads/AdView;->loadAd(Lcom/google/ads/AdRequest;)V

    goto/16 :goto_0

    :cond_5
    sget-object v4, Lcom/google/ads/AdSize;->IAB_BANNER:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getWidth()I

    move-result v4

    if-lt v2, v4, :cond_6

    sget-object v4, Lcom/google/ads/AdSize;->IAB_BANNER:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getHeight()I

    move-result v4

    if-lt v3, v4, :cond_6

    const-string v2, "FlurryAgent"

    const-string v3, "Determined Admob AdSize as IAB_BANNER"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Lcom/google/ads/AdSize;->IAB_BANNER:Lcom/google/ads/AdSize;

    goto/16 :goto_1

    :cond_6
    sget-object v4, Lcom/google/ads/AdSize;->BANNER:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getWidth()I

    move-result v4

    if-lt v2, v4, :cond_7

    sget-object v4, Lcom/google/ads/AdSize;->BANNER:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getHeight()I

    move-result v4

    if-lt v3, v4, :cond_7

    const-string v2, "FlurryAgent"

    const-string v3, "Determined Admob AdSize as BANNER"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Lcom/google/ads/AdSize;->BANNER:Lcom/google/ads/AdSize;

    goto/16 :goto_1

    :cond_7
    sget-object v4, Lcom/google/ads/AdSize;->IAB_MRECT:Lcom/google/ads/AdSize;

    invoke-virtual {v4}, Lcom/google/ads/AdSize;->getWidth()I

    move-result v4

    if-lt v2, v4, :cond_8

    sget-object v2, Lcom/google/ads/AdSize;->IAB_MRECT:Lcom/google/ads/AdSize;

    invoke-virtual {v2}, Lcom/google/ads/AdSize;->getHeight()I

    move-result v2

    if-lt v3, v2, :cond_8

    const-string v2, "FlurryAgent"

    const-string v3, "Determined Admob AdSize as IAB_MRECT"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v2, Lcom/google/ads/AdSize;->IAB_MRECT:Lcom/google/ads/AdSize;

    goto/16 :goto_1

    :cond_8
    const-string v2, "FlurryAgent"

    const-string v3, "Could not find Admob AdSize that matches size"

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    goto/16 :goto_1

    :cond_9
    const-string v0, "FlurryAgent"

    const-string v1, "**********Could not load Admob Ad"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0
.end method
