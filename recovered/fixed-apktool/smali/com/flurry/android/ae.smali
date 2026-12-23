.class final Lcom/flurry/android/ae;
.super Lcom/flurry/android/AdNetworkView;
.source "SourceFile"


# static fields
.field private static e:Z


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

    const-string v1, "com.flurry.inmobi.MY_APP_ID"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/flurry/android/ae;->sAdNetworkApiKey:Ljava/lang/String;

    const-string v1, "com.flurry.inmobi.test"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    sput-boolean v0, Lcom/flurry/android/ae;->e:Z

    sget-object v0, Lcom/flurry/android/ae;->sAdNetworkApiKey:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "FlurryAgent"

    const-string v1, "com.flurry.inmobi.MY_APP_ID not set in manifest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/flurry/android/ae;->setFocusable(Z)V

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
    .locals 8

    const/4 v7, 0x1

    const/high16 v6, 0x3f000000    # 0.5f

    const/16 v1, 0x140

    const/16 v0, 0x32

    const/4 v3, -0x1

    iget-object v2, p0, Lcom/flurry/android/ae;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v2}, Lcom/flurry/android/AdCreative;->getFormat()Ljava/lang/String;

    move-result-object v2

    const-string/jumbo v4, "takeover"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/inmobi/androidsdk/IMAdInterstitial;

    check-cast p1, Landroid/app/Activity;

    sget-object v1, Lcom/flurry/android/ae;->sAdNetworkApiKey:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Lcom/inmobi/androidsdk/IMAdInterstitial;-><init>(Landroid/app/Activity;Ljava/lang/String;)V

    new-instance v1, Lcom/flurry/android/m;

    invoke-direct {v1, p0}, Lcom/flurry/android/m;-><init>(Lcom/flurry/android/ae;)V

    invoke-virtual {v0, v1}, Lcom/inmobi/androidsdk/IMAdInterstitial;->setImAdInterstitialListener(Lcom/inmobi/androidsdk/IMAdInterstitialListener;)V

    new-instance v1, Lcom/inmobi/androidsdk/IMAdRequest;

    invoke-direct {v1}, Lcom/inmobi/androidsdk/IMAdRequest;-><init>()V

    sget-boolean v2, Lcom/flurry/android/ae;->e:Z

    if-eqz v2, :cond_0

    const-string v2, "FlurryAgent"

    const-string v3, "InMobi Interstitial set to Test Mode."

    invoke-static {v2, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1, v7}, Lcom/inmobi/androidsdk/IMAdRequest;->setTestMode(Z)V

    :cond_0
    invoke-virtual {v0, v1}, Lcom/inmobi/androidsdk/IMAdInterstitial;->loadNewAd(Lcom/inmobi/androidsdk/IMAdRequest;)V

    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v4, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v4, v4

    iget v5, v2, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v4, v5

    float-to-int v4, v4

    iget v5, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v5, v5

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    div-float v2, v5, v2

    float-to-int v2, v2

    const/16 v5, 0x2d8

    if-lt v2, v5, :cond_8

    const/16 v5, 0x5a

    if-lt v4, v5, :cond_8

    const-string v2, "FlurryAgent"

    const-string v4, "Determined InMobi AdSize as 728x90"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xb

    :goto_1
    if-eq v2, v3, :cond_d

    new-instance v4, Lcom/inmobi/androidsdk/IMAdView;

    check-cast p1, Landroid/app/Activity;

    sget-object v5, Lcom/flurry/android/ae;->sAdNetworkApiKey:Ljava/lang/String;

    invoke-direct {v4, p1, v2, v5}, Lcom/inmobi/androidsdk/IMAdView;-><init>(Landroid/app/Activity;ILjava/lang/String;)V

    const/16 v5, 0xf

    if-ne v2, v5, :cond_2

    :cond_2
    const/16 v5, 0xb

    if-ne v2, v5, :cond_3

    const/16 v1, 0x2d8

    const/16 v0, 0x5a

    :cond_3
    const/16 v5, 0xc

    if-ne v2, v5, :cond_4

    const/16 v1, 0x1d4

    const/16 v0, 0x3c

    :cond_4
    const/16 v5, 0xa

    if-ne v2, v5, :cond_5

    const/16 v1, 0x12c

    const/16 v0, 0xfa

    :cond_5
    const/16 v5, 0xd

    if-ne v2, v5, :cond_6

    const/16 v1, 0x78

    const/16 v0, 0x258

    :cond_6
    invoke-virtual {p0}, Lcom/flurry/android/ae;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, v1

    mul-float/2addr v1, v2

    add-float/2addr v1, v6

    float-to-int v1, v1

    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v6

    float-to-int v0, v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2}, Lcom/inmobi/androidsdk/IMAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v0, 0xe

    invoke-virtual {v4, v0}, Lcom/inmobi/androidsdk/IMAdView;->setGravity(I)V

    new-instance v0, Lcom/flurry/android/af;

    invoke-direct {v0, p0}, Lcom/flurry/android/af;-><init>(Lcom/flurry/android/ae;)V

    invoke-virtual {v4, v0}, Lcom/inmobi/androidsdk/IMAdView;->setIMAdListener(Lcom/inmobi/androidsdk/IMAdListener;)V

    invoke-virtual {p0, v4}, Lcom/flurry/android/ae;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/inmobi/androidsdk/IMAdRequest;

    invoke-direct {v0}, Lcom/inmobi/androidsdk/IMAdRequest;-><init>()V

    sget-boolean v1, Lcom/flurry/android/ae;->e:Z

    if-eqz v1, :cond_7

    const-string v1, "FlurryAgent"

    const-string v2, "InMobi AdView set to Test Mode."

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0, v7}, Lcom/inmobi/androidsdk/IMAdRequest;->setTestMode(Z)V

    :cond_7
    invoke-virtual {v4, v0}, Lcom/inmobi/androidsdk/IMAdView;->setIMAdRequest(Lcom/inmobi/androidsdk/IMAdRequest;)V

    invoke-virtual {v4, v3}, Lcom/inmobi/androidsdk/IMAdView;->setRefreshInterval(I)V

    invoke-virtual {v4}, Lcom/inmobi/androidsdk/IMAdView;->loadNewAd()V

    goto/16 :goto_0

    :cond_8
    const/16 v5, 0x1d4

    if-lt v2, v5, :cond_9

    const/16 v5, 0x3c

    if-lt v4, v5, :cond_9

    const-string v2, "FlurryAgent"

    const-string v4, "Determined InMobi AdSize as 468x60"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xc

    goto/16 :goto_1

    :cond_9
    if-lt v2, v1, :cond_a

    if-lt v4, v0, :cond_a

    const-string v2, "FlurryAgent"

    const-string v4, "Determined InMobi AdSize as 320x50"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xf

    goto/16 :goto_1

    :cond_a
    const/16 v5, 0x12c

    if-lt v2, v5, :cond_b

    const/16 v5, 0xfa

    if-lt v4, v5, :cond_b

    const-string v2, "FlurryAgent"

    const-string v4, "Determined InMobi AdSize as 300x250"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xa

    goto/16 :goto_1

    :cond_b
    const/16 v5, 0x78

    if-lt v2, v5, :cond_c

    const/16 v2, 0x258

    if-lt v4, v2, :cond_c

    const-string v2, "FlurryAgent"

    const-string v4, "Determined InMobi AdSize as 120x600"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v2, 0xd

    goto/16 :goto_1

    :cond_c
    const-string v2, "FlurryAgent"

    const-string v4, "Could not find InMobi AdSize that matches size"

    invoke-static {v2, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    move v2, v3

    goto/16 :goto_1

    :cond_d
    const-string v0, "FlurryAgent"

    const-string v1, "**********Could not load InMobi Ad"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0
.end method
