.class public Lcom/dchoc/hud/HUDGame;
.super Lcom/dchoc/hud/HUDCollection;


# static fields
.field private static final BUTTON_FREE_ENERGY:I = 0xa

.field public static final STATE_AT_FRIENDS_PLACE:I = 0x1

.field public static final STATE_BUYING:I = 0x4

.field public static final STATE_HIRING:I = 0x6

.field public static final STATE_HOME:I = 0x0

.field public static final STATE_MOVING:I = 0x3

.field public static final STATE_PLANTING:I = 0x2

.field public static final STATE_SELECTING:I = 0x5


# instance fields
.field private mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

.field private mBricksCounter:Lcom/dchoc/hud/HUDCounter;

.field private mButtonFreeEnergy:Lcom/dchoc/hud/HUDButton;

.field private mCashCounter:Lcom/dchoc/hud/HUDCounter;

.field private mCoinsCounter:Lcom/dchoc/hud/HUDCounter;

.field private mCollectionBar:Lcom/dchoc/hud/HUDCollectionBar;

.field private mComboMeter:Lcom/dchoc/hud/HUDCombo;

.field private mEdit:Lcom/dchoc/hud/HUDEdit;

.field private mEnergyProgressbar:Lcom/dchoc/hud/HUDProgressbarEnergy;

.field private mExperienceProgressbar:Lcom/dchoc/hud/HUDProgressbarExperience;

.field private mFoldable:Lcom/dchoc/hud/HUDFoldable;

.field private mFoodCounter:Lcom/dchoc/hud/HUDCounter;

.field private mFriendsPlace:Lcom/dchoc/hud/HUDFriendsPlace;

.field private mMissions:Lcom/dchoc/hud/HUDMissions;

.field private mNeighborFoldable:Lcom/dchoc/hud/HUDNeighborFoldable;

.field private mPaperDoll:Lcom/dchoc/hud/HUDPaperDoll;

.field private mSpeechBubbleDuration:I

.field private mSpeechBubbleObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private mState:I


# direct methods
.method protected constructor <init>()V
    .locals 11

    const/4 v10, 0x1

    const/4 v3, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v7

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x2

    const v2, 0x10035

    move v4, v3

    move v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoodCounter:Lcom/dchoc/hud/HUDCounter;

    new-instance v0, Lcom/dchoc/hud/HUDCounter;

    const/4 v1, 0x3

    const v2, 0x10019

    move v4, v3

    move v5, v10

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mBricksCounter:Lcom/dchoc/hud/HUDCounter;

    new-instance v4, Lcom/dchoc/hud/HUDCounter;

    const v6, 0x1002d

    const/4 v9, 0x6

    move v5, v10

    move v8, v3

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v4, p0, Lcom/dchoc/hud/HUDGame;->mCashCounter:Lcom/dchoc/hud/HUDCounter;

    new-instance v4, Lcom/dchoc/hud/HUDCounter;

    const v6, 0x1001d

    const/4 v9, 0x5

    move v5, v3

    move v8, v3

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/hud/HUDCounter;-><init>(IIIIB)V

    iput-object v4, p0, Lcom/dchoc/hud/HUDGame;->mCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoodCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mBricksCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCashCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDProgressbarEnergy;

    const v1, 0x10025

    const v2, 0x1003d

    const v4, 0x125ed

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/hud/HUDProgressbarEnergy;-><init>(III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEnergyProgressbar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    new-instance v0, Lcom/dchoc/hud/HUDProgressbarExperience;

    const v1, 0x10021

    const v2, 0x10039

    const v4, 0x10045

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/hud/HUDProgressbarExperience;-><init>(III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mExperienceProgressbar:Lcom/dchoc/hud/HUDProgressbarExperience;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEnergyProgressbar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mExperienceProgressbar:Lcom/dchoc/hud/HUDProgressbarExperience;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDCombo;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    invoke-direct {v0, v1, v3}, Lcom/dchoc/hud/HUDCombo;-><init>(II)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mComboMeter:Lcom/dchoc/hud/HUDCombo;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mComboMeter:Lcom/dchoc/hud/HUDCombo;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDCollectionBar;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollectionBar;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCollectionBar:Lcom/dchoc/hud/HUDCollectionBar;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCollectionBar:Lcom/dchoc/hud/HUDCollectionBar;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDMissions;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDMissions;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mMissions:Lcom/dchoc/hud/HUDMissions;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mMissions:Lcom/dchoc/hud/HUDMissions;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDFoldable;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDFoldable;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoldable:Lcom/dchoc/hud/HUDFoldable;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoldable:Lcom/dchoc/hud/HUDFoldable;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDNeighborFoldable;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mNeighborFoldable:Lcom/dchoc/hud/HUDNeighborFoldable;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mNeighborFoldable:Lcom/dchoc/hud/HUDNeighborFoldable;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDPaperDoll;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDPaperDoll;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mPaperDoll:Lcom/dchoc/hud/HUDPaperDoll;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mPaperDoll:Lcom/dchoc/hud/HUDPaperDoll;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDFriendsPlace;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDFriendsPlace;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFriendsPlace:Lcom/dchoc/hud/HUDFriendsPlace;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFriendsPlace:Lcom/dchoc/hud/HUDFriendsPlace;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDEdit;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDEdit;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDGame;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v4, Lcom/dchoc/hud/HUDButton;

    const/16 v5, 0xa

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    add-int/lit8 v6, v0, -0x1e

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    shr-int/lit8 v7, v0, 0x1

    const v8, 0x14032

    const/4 v9, -0x1

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v4, p0, Lcom/dchoc/hud/HUDGame;->mButtonFreeEnergy:Lcom/dchoc/hud/HUDButton;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iput v3, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleDuration:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCashCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v10}, Lcom/dchoc/hud/HUDCounter;->setAnimated(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v10}, Lcom/dchoc/hud/HUDCounter;->setAnimated(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mBricksCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v10}, Lcom/dchoc/hud/HUDCounter;->setAnimated(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoodCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v10}, Lcom/dchoc/hud/HUDCounter;->setAnimated(Z)V

    invoke-virtual {p0, v3}, Lcom/dchoc/hud/HUDGame;->changeState(I)V

    return-void
.end method

.method private cancelPlayerActions()V
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    :cond_0
    return-void
.end method


# virtual methods
.method public addAcceptHelp(Lcom/dchoc/idead/characters/NeighborCharacter;)V
    .locals 3

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->getObjects()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDAcceptHelp;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAcceptHelp;->getNeighbor()Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    if-eq v0, p1, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    new-instance v0, Lcom/dchoc/hud/HUDAcceptHelp;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDAcceptHelp;-><init>()V

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAcceptHelp;->setNeighbor(Lcom/dchoc/idead/characters/NeighborCharacter;)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    goto :goto_0
.end method

.method public callback(I)V
    .locals 6

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "Zombie_Lane_Android_Video_Ad_Space"

    sget-object v2, Lcom/flurry/android/FlurryAdSize;->FULLSCREEN:Lcom/flurry/android/FlurryAdSize;

    const-wide/16 v3, 0x3e8

    invoke-static {v0, v1, v2, v3, v4}, Lcom/flurry/android/FlurryAgent;->isAdAvailable(Landroid/content/Context;Ljava/lang/String;Lcom/flurry/android/FlurryAdSize;J)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v2, Landroid/widget/RelativeLayout;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-direct {v0, v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "Zombie_Lane_Android_Video_Ad_Space"

    sget-object v3, Lcom/flurry/android/FlurryAdSize;->FULLSCREEN:Lcom/flurry/android/FlurryAdSize;

    const-wide/16 v4, 0x1388

    invoke-static/range {v0 .. v5}, Lcom/flurry/android/FlurryAgent;->getAd(Landroid/content/Context;Ljava/lang/String;Landroid/view/ViewGroup;Lcom/flurry/android/FlurryAdSize;J)Z

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/DCiDead;->flurryAdsHandler:Landroid/os/Handler;

    sget-object v1, Lcom/dchoc/DCiDead;->flurryAdsRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0xa
        :pswitch_0
    .end packed-switch
.end method

.method public changeState(I)V
    .locals 5

    const/4 v4, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDGame;->setAllVisible(Z)V

    packed-switch p1, :pswitch_data_0

    :goto_0
    iput p1, p0, Lcom/dchoc/hud/HUDGame;->mState:I

    return-void

    :pswitch_0
    iget-object v3, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    if-nez p1, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDCollection;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDGame;->mFoldable:Lcom/dchoc/hud/HUDFoldable;

    if-nez p1, :cond_2

    move v0, v1

    :goto_2
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDFoldable;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDGame;->mNeighborFoldable:Lcom/dchoc/hud/HUDNeighborFoldable;

    if-nez p1, :cond_3

    move v0, v1

    :goto_3
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDGame;->mFriendsPlace:Lcom/dchoc/hud/HUDFriendsPlace;

    if-ne p1, v1, :cond_4

    move v0, v1

    :goto_4
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDFriendsPlace;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDEdit;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEnergyProgressbar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    if-nez p1, :cond_0

    move v1, v2

    :cond_0
    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setMode(I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->changeState(I)V

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v2

    goto :goto_3

    :cond_4
    move v0, v2

    goto :goto_4

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoldable:Lcom/dchoc/hud/HUDFoldable;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDFoldable;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFriendsPlace:Lcom/dchoc/hud/HUDFriendsPlace;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDFriendsPlace;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mPaperDoll:Lcom/dchoc/hud/HUDPaperDoll;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDPaperDoll;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDGame;->mCashCounter:Lcom/dchoc/hud/HUDCounter;

    if-ne p1, v4, :cond_5

    move v0, v1

    :goto_5
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDCounter;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    if-ne p1, v4, :cond_6

    :goto_6
    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCounter;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoodCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCounter;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mBricksCounter:Lcom/dchoc/hud/HUDCounter;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCounter;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mExperienceProgressbar:Lcom/dchoc/hud/HUDProgressbarExperience;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDProgressbarExperience;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEnergyProgressbar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mComboMeter:Lcom/dchoc/hud/HUDCombo;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCombo;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mMissions:Lcom/dchoc/hud/HUDMissions;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDMissions;->setVisible(Z)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDGame;->cancelPlayerActions()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDEdit;->changeState(I)V

    goto/16 :goto_0

    :cond_5
    move v0, v2

    goto :goto_5

    :cond_6
    move v1, v2

    goto :goto_6

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public getBricksCounter()Lcom/dchoc/hud/HUDCounter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mBricksCounter:Lcom/dchoc/hud/HUDCounter;

    return-object v0
.end method

.method public getCoinsCounter()Lcom/dchoc/hud/HUDCounter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCoinsCounter:Lcom/dchoc/hud/HUDCounter;

    return-object v0
.end method

.method public getCollectionBar()Lcom/dchoc/hud/HUDCollectionBar;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mCollectionBar:Lcom/dchoc/hud/HUDCollectionBar;

    return-object v0
.end method

.method public getCombo()Lcom/dchoc/hud/HUDCombo;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mComboMeter:Lcom/dchoc/hud/HUDCombo;

    return-object v0
.end method

.method public getEnergyProgressbar()Lcom/dchoc/hud/HUDProgressbarEnergy;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEnergyProgressbar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    return-object v0
.end method

.method public getFoldable()Lcom/dchoc/hud/HUDFoldable;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoldable:Lcom/dchoc/hud/HUDFoldable;

    return-object v0
.end method

.method public getFoodCounter()Lcom/dchoc/hud/HUDCounter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFoodCounter:Lcom/dchoc/hud/HUDCounter;

    return-object v0
.end method

.method public getFriendsPlace()Lcom/dchoc/hud/HUDFriendsPlace;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mFriendsPlace:Lcom/dchoc/hud/HUDFriendsPlace;

    return-object v0
.end method

.method public getHUDEdit()Lcom/dchoc/hud/HUDEdit;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    return-object v0
.end method

.method public getMissions()Lcom/dchoc/hud/HUDMissions;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mMissions:Lcom/dchoc/hud/HUDMissions;

    return-object v0
.end method

.method public getNeighborFoldable()Lcom/dchoc/hud/HUDNeighborFoldable;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mNeighborFoldable:Lcom/dchoc/hud/HUDNeighborFoldable;

    return-object v0
.end method

.method public getPaperDoll()Lcom/dchoc/hud/HUDPaperDoll;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mPaperDoll:Lcom/dchoc/hud/HUDPaperDoll;

    return-object v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDGame;->mState:I

    return v0
.end method

.method public getXPProgressbar()Lcom/dchoc/hud/HUDProgressbarExperience;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mExperienceProgressbar:Lcom/dchoc/hud/HUDProgressbarExperience;

    return-object v0
.end method

.method public logicUpdate(I)V
    .locals 3

    const/4 v0, 0x1

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    iget v1, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleDuration:I

    if-ltz v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleDuration:I

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleDuration:I

    iget v1, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleDuration:I

    if-gez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->getTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)Lcom/dchoc/windows/WindowTooltip;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1, v0}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    :cond_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDGame;->mExperienceProgressbar:Lcom/dchoc/hud/HUDProgressbarExperience;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXp()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDProgressbarExperience;->setValue(I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDGame;->mPaperDoll:Lcom/dchoc/hud/HUDPaperDoll;

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDPaperDoll;->logicUpdate(I)V

    sget-boolean v1, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDGame;->mButtonFreeEnergy:Lcom/dchoc/hud/HUDButton;

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v2

    if-nez v2, :cond_2

    :goto_0
    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    :cond_1
    return-void

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public removeAcceptHelp(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->getObjects()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDAcceptHelp;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAcceptHelp;->getNeighbor()Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-ne v0, p1, :cond_1

    invoke-virtual {v2, v1}, Ljava/util/Vector;->removeElementAt(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public removeAcceptHelps()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mAcceptHelp:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->removeObjects()V

    return-void
.end method

.method public resetState()V
    .locals 2

    const/4 v1, 0x1

    iget v0, p0, Lcom/dchoc/hud/HUDGame;->mState:I

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDGame;->mState:I

    if-ne v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDEdit;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDGame;->mEdit:Lcom/dchoc/hud/HUDEdit;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDEdit;->cancelCurrentState()V

    :cond_2
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->forceCloseWindow()V

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0
.end method

.method public showSpeechBubble(Lcom/dchoc/idead/isometric/IsometricObject;II)V
    .locals 6

    const/4 v2, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {}, Lcom/dchoc/hud/HUD;->getNextTooltip()Lcom/dchoc/windows/WindowTooltip;

    move-result-object v1

    const/4 v3, 0x0

    move-object v0, p1

    move v4, p2

    move-object v5, v2

    invoke-static/range {v0 .. v5}, Lcom/dchoc/hud/HUD;->initSceneTooltip(Lcom/dchoc/idead/isometric/IsometricObject;Lcom/dchoc/windows/WindowTooltip;Lcom/dchoc/hud/HealthBar;IILjava/lang/String;)V

    iput p3, p0, Lcom/dchoc/hud/HUDGame;->mSpeechBubbleDuration:I

    goto :goto_0
.end method
