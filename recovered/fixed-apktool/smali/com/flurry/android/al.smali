.class final Lcom/flurry/android/al;
.super Lcom/flurry/android/AdNetworkView;
.source "SourceFile"


# instance fields
.field private e:Z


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

    const-string v1, "com.flurry.millennial.MYAPID"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/flurry/android/al;->sAdNetworkApiKey:Ljava/lang/String;

    if-nez v0, :cond_0

    const-string v0, "FlurryAgent"

    const-string v1, "com.flurry.millennial.MYAPID not set in manifest"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/flurry/android/al;->setFocusable(Z)V

    return-void

    :catch_0
    move-exception v1

    const-string v1, "FlurryAgent"

    const-string v2, "Cannot find manifest for app"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method static synthetic a(Lcom/flurry/android/al;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/al;->e:Z

    return v0
.end method


# virtual methods
.method public final initLayout(Landroid/content/Context;)V
    .locals 9

    const/16 v2, 0x12c

    const/16 v0, 0xfa

    const/high16 v8, 0x3f000000    # 0.5f

    const/16 v3, 0x140

    const/16 v1, 0x32

    iget-object v4, p0, Lcom/flurry/android/al;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v4}, Lcom/flurry/android/AdCreative;->getFormat()Ljava/lang/String;

    move-result-object v4

    const-string/jumbo v5, "takeover"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v0, Lcom/millennialmedia/android/MMAdView;

    move-object v1, p1

    check-cast v1, Landroid/app/Activity;

    sget-object v2, Lcom/flurry/android/al;->sAdNetworkApiKey:Ljava/lang/String;

    const-string v3, "MMFullScreenAdTransition"

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/millennialmedia/android/MMAdView;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Hashtable;)V

    const v1, 0x711e41a2

    invoke-virtual {v0, v1}, Lcom/millennialmedia/android/MMAdView;->setId(I)V

    new-instance v1, Lcom/flurry/android/ay;

    invoke-direct {v1, p0}, Lcom/flurry/android/ay;-><init>(Lcom/flurry/android/al;)V

    invoke-virtual {v0, v1}, Lcom/millennialmedia/android/MMAdView;->setListener(Lcom/millennialmedia/android/MMAdView$MMAdListener;)V

    invoke-virtual {v0}, Lcom/millennialmedia/android/MMAdView;->fetch()V

    invoke-virtual {v0}, Lcom/millennialmedia/android/MMAdView;->display()Z

    move-result v0

    iput-boolean v0, p0, Lcom/flurry/android/al;->e:Z

    iget-boolean v0, p0, Lcom/flurry/android/al;->e:Z

    if-eqz v0, :cond_0

    const-string v0, "FlurryAgent"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Millennial MMAdView Interstitial ad displayed immediately:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/flurry/android/al;->e:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_0
    const-string v0, "FlurryAgent"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Millennial MMAdView Interstitial ad did not display immediately:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/flurry/android/al;->e:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/flurry/android/al;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v4}, Lcom/flurry/android/AdCreative;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/flurry/android/al;->fAdCreative:Lcom/flurry/android/AdCreative;

    invoke-virtual {v5}, Lcom/flurry/android/AdCreative;->getWidth()I

    move-result v5

    if-lt v5, v3, :cond_3

    if-lt v4, v1, :cond_3

    const-string v4, "FlurryAgent"

    const-string v5, "Determined Millennial AdSize as MMBannerAdBottom"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v4, "MMBannerAdBottom"

    :goto_1
    if-eqz v4, :cond_5

    new-instance v5, Lcom/millennialmedia/android/MMAdView;

    check-cast p1, Landroid/app/Activity;

    sget-object v6, Lcom/flurry/android/al;->sAdNetworkApiKey:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-direct {v5, p1, v6, v4, v7}, Lcom/millennialmedia/android/MMAdView;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    const v6, 0x711e41a1

    invoke-virtual {v5, v6}, Lcom/millennialmedia/android/MMAdView;->setId(I)V

    const-string v6, "MMBannerAdBottom"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    :cond_2
    const-string v6, "MMBannerAdRectangle"

    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    move v1, v2

    :goto_2
    invoke-virtual {p0}, Lcom/flurry/android/al;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    int-to-float v1, v1

    mul-float/2addr v1, v2

    add-float/2addr v1, v8

    float-to-int v1, v1

    int-to-float v0, v0

    mul-float/2addr v0, v2

    add-float/2addr v0, v8

    float-to-int v0, v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2}, Lcom/millennialmedia/android/MMAdView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/flurry/android/ak;

    invoke-direct {v0, p0}, Lcom/flurry/android/ak;-><init>(Lcom/flurry/android/al;)V

    invoke-virtual {v5, v0}, Lcom/millennialmedia/android/MMAdView;->setListener(Lcom/millennialmedia/android/MMAdView$MMAdListener;)V

    invoke-virtual {p0, v5}, Lcom/flurry/android/al;->addView(Landroid/view/View;)V

    goto/16 :goto_0

    :cond_3
    if-lt v5, v2, :cond_4

    if-lt v4, v0, :cond_4

    const-string v4, "FlurryAgent"

    const-string v5, "Determined Millennial AdSize as MMBannerAdRectangle"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const-string v4, "MMBannerAdRectangle"

    goto :goto_1

    :cond_4
    const-string v4, "FlurryAgent"

    const-string v5, "Could not find Millennial AdSize that matches size"

    invoke-static {v4, v5}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v4, 0x0

    goto :goto_1

    :cond_5
    const-string v0, "FlurryAgent"

    const-string v1, "**********Could not load Millennial Ad"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_0

    :cond_6
    move v0, v1

    move v1, v3

    goto :goto_2
.end method
