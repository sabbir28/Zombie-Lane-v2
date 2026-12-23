.class public final Lcom/dchoc/hud/WindowManager;
.super Ljava/lang/Object;


# static fields
.field public static final WINDOW_ACHIEVEMENT_AWARD:I = 0x11

.field public static final WINDOW_CRAFTING:I = 0x9

.field public static final WINDOW_CREATE_CHARACTER:I = 0x0

.field public static final WINDOW_CUSTOMIZATION:I = 0x19

.field public static final WINDOW_DAILY_REWARD:I = 0x4

.field public static final WINDOW_FINISH_BUILDING:I = 0xa

.field public static final WINDOW_INVALID:I = -0x1

.field public static final WINDOW_LEVEL_UP:I = 0x6

.field public static final WINDOW_LEVEL_UP_UPGRADE:I = 0x7

.field public static final WINDOW_LIFESTRIP:I = 0x10

.field public static final WINDOW_MARKET:I = 0x16

.field public static final WINDOW_MISSION:I = 0x1

.field public static final WINDOW_MISSION_COMPLETE:I = 0x2

.field public static final WINDOW_MISSION_COMPLETE_2:I = 0x1e

.field public static final WINDOW_MISSION_LIST:I = 0x1a

.field public static final WINDOW_NAMES:[Ljava/lang/String;

.field public static final WINDOW_NEW_ITEM:I = 0xe

.field public static final WINDOW_NPC_DIALOG:I = 0x13

.field public static final WINDOW_NPC_TEXTBOX:I = 0x5

.field public static final WINDOW_OUT_OF_AMMO:I = 0xc

.field public static final WINDOW_OUT_OF_CASH_OR_COINS:I = 0xb

.field public static final WINDOW_OUT_OF_ENERGY:I = 0x3

.field public static final WINDOW_RATE_APPLICATION:I = 0x1f

.field public static final WINDOW_SELL_ITEM:I = 0xf

.field public static final WINDOW_SETTINGS:I = 0x15

.field public static final WINDOW_SOCIAL:I = 0x12

.field public static final WINDOW_STUFF:I = 0x14

.field public static final WINDOW_SURVIVAL_TIP_INFO:I = 0x17

.field public static final WINDOW_TIMED_MISSION:I = 0xd

.field public static final WINDOW_TRADE_COLLECTION:I = 0x1d

.field public static final WINDOW_TRANSACTION_CONFIRMATION:I = 0x1b

.field public static final WINDOW_TRAVELING:I = 0x18

.field public static final WINDOW_VISIT_NEIGHBOR:I = 0x8

.field public static final WINDOW_WITHERED_CROPS:I = 0x1c

.field private static smOpenedWindows:Ljava/util/Vector;

.field private static smWindows:[Lcom/dchoc/windows/Window;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x4

    const/16 v0, 0x20

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "WINDOW_CREATE_CHARACTER"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "WINDOW_MISSION"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "WINDOW_MISSION_COMPLETE"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "WINDOW_OUT_OF_ENERGY"

    aput-object v2, v0, v1

    const-string v1, "WINDOW_DAILY_REWARD"

    aput-object v1, v0, v3

    const/4 v1, 0x5

    const-string v2, "WINDOW_NPC_TEXTBOX"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "WINDOW_LEVEL_UP"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "WINDOW_LEVEL_UP_UPGRADE"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "WINDOW_VISIT_NEIGHBOR"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "WINDOW_CRAFTING"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "WINDOW_FINISH_BUILDING"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "WINDOW_OUT_OF_CASH_OR_COINS"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "WINDOW_OUT_OF_AMMO"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "WINDOW_TIMED_MISSION"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "WINDOW_NEW_ITEM"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "WINDOW_SELL_ITEM"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "WINDOW_LIFESTRIP"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "WINDOW_ACHIEVEMENT_AWARD"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "WINDOW_SOCIAL"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "WINDOW_NPC_DIALOG"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "WINDOW_STUFF"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "WINDOW_SETTINGS"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "WINDOW_MARKET"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "WINDOW_SURVIVAL_TIP_INFO"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "WINDOW_TRAVELING"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "WINDOW_CUSTOMIZATION"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "WINDOW_MISSION_LIST"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "WINDOW_TRANSACTION_CONFIRMATION"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "WINDOW_WITHERED_CROPS"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "WINDOW_TRADE_COLLECTION"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "WINDOW_MISSION_COMPLETE_2"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "WINDOW_RATE_APPLICATION"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/hud/WindowManager;->WINDOW_NAMES:[Ljava/lang/String;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static closeWindow()V
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/Window;

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->close()V

    :cond_0
    return-void
.end method

.method public static closeWindow(I)V
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->close()V

    return-void
.end method

.method public static firstOpenedWindow()Lcom/dchoc/windows/Window;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/Window;

    return-object v0
.end method

.method public static forceCloseWindow()V
    .locals 2

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/Window;

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->closeForced()V

    sget-object v1, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_0
    return-void
.end method

.method public static getWindow(I)Lcom/dchoc/windows/Window;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static getWindowName(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->WINDOW_NAMES:[Ljava/lang/String;

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static init()V
    .locals 4

    const/4 v0, 0x0

    const/16 v1, 0x20

    new-array v1, v1, [Lcom/dchoc/windows/Window;

    new-instance v2, Lcom/dchoc/windows/WindowCreateCharacter;

    invoke-direct {v2}, Lcom/dchoc/windows/WindowCreateCharacter;-><init>()V

    aput-object v2, v1, v0

    const/4 v2, 0x1

    new-instance v3, Lcom/dchoc/windows/WindowMission;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowMission;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x2

    new-instance v3, Lcom/dchoc/windows/WindowMissionComplete;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowMissionComplete;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x3

    new-instance v3, Lcom/dchoc/windows/WindowOutOfEnergy;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowOutOfEnergy;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x4

    new-instance v3, Lcom/dchoc/windows/WindowDailyBonus;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowDailyBonus;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x5

    new-instance v3, Lcom/dchoc/windows/WindowNpcMonolog;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowNpcMonolog;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x6

    new-instance v3, Lcom/dchoc/windows/WindowLevelUp;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowLevelUp;-><init>()V

    aput-object v3, v1, v2

    const/4 v2, 0x7

    new-instance v3, Lcom/dchoc/windows/WindowLevelUpUpgrade;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowLevelUpUpgrade;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x8

    new-instance v3, Lcom/dchoc/windows/WindowVisitNeighbor;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowVisitNeighbor;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x9

    new-instance v3, Lcom/dchoc/windows/WindowCrafting;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowCrafting;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xa

    new-instance v3, Lcom/dchoc/windows/WindowFinishConstruction;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowFinishConstruction;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xb

    new-instance v3, Lcom/dchoc/windows/WindowOutOfCashCoins;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowOutOfCashCoins;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xc

    new-instance v3, Lcom/dchoc/windows/WindowOutOfAmmo;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowOutOfAmmo;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xd

    new-instance v3, Lcom/dchoc/windows/WindowTimedMission;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowTimedMission;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xe

    new-instance v3, Lcom/dchoc/windows/WindowNewItem;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowNewItem;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0xf

    new-instance v3, Lcom/dchoc/windows/WindowSellItem;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowSellItem;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x10

    new-instance v3, Lcom/dchoc/windows/WindowLifestrip;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowLifestrip;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x11

    new-instance v3, Lcom/dchoc/windows/WindowAchievementAward;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowAchievementAward;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x12

    new-instance v3, Lcom/dchoc/windows/WindowSocial;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowSocial;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x13

    new-instance v3, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowNpcDialog;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x14

    new-instance v3, Lcom/dchoc/windows/WindowStuff;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowStuff;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x15

    new-instance v3, Lcom/dchoc/windows/WindowSettings;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowSettings;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x16

    new-instance v3, Lcom/dchoc/windows/WindowMarket;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowMarket;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x17

    new-instance v3, Lcom/dchoc/windows/WindowSurvivalTip;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowSurvivalTip;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x18

    new-instance v3, Lcom/dchoc/windows/WindowTraveling;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowTraveling;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x19

    new-instance v3, Lcom/dchoc/windows/WindowCustomization;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowCustomization;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1a

    new-instance v3, Lcom/dchoc/windows/WindowMissionList;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowMissionList;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1b

    new-instance v3, Lcom/dchoc/windows/WindowTransactionConfirmation;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowTransactionConfirmation;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1c

    new-instance v3, Lcom/dchoc/windows/WindowWitheredCrops;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowWitheredCrops;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1d

    new-instance v3, Lcom/dchoc/windows/WindowTradeCollection;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowTradeCollection;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1e

    new-instance v3, Lcom/dchoc/windows/WindowMissionComplete;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowMissionComplete;-><init>()V

    aput-object v3, v1, v2

    const/16 v2, 0x1f

    new-instance v3, Lcom/dchoc/windows/WindowRateApp;

    invoke-direct {v3}, Lcom/dchoc/windows/WindowRateApp;-><init>()V

    aput-object v3, v1, v2

    sput-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    :goto_0
    sget-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    sget-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/windows/Window;->initialize()V

    sget-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v1, v1, v0

    invoke-virtual {v1, v0}, Lcom/dchoc/windows/Window;->setWindowTypeID(I)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static isEmpty()Z
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public static isNPCDialogOpen(I)Z
    .locals 2

    const/16 v1, 0x13

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->isWindowOpened(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowNpcDialog;->getMode()I

    move-result v0

    if-ne v0, p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isNPCDialogOpeningOrClosing()Z
    .locals 2

    const/4 v1, 0x5

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isOpening()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isClosing()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isWindowOpened(I)Z
    .locals 1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isOpened()Z

    move-result v0

    return v0
.end method

.method public static logicUpdate(I)V
    .locals 3

    const/4 v1, 0x1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/Window;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_1

    sput-boolean v1, Lcom/dchoc/hud/HUD;->UPDATE_GAME:Z

    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    sput-boolean v1, Lcom/dchoc/hud/HUD;->UPDATE_GAME:Z

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/Window;

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isOpened()Z

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    :goto_1
    sput-boolean v0, Lcom/dchoc/hud/HUD;->UPDATE_GAME:Z

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static openNPCDialog(I)V
    .locals 2

    const/16 v1, 0x13

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, v1

    check-cast v0, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/WindowNpcDialog;->setMode(I)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :cond_0
    return-void
.end method

.method public static openNPCMonolog(Ljava/lang/String;ILcom/dchoc/idead/missions/Mission;II)V
    .locals 7

    const/4 v6, 0x5

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, v6

    check-cast v0, Lcom/dchoc/windows/WindowNpcMonolog;

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->forceCloseWindow()V

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Lcom/dchoc/hud/WindowManager;->setNPCMonologOptions(Lcom/dchoc/windows/WindowNpcMonolog;Ljava/lang/String;ILcom/dchoc/idead/missions/Mission;II)V

    invoke-static {v6}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    return-void
.end method

.method public static openWindow(I)V
    .locals 3

    const/4 v2, 0x1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    if-nez p0, :cond_1

    :cond_0
    sget-object v0, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v0, v0, p0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->open()V

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    sget-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v1, v1, p0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    sget-object v1, Lcom/dchoc/hud/WindowManager;->smWindows:[Lcom/dchoc/windows/Window;

    aget-object v1, v1, p0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-static {v2}, Lcom/dchoc/hud/HUD;->closeTooltips(Z)V

    const/4 v0, 0x0

    invoke-static {v0, v2}, Lcom/dchoc/hud/HUD;->closeHealthBars(ZZ)V

    :cond_1
    return-void
.end method

.method public static pause()V
    .locals 1

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->firstOpenedWindow()Lcom/dchoc/windows/Window;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->invalidate()V

    :cond_0
    return-void
.end method

.method public static pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)Z
    .locals 2

    const/4 v1, 0x1

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/WindowManager;->smOpenedWindows:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/Window;

    invoke-virtual {v0, p0}, Lcom/dchoc/windows/Window;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->isModal()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method private static setNPCMonologOptions(Lcom/dchoc/windows/WindowNpcMonolog;Ljava/lang/String;ILcom/dchoc/idead/missions/Mission;II)V
    .locals 3

    const/4 v1, -0x1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcMonolog;->setModal(Z)V

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcMonolog;->setWideBubble(Z)V

    invoke-virtual {p0, p1}, Lcom/dchoc/windows/WindowNpcMonolog;->setText(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/dchoc/windows/WindowNpcMonolog;->setNPC(I)V

    invoke-virtual {p0, p3}, Lcom/dchoc/windows/WindowNpcMonolog;->setMission(Lcom/dchoc/idead/missions/Mission;)V

    if-ne p4, v1, :cond_0

    if-eq p5, v1, :cond_1

    :cond_0
    if-eqz v0, :cond_3

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/windows/WindowNpcMonolog;->setPosition(II)V

    :goto_0
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->getState()I

    move-result v0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_4

    :cond_2
    const/4 v0, 0x1

    :goto_1
    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcMonolog;->updateOkButton(Z)V

    return-void

    :cond_3
    invoke-virtual {p0, p4, p5}, Lcom/dchoc/windows/WindowNpcMonolog;->setPosition(II)V

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public static skipDrawingBackground()Z
    .locals 2

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->firstOpenedWindow()Lcom/dchoc/windows/Window;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/windows/Window;->skipDrawingBackground()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method
