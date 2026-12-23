.class public Lcom/dchoc/TapjoyWrapper;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/tapjoy/TapjoyDisplayAdNotifier;
.implements Lcom/tapjoy/TapjoyEarnedPointsNotifier;
.implements Lcom/tapjoy/TapjoyNotifier;
.implements Lcom/tapjoy/TapjoySpendPointsNotifier;


# static fields
.field public static adView:Landroid/view/View;

.field public static amtAdded:I

.field public static amtCreditedToHud:I

.field public static amtSpend:I

.field public static awardedPoints:I

.field public static instance:Lcom/dchoc/TapjoyWrapper;

.field public static totalPoints:I

.field public static update_display_ad:Z


# instance fields
.field final mUpdateResults:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/TapjoyWrapper;->update_display_ad:Z

    sput v0, Lcom/dchoc/TapjoyWrapper;->amtAdded:I

    sput v0, Lcom/dchoc/TapjoyWrapper;->amtSpend:I

    sput v0, Lcom/dchoc/TapjoyWrapper;->amtCreditedToHud:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/dchoc/TapjoyWrapper$1;

    invoke-direct {v0, p0}, Lcom/dchoc/TapjoyWrapper$1;-><init>(Lcom/dchoc/TapjoyWrapper;)V

    iput-object v0, p0, Lcom/dchoc/TapjoyWrapper;->mUpdateResults:Ljava/lang/Runnable;

    return-void
.end method

.method static synthetic access$000(Lcom/dchoc/TapjoyWrapper;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/TapjoyWrapper;->updateResultsInUi()V

    return-void
.end method

.method public static getInstance()Lcom/dchoc/TapjoyWrapper;
    .locals 1

    sget-object v0, Lcom/dchoc/TapjoyWrapper;->instance:Lcom/dchoc/TapjoyWrapper;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/TapjoyWrapper;

    invoke-direct {v0}, Lcom/dchoc/TapjoyWrapper;-><init>()V

    sput-object v0, Lcom/dchoc/TapjoyWrapper;->instance:Lcom/dchoc/TapjoyWrapper;

    :cond_0
    sget-object v0, Lcom/dchoc/TapjoyWrapper;->instance:Lcom/dchoc/TapjoyWrapper;

    return-object v0
.end method

.method private updateResultsInUi()V
    .locals 2

    sget-boolean v0, Lcom/dchoc/TapjoyWrapper;->update_display_ad:Z

    if-eqz v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/Display;->mainLayout:Landroid/widget/RelativeLayout;

    sget-object v1, Lcom/dchoc/TapjoyWrapper;->adView:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/TapjoyWrapper;->update_display_ad:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public displayBanner()V
    .locals 2

    const-string v0, "iDead"

    const-string v1, ">>>>>>>>>>>>>>>>>>>>> BANNEER ADS <<<<<<<<<<<<<<<<<<<<"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/tapjoy/TapjoyConnect;->enableBannerAdAutoRefresh(Z)V

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    sget-object v1, Lcom/tapjoy/TapjoyDisplayAdSize;->TJC_AD_BANNERSIZE_320X50:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/tapjoy/TapjoyConnect;->setBannerAdSize(Ljava/lang/String;)V

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/tapjoy/TapjoyConnect;->getDisplayAd(Lcom/tapjoy/TapjoyDisplayAdNotifier;)V

    return-void
.end method

.method public earnedTapPoints(I)V
    .locals 7

    const/4 v1, 0x0

    const/16 v6, 0xa

    const/4 v5, 0x1

    const/4 v4, 0x0

    const-string v0, "iDead"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "earned coins ::"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sput p1, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    const-string v0, "iDead"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AWARDED POINTS ARE______________"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/dchoc/TapjoyWrapper;->managePoints()V

    sget v0, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    if-ge v0, v6, :cond_0

    const/16 v0, 0xb28

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/String;

    sget v3, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    const/16 v2, 0x327

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-static {v0, v2, v1, v3, v4}, Lcom/dchoc/hud/WindowManager;->openNPCMonolog(Ljava/lang/String;ILcom/dchoc/idead/missions/Mission;II)V

    return-void

    :cond_0
    sget v0, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    rem-int/lit8 v0, v0, 0xa

    if-nez v0, :cond_1

    const/16 v0, 0xb29

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/String;

    sget v3, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    sget v0, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    if-le v0, v6, :cond_2

    sget v0, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    rem-int/lit8 v0, v0, 0xa

    if-eqz v0, :cond_2

    const/16 v0, 0xb27    # 4.001E-42f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/String;

    sget v3, Lcom/dchoc/TapjoyWrapper;->amtSpend:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v4

    sget v3, Lcom/dchoc/TapjoyWrapper;->amtCreditedToHud:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v5

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    move-object v0, v1

    goto :goto_0
.end method

.method public getDisplayAdResponse(Landroid/view/View;)V
    .locals 5

    sput-object p1, Lcom/dchoc/TapjoyWrapper;->adView:Landroid/view/View;

    sget-object v0, Lcom/dchoc/TapjoyWrapper;->adView:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    iget v0, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    sget-object v1, Lcom/dchoc/TapjoyWrapper;->adView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    const-string v2, "iDead"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "adView dimensions: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string/jumbo v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    div-int/lit8 v0, v0, 0x2

    div-int/lit8 v1, v1, 0x2

    invoke-direct {v2, v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x4

    shr-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iput v0, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    shr-int/lit8 v1, v1, 0x2

    sub-int/2addr v0, v1

    iput v0, v2, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    sget-object v0, Lcom/dchoc/TapjoyWrapper;->adView:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/TapjoyWrapper;->update_display_ad:Z

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/TapjoyWrapper;->mUpdateResults:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public getDisplayAdResponseFailed(Ljava/lang/String;)V
    .locals 3

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "getDisplayAd error: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getEarnedPoints()V
    .locals 2

    const-string v0, ">>>>>>>>>>>>>iDead"

    const-string v1, "GET UPDATED TAP-POINTS<<<<<<<<<<<<<<"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/tapjoy/TapjoyConnect;->getTapPoints(Lcom/tapjoy/TapjoyNotifier;)V

    return-void
.end method

.method public getSpendPointsResponse(Ljava/lang/String;I)V
    .locals 3

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CURRENCY NAME: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TOTAL POINTS REMAINING AFTER SPENT:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getSpendPointsResponseFailed(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getUpdatePoints(Ljava/lang/String;I)V
    .locals 3

    sput p2, Lcom/dchoc/TapjoyWrapper;->totalPoints:I

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CURRENCY NAME: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "TOTAL POINTS ARE ::::::::::"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/dchoc/TapjoyWrapper;->totalPoints:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AWARDED POINTS RESETED ::::::::::"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public getUpdatePointsFailed(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public initiallizeTapjoy()V
    .locals 3

    const-string v0, "iDead"

    const-string v1, ">>>>>>>>>>>>>>>>>>>>> INITIALIZING TAPJOY <<<<<<<<<<<<<<<<<<<<"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/tapjoy/TapjoyLog;->enableLogging(Z)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "fb0b9171-7e80-49d3-9a57-a3ab3d99db8b"

    const-string v2, "oo7OZhq88MRhrn4dIfJP"

    invoke-static {v0, v1, v2}, Lcom/tapjoy/TapjoyConnect;->requestTapjoyConnect(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/tapjoy/TapjoyConnect;->setEarnedPointsNotifier(Lcom/tapjoy/TapjoyEarnedPointsNotifier;)V

    return-void
.end method

.method public managePoints()V
    .locals 4

    const-string v0, "iDead"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MANAGING TOTAL POINTS :::::::"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/dchoc/TapjoyWrapper;->totalPoints:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x65

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItems(I)Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/Item;

    sget v1, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    div-int/lit8 v1, v1, 0xa

    sput v1, Lcom/dchoc/TapjoyWrapper;->amtAdded:I

    sget v1, Lcom/dchoc/TapjoyWrapper;->amtAdded:I

    mul-int/lit8 v1, v1, 0xa

    sput v1, Lcom/dchoc/TapjoyWrapper;->amtSpend:I

    sget v1, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    sget v2, Lcom/dchoc/TapjoyWrapper;->amtSpend:I

    sub-int/2addr v1, v2

    sput v1, Lcom/dchoc/TapjoyWrapper;->amtCreditedToHud:I

    sget v1, Lcom/dchoc/TapjoyWrapper;->amtSpend:I

    sget v2, Lcom/dchoc/TapjoyWrapper;->amtCreditedToHud:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Lcom/dchoc/TapjoyWrapper;->spendEarnedPoints(I)V

    sget v1, Lcom/dchoc/TapjoyWrapper;->amtCreditedToHud:I

    if-eqz v1, :cond_0

    sget v1, Lcom/dchoc/TapjoyWrapper;->amtCreditedToHud:I

    const/4 v2, 0x1

    invoke-static {v1, v2}, Lcom/dchoc/idead/player/PlayerProfile;->addEnergy(IZ)V

    :cond_0
    sget v1, Lcom/dchoc/TapjoyWrapper;->amtAdded:I

    if-eqz v1, :cond_1

    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    sget v2, Lcom/dchoc/TapjoyWrapper;->amtAdded:I

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    :cond_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Energy Amount - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Tapjoy Free Energy Pack Recieved"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Energy"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Earn Energy"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    return-void
.end method

.method public showMarketPlace()V
    .locals 1

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    invoke-virtual {v0}, Lcom/tapjoy/TapjoyConnect;->showOffers()V

    return-void
.end method

.method public spendEarnedPoints(I)V
    .locals 2

    const-string v0, ">>>>>>>>>>>>>iDead"

    const-string v1, "SPEND TAP-POINTS<<<<<<<<<<<<<<"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    invoke-virtual {v0, p1, p0}, Lcom/tapjoy/TapjoyConnect;->spendTapPoints(ILcom/tapjoy/TapjoySpendPointsNotifier;)V

    return-void
.end method
