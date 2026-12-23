.class public Lcom/dchoc/hud/HUDButton;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final BUTTON_HUD_SLOT:I = 0x9858

.field public static final BUTTON_RETRY_CONNECT_TO_APPSTORE:I = 0xcf08

.field public static final BUTTON_SKIP_COLLECTION:I = 0xc738

.field private static final BUTTON_STATES:[Ljava/lang/String;

.field public static final BUTTON_TRADE_COLLECTION:I = 0xc739

.field public static final BUTTON_TYPE_APPSTORE:I = 0x0

.field public static final BUTTON_TYPE_FACEBOOK:I = 0x1

.field public static final BUTTON_TYPE_GREEN:I = 0x3

.field public static final BUTTON_TYPE_GREEN_BIG:I = 0x2

.field public static final BUTTON_TYPE_GREEN_SMALL:I = 0x4

.field public static final BUTTON_TYPE_GREY:I = 0x5

.field public static final BUTTON_TYPE_PURPLE:I = 0x6

.field public static final BUTTON_TYPE_YELLOW_BIG:I = 0x7

.field public static final BUTTON_WINDOW_ACHIEVEMENT_AWARD_CLOSE:I = 0x61a8

.field public static final BUTTON_WINDOW_ACHIEVEMENT_REWARD_CLOSE:I = 0xcb20

.field public static final BUTTON_WINDOW_CHRISTMAS_CLOSE:I = 0xd2f0

.field public static final BUTTON_WINDOW_CREATE_CHARACTER_CUSTOM:I = 0x2afa

.field public static final BUTTON_WINDOW_CREATE_CHARACTER_PLAY:I = 0x2af8

.field public static final BUTTON_WINDOW_CREATE_CHARACTER_RANDOM:I = 0x2af9

.field public static final BUTTON_WINDOW_CUSTOMIZATION_CLOSE:I = 0x9470

.field public static final BUTTON_WINDOW_CUSTOMIZATION_FEMALE:I = 0xc29

.field public static final BUTTON_WINDOW_CUSTOMIZATION_MALE:I = 0xc28

.field public static final BUTTON_WINDOW_CUSTOMIZATION_SKIN1:I = 0xc2a

.field public static final BUTTON_WINDOW_CUSTOMIZATION_SKIN2:I = 0xc2b

.field public static final BUTTON_WINDOW_CUSTOMIZATION_SKIN3:I = 0xc2c

.field public static final BUTTON_WINDOW_CUSTOMIZATION_SKIN4:I = 0xc2d

.field public static final BUTTON_WINDOW_DAILY_BONUS_CLOSE:I = 0x2329

.field public static final BUTTON_WINDOW_GET_ENERGY:I = 0xdea8

.field public static final BUTTON_WINDOW_LEVEL_UP_CLOSE:I = 0x3a98

.field public static final BUTTON_WINDOW_LIFESTRIP_OK:I = 0x5dc0

.field public static final BUTTON_WINDOW_MARKET_CLOSE:I = 0x8ca0

.field public static final BUTTON_WINDOW_MISSION_COMPLETE_CLOSE:I = 0x36b0

.field public static final BUTTON_WINDOW_MISSION_LIST_CLOSE:I = 0x9c40

.field public static final BUTTON_WINDOW_MONSTER_BUY_COLLECTIBLE:I = 0xfa9

.field public static final BUTTON_WINDOW_MONSTER_TRADE_COLLECTION:I = 0xfa3

.field public static final BUTTON_WINDOW_NEW_ITEM_CLOSE:I = 0x3e82

.field public static final BUTTON_WINDOW_NEW_ITEM_EQUIP:I = 0x3e81

.field public static final BUTTON_WINDOW_NEW_ITEM_STORE:I = 0x3e80

.field public static final BUTTON_WINDOW_NPC_DLG_APPSTORE:I = 0x7d01

.field public static final BUTTON_WINDOW_NPC_DLG_CANCEL:I = 0x7d06

.field public static final BUTTON_WINDOW_NPC_DLG_FACEBOOK:I = 0x7d02

.field public static final BUTTON_WINDOW_NPC_DLG_GO_BACK:I = 0x7d05

.field public static final BUTTON_WINDOW_NPC_DLG_INVENTORY:I = 0x7d09

.field public static final BUTTON_WINDOW_NPC_DLG_NOT_NOW:I = 0x7d04

.field public static final BUTTON_WINDOW_NPC_DLG_OK:I = 0x7d0a

.field public static final BUTTON_WINDOW_NPC_DLG_PLAY:I = 0x7d07

.field public static final BUTTON_WINDOW_NPC_DLG_POST:I = 0x7d08

.field public static final BUTTON_WINDOW_NPC_DLG_RETRY:I = 0x7d03

.field public static final BUTTON_WINDOW_NPC_MONOLOG_OK:I = 0x59d8

.field public static final BUTTON_WINDOW_OUT_OF_AMMO_CLOSE:I = 0x4e20

.field public static final BUTTON_WINDOW_OUT_OF_CASH_COINS_CLOSE:I = 0x4650

.field public static final BUTTON_WINDOW_OUT_OF_CASH_OR_COINS_BUY:I = 0x4651

.field public static final BUTTON_WINDOW_OUT_OF_ENERGY_CLOSE:I = 0x32c8

.field public static final BUTTON_WINDOW_RATE_APP:I = 0xd6d8

.field public static final BUTTON_WINDOW_REMIND_ME:I = 0xdac0

.field public static final BUTTON_WINDOW_SELL_ITEM_NO:I = 0x4a39

.field public static final BUTTON_WINDOW_SELL_ITEM_YES:I = 0x4a38

.field public static final BUTTON_WINDOW_STUFF_CLOSE:I = 0x84d0

.field public static final BUTTON_WINDOW_SURVIVAL_TIP_INFO_CLOSE:I = 0x9088

.field public static final BUTTON_WINDOW_TRANSACTION_CONFIRMATION_CLOSE:I = 0xa028

.field public static final BUTTON_WINDOW_WITHERED_CLEAR_OUT:I = 0xc350

.field public static final BUTTON_WINDOW_WITHERED_REVIVE:I = 0xc351

.field public static final FONTS_IDS:[I

.field public static final IMAGES_IDS:[I

.field public static final STATE_DEFAULT:I = 0x0

.field public static final STATE_DISABLED:I = 0x2

.field public static final STATE_PRESSED:I = 0x1


# instance fields
.field public buttonX:I

.field public buttonY:I

.field private hasInheritedClipingX:Z

.field private hasInheritedClipingY:Z

.field private mBackground:Lcom/dchoc/hud/HUDImage;

.field private mClipping:Z

.field private mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

.field private mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

.field private mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

.field private mCurrentStyle:I

.field private mDefaultFontId:I

.field private mForcedPosition:I

.field private mIcon:Lcom/dchoc/hud/HUDImage;

.field private mLabel:Lcom/dchoc/hud/HUDAutoTextField;

.field private mState:I

.field private mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/16 v3, 0x8

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "STATE_DEFAULT"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "STATE_PRESSED"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "STATE_DISABLED"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/hud/HUDButton;->BUTTON_STATES:[Ljava/lang/String;

    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/hud/HUDButton;->FONTS_IDS:[I

    new-array v0, v3, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dchoc/hud/HUDButton;->IMAGES_IDS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x1
        0x1
        0x1
        0x1
        0x0
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x12acd
        0x12aba
        0x13a90
        0x10491
        0x10532
        0x12912
        0x139e1
        0x13db6
    .end array-data
.end method

.method public constructor <init>(IIII)V
    .locals 7

    const/16 v1, 0x14

    const/4 v2, 0x0

    const/4 v6, -0x1

    invoke-direct {p0, v2, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    iput v6, p0, Lcom/dchoc/hud/HUDButton;->mCurrentStyle:I

    iput v6, p0, Lcom/dchoc/hud/HUDButton;->mForcedPosition:I

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    iput v0, p0, Lcom/dchoc/hud/HUDButton;->buttonX:I

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_1

    :goto_1
    iput v1, p0, Lcom/dchoc/hud/HUDButton;->buttonY:I

    invoke-static {p4}, Lcom/dchoc/hud/HUDButton;->getFontId(I)I

    move-result v4

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDButton;->init(IIIIIB)V

    return-void

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public constructor <init>(IIIIB)V
    .locals 7

    const/16 v1, 0x14

    const/4 v0, -0x1

    const/4 v2, 0x0

    invoke-direct {p0, v2, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    iput v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentStyle:I

    iput v0, p0, Lcom/dchoc/hud/HUDButton;->mForcedPosition:I

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_0

    move v0, v1

    :goto_0
    iput v0, p0, Lcom/dchoc/hud/HUDButton;->buttonX:I

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_1

    :goto_1
    iput v1, p0, Lcom/dchoc/hud/HUDButton;->buttonY:I

    invoke-static {p4}, Lcom/dchoc/hud/HUDButton;->getFontId(I)I

    move-result v4

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDButton;->init(IIIIIB)V

    return-void

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v1, v2

    goto :goto_1
.end method

.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;I)V
    .locals 7

    const/16 v1, 0x14

    const/4 v6, -0x1

    const/4 v3, 0x0

    invoke-direct {p0, v3, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    iput v6, p0, Lcom/dchoc/hud/HUDButton;->mCurrentStyle:I

    iput v6, p0, Lcom/dchoc/hud/HUDButton;->mForcedPosition:I

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    iput v0, p0, Lcom/dchoc/hud/HUDButton;->buttonX:I

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_2

    :goto_1
    iput v1, p0, Lcom/dchoc/hud/HUDButton;->buttonY:I

    if-eqz p2, :cond_3

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    :goto_2
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDButton;->FONTS_IDS:[I

    aget v4, v0, p3

    sget-object v0, Lcom/dchoc/hud/HUDButton;->IMAGES_IDS:[I

    aget v5, v0, p3

    move-object v0, p0

    move v1, p1

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDButton;->init(IIIIIB)V

    return-void

    :cond_1
    move v0, v3

    goto :goto_0

    :cond_2
    move v1, v3

    goto :goto_1

    :cond_3
    move v2, v3

    goto :goto_2
.end method

.method private calculatePositions()V
    .locals 8

    const/4 v2, 0x0

    const/4 v7, 0x1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    move v1, v2

    :goto_0
    iget-object v3, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDImage;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v4, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v4, v1

    div-int/lit8 v5, v0, 0x2

    add-int/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v3, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v4, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v4, v1

    add-int/2addr v4, v0

    add-int/2addr v4, v1

    iget-object v5, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    mul-int/lit8 v1, v1, 0x3

    sub-int v1, v6, v1

    sub-int v0, v1, v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    invoke-virtual {v3, v4, v5, v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    :cond_0
    :goto_1
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    const-string v3, " "

    invoke-virtual {v1, v3}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    goto :goto_1

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto :goto_1
.end method

.method private doAction()Z
    .locals 5

    const/4 v3, 0x4

    const/4 v1, 0x1

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :sswitch_0
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    const/16 v2, 0x36b0

    if-ne v0, v2, :cond_1

    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    if-eq v0, v3, :cond_0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_1

    :cond_0
    invoke-static {}, Lcom/dchoc/hud/HUD;->resetState()V

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    const/16 v2, 0x4650

    if-ne v0, v2, :cond_3

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    invoke-static {}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getMode()I

    move-result v2

    if-nez v2, :cond_5

    const-string v2, "Level"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Out Of Cash Skip Clicked"

    invoke-static {v2, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_2
    :goto_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    invoke-static {}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getMode()I

    move-result v2

    if-nez v2, :cond_6

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Out Of Cash Skip Clicked"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "0"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_3
    :goto_2
    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    const/16 v2, 0x32c8

    if-ne v0, v2, :cond_4

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v2, "Level"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Out Of Energy Close Clicked"

    invoke-static {v2, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Out Of Energy Close Clicked"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "0"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Purchase Energy"

    invoke-virtual {v2, v3, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_4
    move v0, v1

    goto/16 :goto_0

    :cond_5
    invoke-static {}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getMode()I

    move-result v2

    if-ne v2, v1, :cond_2

    const-string v2, "Level"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Out Of Coins Skip Clicked"

    invoke-static {v2, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    :cond_6
    invoke-static {}, Lcom/dchoc/windows/WindowOutOfCashCoins;->getMode()I

    move-result v2

    if-ne v2, v1, :cond_3

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Out Of Coins Skip Clicked"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "0"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_2

    :sswitch_1
    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowDailyBonus;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowDailyBonus;->giveRewards()V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    move v0, v1

    goto/16 :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x2329 -> :sswitch_1
        0x32c8 -> :sswitch_0
        0x36b0 -> :sswitch_0
        0x3a98 -> :sswitch_0
        0x4650 -> :sswitch_0
        0x4e20 -> :sswitch_0
        0x61a8 -> :sswitch_0
        0x84d0 -> :sswitch_0
        0x9088 -> :sswitch_0
        0x9470 -> :sswitch_0
        0x9c40 -> :sswitch_0
        0xa028 -> :sswitch_0
        0xcb20 -> :sswitch_0
        0xd2f0 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getFontId(I)I
    .locals 1

    const v0, 0x10532

    if-eq p0, v0, :cond_0

    const v0, 0x10491

    if-eq p0, v0, :cond_0

    const v0, 0x13a90

    if-ne p0, v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private init(IIIIIB)V
    .locals 3

    const/4 v2, 0x0

    iput p1, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    iput p2, p0, Lcom/dchoc/hud/HUDButton;->mPosX:I

    iput p3, p0, Lcom/dchoc/hud/HUDButton;->mPosY:I

    iput p4, p0, Lcom/dchoc/hud/HUDButton;->mDefaultFontId:I

    iput-byte p6, p0, Lcom/dchoc/hud/HUDButton;->mTooltipType:B

    invoke-static {p4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0, p5}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDButton;->mWidth:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDButton;->mHeight:I

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDImage;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v0, v2, v2, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->mDefaultFontId:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setFont(I)V

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDButton;->mClipping:Z

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->calculatePositions()V

    return-void
.end method

.method private setState(I)V
    .locals 3

    const/4 v2, 0x3

    iput p1, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v1, Lcom/dchoc/hud/HUDButton;->FONTS_IDS:[I

    aget v1, v1, v2

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v1, Lcom/dchoc/hud/HUDButton;->FONTS_IDS:[I

    aget v1, v1, v2

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    if-ne v0, v1, :cond_1

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDButton;->FONTS_IDS:[I

    const/4 v1, 0x5

    aget v0, v0, v1

    invoke-static {v0}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mDefaultFontId:I

    invoke-static {v0}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    goto :goto_0
.end method

.method private updatePositionWithTarget()V
    .locals 9

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-byte v1, p0, Lcom/dchoc/hud/HUDButton;->mPositionType:B

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getHeight()I

    move-result v3

    iget v8, p0, Lcom/dchoc/hud/HUDButton;->mForcedPosition:I

    move v5, v4

    move v6, v4

    move v7, v4

    invoke-static/range {v0 .. v8}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIZZI)[I

    move-result-object v0

    aget v1, v0, v4

    iput v1, p0, Lcom/dchoc/hud/HUDButton;->mPosX:I

    const/4 v1, 0x1

    aget v1, v0, v1

    iput v1, p0, Lcom/dchoc/hud/HUDButton;->mPosY:I

    const/4 v1, 0x2

    aget v0, v0, v1

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/hud/HUDButton;->mPositionType:B

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public changeStyle(I)V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mCurrentStyle:I

    if-eq p1, v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDButton;->IMAGES_IDS:[I

    aget v0, v0, p1

    invoke-static {v0}, Lcom/dchoc/hud/HUDButton;->getFontId(I)I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCurrentFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setFont(I)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    sget-object v1, Lcom/dchoc/hud/HUDButton;->IMAGES_IDS:[I

    aget v1, v1, p1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions1:Lcom/dchoc/spriteobject/CollisionBox;

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDButton;->mWidth:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDButton;->mHeight:I

    iput p1, p0, Lcom/dchoc/hud/HUDButton;->mCurrentStyle:I

    :cond_0
    return-void
.end method

.method public disable()V
    .locals 1

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    return-void
.end method

.method public draw()V
    .locals 5

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->mIsVisible:Z

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->mClipping:Z

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingX:Z

    if-nez v1, :cond_7

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingY:Z

    if-nez v1, :cond_7

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-static {v0, v0, v1, v2}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_2
    :goto_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->getFrameCount()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-le v1, v2, :cond_a

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    iget v2, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    :goto_2
    iget v1, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->getFrameCount()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-gt v1, v2, :cond_3

    const/4 v0, 0x1

    :cond_3
    if-eqz v0, :cond_4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_4
    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->draw()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDImage;->draw()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    const v2, 0xff00ff

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->drawDebug(I)V

    :cond_5
    if-eqz v0, :cond_6

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_6
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    const/high16 v0, 0xff0000

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getX()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto/16 :goto_0

    :cond_7
    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingX:Z

    if-eqz v1, :cond_8

    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingY:Z

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v4

    invoke-static {v1, v2, v3, v4}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_1

    :cond_8
    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingX:Z

    if-eqz v1, :cond_9

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_1

    :cond_9
    iget-boolean v1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingY:Z

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_1

    :cond_a
    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    goto/16 :goto_2
.end method

.method public enable()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    return-void
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v0

    return v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    return v0
.end method

.method public getString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->getText()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v0

    return v0
.end method

.method public isDisabled()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInside(II)Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getX()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->buttonX:I

    sub-int/2addr v0, v1

    if-lt p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getX()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->buttonX:I

    add-int/2addr v0, v1

    if-gt p1, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->buttonY:I

    sub-int/2addr v0, v1

    if-lt p2, v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mCollisions0:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->buttonY:I

    add-int/2addr v0, v1

    if-gt p2, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPressed()Z
    .locals 2

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->updatePositionWithTarget()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->logicUpdate(I)V

    :cond_1
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 5

    const/4 v4, 0x0

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDButton;->isInside(II)Z

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/dchoc/hud/HUDButton;->isInside(II)Z

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v2

    packed-switch v2, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-nez v0, :cond_0

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    const v1, 0x9858

    if-eq v0, v1, :cond_2

    const v0, 0x7f040026

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :cond_2
    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_2
    if-eqz v0, :cond_5

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-ne v0, v3, :cond_0

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->doAction()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mParent:Lcom/dchoc/hud/HUDObject;

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->mId:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->trackEvent()V

    :cond_4
    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :cond_5
    if-eqz v1, :cond_0

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_3
    if-eqz v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-ne v1, v3, :cond_6

    if-nez v0, :cond_6

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    :cond_6
    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_4
    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDButton;->createTooltip(Lcom/dchoc/hud/HUDImage;)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_3
        :pswitch_2
        :pswitch_2
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public removeIcon()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    return-void
.end method

.method public resetState()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDButton;->setState(I)V

    return-void
.end method

.method public setClipping(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDButton;->mClipping:Z

    return-void
.end method

.method public setEnabled(Z)V
    .locals 2

    if-eqz p1, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->enable()V

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-nez p1, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDButton;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButton;->disable()V

    goto :goto_0
.end method

.method public setForcedPosition(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDButton;->mForcedPosition:I

    return-void
.end method

.method public setIcon(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mIcon:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->calculatePositions()V

    return-void
.end method

.method public setInheritedClipping(ZZ)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingX:Z

    iput-boolean p2, p0, Lcom/dchoc/hud/HUDButton;->hasInheritedClipingY:Z

    return-void
.end method

.method public setTargetObject(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eq p1, v0, :cond_0

    iput-object p1, p0, Lcom/dchoc/hud/HUDButton;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz p1, :cond_0

    const/4 v0, -0x1

    iput-byte v0, p0, Lcom/dchoc/hud/HUDButton;->mPositionType:B

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->updatePositionWithTarget()V

    :cond_0
    return-void
.end method

.method public setText(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->getFont()Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->calculatePositions()V

    :cond_0
    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDButton;->mLabel:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextField;->getFont()Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButton;->calculatePositions()V

    :cond_0
    return-void
.end method

.method public setTooltipId(B)V
    .locals 0

    iput-byte p1, p0, Lcom/dchoc/hud/HUDButton;->mTooltipType:B

    return-void
.end method

.method public setTrackingEvent(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    invoke-direct {v0, p1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButton;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    return-void
.end method
