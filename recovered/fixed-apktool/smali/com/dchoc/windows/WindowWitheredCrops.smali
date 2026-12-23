.class public Lcom/dchoc/windows/WindowWitheredCrops;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final COLLISION_ID_BUTTON_CLEAR_OUT:I = 0x2

.field private static final COLLISION_ID_BUTTON_REVIVE:I = 0x3

.field private static final COLLISION_ID_DESCRIPTION_1:I = 0x5

.field private static final COLLISION_ID_DESCRIPTION_2:I = 0x8

.field private static final COLLISION_ID_ICON_REVIVE:I = 0x6

.field private static final COLLISION_ID_LINE:I = 0x7

.field private static final COLLISION_ID_RECTANGLE:I = 0x1

.field private static final COLLISION_ID_TITLE:I = 0x4

.field private static mButtonClearOut:Lcom/dchoc/hud/HUDButton;

.field private static mButtonRevive:Lcom/dchoc/hud/HUDButton;

.field private static mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mDescription2:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mItem:Lcom/dchoc/idead/items/FarmingItem;

.field private static mObject:Lcom/dchoc/idead/objects/FarmingObject;

.field private static mParams:[Ljava/lang/String;

.field private static mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

.field private static mReviveIcon:Lcom/dchoc/hud/HUDImage;

.field private static mTextDescription2:Ljava/lang/String;

.field private static mTextRevive:Ljava/lang/String;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mParams:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 8

    const/4 v7, 0x5

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13b3b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowWitheredCrops;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowWitheredCrops;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowWitheredCrops;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x802

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowWitheredCrops;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x803

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowWitheredCrops;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription2:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13bf1

    const/4 v2, 0x6

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowWitheredCrops;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;-><init>(ILcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mReviveIcon:Lcom/dchoc/hud/HUDImage;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mReviveIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDImage;->setCenterType(B)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0xc350

    iget-object v2, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonClearOut:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonClearOut:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xa25

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0xc351

    iget-object v2, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonRevive:Lcom/dchoc/hud/HUDButton;

    const/16 v0, 0xa24

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mTextDescription2:Ljava/lang/String;

    const/16 v0, 0xa26

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mTextRevive:Ljava/lang/String;

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mReviveIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonClearOut:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonRevive:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 6

    const/16 v5, 0x8f3

    const/16 v4, 0x50

    const/16 v3, 0xb

    const/4 v2, 0x1

    iget v0, p0, Lcom/dchoc/windows/WindowWitheredCrops;->mState:I

    if-nez v0, :cond_0

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mObject:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setHarvested(Z)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :pswitch_1
    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getRevivePriceCoins()I

    move-result v0

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FarmingItem;->getReviveCurrency()I

    move-result v1

    packed-switch v1, :pswitch_data_1

    :pswitch_2
    goto :goto_0

    :pswitch_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v1

    if-lt v1, v0, :cond_2

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mObject:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setRevived(Z)V

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCash(I)V

    invoke-static {v5, v4, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Withered Revive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/FarmingItem;->getTitle()I

    move-result v3

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Cash"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Spend Cash"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Cash"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto/16 :goto_0

    :pswitch_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v1

    if-lt v1, v0, :cond_1

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mObject:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/objects/FarmingObject;->setRevived(Z)V

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCoins(I)V

    invoke-static {v5, v4, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Withered Revive "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v3}, Lcom/dchoc/idead/items/FarmingItem;->getTitle()I

    move-result v3

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Coins"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Spend Coins"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto/16 :goto_0

    :cond_1
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowOutOfCashCoins;

    invoke-virtual {v0, v2}, Lcom/dchoc/windows/WindowOutOfCashCoins;->setMode(I)V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowOutOfCashCoins;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->setMode(I)V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0xc350
        :pswitch_0
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7
        :pswitch_3
        :pswitch_2
        :pswitch_4
    .end packed-switch
.end method

.method public setTarget(Lcom/dchoc/idead/objects/FarmingObject;)V
    .locals 5

    const/4 v4, 0x0

    sput-object p1, Lcom/dchoc/windows/WindowWitheredCrops;->mObject:Lcom/dchoc/idead/objects/FarmingObject;

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    sput-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mParams:[Ljava/lang/String;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FarmingItem;->getTitle()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mDescription2:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mTextDescription2:Ljava/lang/String;

    sget-object v2, Lcom/dchoc/windows/WindowWitheredCrops;->mParams:[Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0xa24

    const/4 v3, 0x4

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;ILcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mParams:[Ljava/lang/String;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FarmingItem;->getRevivePriceCoins()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v4

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonRevive:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/windows/WindowWitheredCrops;->mTextRevive:Ljava/lang/String;

    sget-object v2, Lcom/dchoc/windows/WindowWitheredCrops;->mParams:[Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mItem:Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getReviveCurrency()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonRevive:Lcom/dchoc/hud/HUDButton;

    const v1, 0x1049f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/windows/WindowWitheredCrops;->mButtonRevive:Lcom/dchoc/hud/HUDButton;

    const v1, 0x104a3

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x7
        :pswitch_2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method
