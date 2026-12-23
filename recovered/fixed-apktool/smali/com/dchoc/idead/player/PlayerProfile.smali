.class public Lcom/dchoc/idead/player/PlayerProfile;
.super Ljava/lang/Object;


# static fields
.field public static final CURRENCY_CASH:I = 0x7

.field public static final CURRENCY_COINS:I = 0x9

.field public static final CURRENCY_ENERGY:I = 0x6b

.field public static final CURRENCY_FOOD:I = 0xd

.field public static final CURRENCY_INVALID:I = -0x1

.field public static final CURRENCY_STONE:I = 0xb

.field public static final CURRENCY_XP:I = 0x82f

.field private static final EVENT_SPEND_FOOD:I = 0x2

.field private static final EVENT_SPEND_GC:I = 0x1

.field private static final EVENT_SPEND_PC:I = 0x0

.field public static final INITIAL_NEIGHBORS_CAPACITY:I = 0x8

.field public static final INITIAL_PLAYER_NAME:Ljava/lang/String; = "Player"

.field public static final INITIAL_PLAYER_NAME_NEW:Ljava/lang/String; = "Neighbor"

.field public static final RMS_PROFILE:Ljava/lang/String; = "RMS_PROFILE"

.field public static final RMS_PROFILE_BACKUP_V1:Ljava/lang/String; = "RMS_PROFILE_BKUP_V1"

.field public static final RMS_PROFILE_BACKUP_V2:Ljava/lang/String; = "RMS_PROFILE_BKUP_V2"

.field public static final RMS_PROFILE_BACKUP_V3:Ljava/lang/String; = "RMS_PROFILE_BKUP_V3"

.field public static final RMS_PROFILE_DBG_BACKUP:Ljava/lang/String; = "RMS_PROFILE_DBG_BACKUP"

.field private static mLevelUpEvent:Lcom/dchoc/idead/tracking/LevelUpEvent;

.field private static smAcceptedNeighbors:Ljava/util/Vector;

.field private static smCash:I

.field private static smCoins:I

.field private static smConsumeEvent:Lcom/dchoc/idead/tracking/ConsumeEvent;

.field private static smDailyRewards:Lcom/dchoc/idead/player/DailyRewards;

.field private static smEnergy:I

.field private static smEnergyChargeTimestamp:J

.field private static smEnergyMax:I

.field private static smFood:I

.field private static smFriendCode:Ljava/lang/String;

.field private static smHireCountdown:J

.field private static smHiresLeft:I

.field private static smHiresMax:I

.field private static smInitialized:Z

.field public static smInventory:Lcom/dchoc/idead/player/Inventory;

.field private static smProfile:Lcom/dchoc/idead/player/Profile;

.field private static smScore:I

.field private static smSessionCount:I

.field private static smSlotEvents:[Lcom/dchoc/idead/tracking/SpendEvent;

.field private static smStone:I

.field private static smVisitingRewards:Lcom/dchoc/idead/player/VisitingRewards;

.field private static smXp:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/idead/player/PlayerProfile;->smInitialized:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static acceptNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 3

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static addAvatar(IZ)V
    .locals 9

    const/16 v2, 0xf

    const/16 v0, 0x781

    const/4 v3, 0x1

    invoke-static {p0}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    if-nez v1, :cond_6

    if-ne p0, v2, :cond_3

    new-instance v1, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-direct {v1, v0, p0}, Lcom/dchoc/idead/player/AvatarDescription;-><init>(II)V

    move-object v0, v1

    :goto_0
    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->loadDefaultAvatarItems(Lcom/dchoc/idead/player/AvatarDescription;)V

    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/Profile;->addAvatar(Lcom/dchoc/idead/player/AvatarDescription;)V

    move-object v7, v0

    :goto_1
    if-eqz p1, :cond_2

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->isAtNeigborsPlace()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v8

    invoke-virtual {v8, v7}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer(Lcom/dchoc/idead/player/AvatarDescription;)Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-nez v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getX()F

    move-result v0

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->getY()F

    move-result v1

    invoke-virtual {v8, v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAt(FF)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    const/4 v1, 0x2

    const/16 v2, 0x32

    move v4, v3

    move v5, v3

    move v6, v3

    invoke-static/range {v0 .. v6}, Lcom/dchoc/idead/isometric/IsometricUtils;->getTileAsSpiralSearch(Lcom/dchoc/idead/isometric/IsometricTile;IIIIZZ)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    invoke-virtual {v8}, Lcom/dchoc/idead/isometric/IsometricScene;->getTileAtCenterOfScreen()Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getX()F

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricTile;->getY()F

    move-result v0

    const/4 v2, 0x0

    invoke-virtual {v8, v7, v1, v0, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->createPlayer(Lcom/dchoc/idead/player/AvatarDescription;FFZ)Lcom/dchoc/idead/characters/PlayerCharacter;

    :cond_2
    return-void

    :cond_3
    const/16 v1, 0x29

    if-ne p0, v1, :cond_5

    invoke-static {v2}, Lcom/dchoc/idead/player/PlayerProfile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v1

    if-ne v1, v0, :cond_4

    const/16 v0, 0x782

    :cond_4
    new-instance v1, Lcom/dchoc/idead/player/AvatarDescription;

    invoke-direct {v1, v0, p0}, Lcom/dchoc/idead/player/AvatarDescription;-><init>(II)V

    move-object v0, v1

    goto :goto_0

    :cond_5
    new-instance v0, Lcom/dchoc/idead/player/AvatarDescription;

    const/16 v1, 0x2b

    invoke-direct {v0, v1, p0}, Lcom/dchoc/idead/player/AvatarDescription;-><init>(II)V

    goto :goto_0

    :cond_6
    move-object v7, v1

    goto :goto_1
.end method

.method public static addCash(I)V
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    return-void
.end method

.method public static addCoins(I)V
    .locals 2

    const/16 v1, 0x9bb

    const/16 v0, 0x9

    invoke-static {v1, v0, p0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v1, v0, p0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    return-void
.end method

.method public static addDailyReward(I)V
    .locals 5

    if-ltz p0, :cond_0

    const/4 v0, 0x5

    if-ge p0, v0, :cond_0

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    aput p0, v0, v1

    new-instance v1, Lcom/dchoc/idead/events/TimedEvent;

    const/16 v2, 0x7d0

    const/16 v3, 0x2e

    const/4 v4, 0x0

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v1}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    :cond_0
    return-void
.end method

.method public static addEnergy(IZ)V
    .locals 2

    if-gez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    if-nez p1, :cond_0

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    goto :goto_0
.end method

.method public static addFood(I)V
    .locals 2

    const/16 v1, 0x9bb

    const/16 v0, 0xd

    invoke-static {v1, v0, p0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v1, v0, p0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    return-void
.end method

.method public static addInAppPurchaseCash(I)V
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/player/PlayerProfile;->smInitialized:Z

    if-nez v0, :cond_0

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    :goto_0
    return-void

    :cond_0
    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->save()Lcom/dchoc/toolkit/DChocByteArray;

    goto :goto_0
.end method

.method public static addInAppPurchaseCoins(I)V
    .locals 3

    sget-boolean v0, Lcom/dchoc/idead/player/PlayerProfile;->smInitialized:Z

    if-nez v0, :cond_0

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    :goto_0
    return-void

    :cond_0
    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "addInAppPurchaseCoins : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->save()Lcom/dchoc/toolkit/DChocByteArray;

    goto :goto_0
.end method

.method public static addNeighbrAction(Lcom/dchoc/idead/items/Item;I)V
    .locals 4

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v1

    const/16 v2, 0x9d2

    if-eq v1, v2, :cond_0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getAction()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dchoc/AlljoynBridge;->hostSetChannelName(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/AlljoynBridge;->hostAdvertiseChannel()V

    new-instance v1, Lcom/dchoc/idead/servlets/AddNeighborActions;

    invoke-direct {v1, v0, p0, p1}, Lcom/dchoc/idead/servlets/AddNeighborActions;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/Item;I)V

    invoke-virtual {v1}, Lcom/dchoc/idead/servlets/AddNeighborActions;->execute()V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->killConnection()V

    goto :goto_0
.end method

.method public static addReward(III)Z
    .locals 4

    const/4 v2, 0x1

    const/4 v0, 0x0

    if-gtz p2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const/16 v1, 0x9

    if-ne p0, v1, :cond_2

    invoke-static {p2}, Lcom/dchoc/idead/player/PlayerProfile;->addCoins(I)V

    :goto_1
    move v0, v2

    goto :goto_0

    :cond_2
    const/4 v1, 0x7

    if-ne p0, v1, :cond_3

    invoke-static {p2}, Lcom/dchoc/idead/player/PlayerProfile;->addCash(I)V

    goto :goto_1

    :cond_3
    const/16 v1, 0x82f

    if-ne p0, v1, :cond_4

    invoke-static {p2}, Lcom/dchoc/idead/player/PlayerProfile;->addXp(I)V

    goto :goto_1

    :cond_4
    const/16 v1, 0x6b

    if-ne p0, v1, :cond_5

    invoke-static {p2, v2}, Lcom/dchoc/idead/player/PlayerProfile;->addEnergy(IZ)V

    goto :goto_1

    :cond_5
    const/16 v1, 0xd

    if-ne p0, v1, :cond_6

    invoke-static {p2}, Lcom/dchoc/idead/player/PlayerProfile;->addFood(I)V

    goto :goto_1

    :cond_6
    const/4 v1, -0x1

    if-eq p1, v1, :cond_8

    invoke-static {p0, p1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    :goto_2
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x773

    if-ne v0, v3, :cond_7

    move-object v0, v1

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getMaxAmmo()I

    move-result v0

    mul-int/2addr p2, v0

    :cond_7
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    invoke-virtual {v0, v1, p2}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    goto :goto_1

    :cond_8
    invoke-static {p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    goto :goto_2
.end method

.method public static addScore(I)V
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    return-void
.end method

.method public static addStone(I)V
    .locals 2

    const/16 v1, 0x9bb

    const/16 v0, 0xb

    invoke-static {v1, v0, p0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v1, v0, p0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    return-void
.end method

.method public static addVisitingRewards(Lcom/dchoc/idead/player/VisitingRewards;)V
    .locals 4

    const/4 v2, -0x1

    const/16 v0, 0x82f

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getXpReward()I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/dchoc/idead/player/PlayerProfile;->addReward(III)Z

    const/16 v0, 0x9

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getCoinReward()I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/dchoc/idead/player/PlayerProfile;->addReward(III)Z

    const/16 v0, 0x6b

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getEnergyReward()I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/dchoc/idead/player/PlayerProfile;->addReward(III)Z

    const/16 v0, 0x30

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getDuctTapeReward()I

    move-result v1

    invoke-static {v0, v2, v1}, Lcom/dchoc/idead/player/PlayerProfile;->addReward(III)Z

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getCoinReward()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Visit Rewards - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getCoinReward()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Coins"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    const-string v1, "Earn Coins"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Coins"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getCoinReward()I

    move-result v3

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

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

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

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getEnergyReward()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Visit Rewards - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getEnergyReward()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Energy"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    const-string v1, "Earn Energy"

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

    invoke-virtual {p0}, Lcom/dchoc/idead/player/VisitingRewards;->getEnergyReward()I

    move-result v3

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

    goto/16 :goto_0
.end method

.method public static addXp(I)V
    .locals 6

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    add-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->getNextLevel(I)Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v1

    if-eqz v1, :cond_2

    sget v2, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getXpLimit()I

    move-result v3

    if-lt v2, v3, :cond_2

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getLevel()I

    move-result v2

    invoke-static {v2}, Lcom/dchoc/idead/player/PlayerProfile;->setLevel(I)V

    const/4 v2, 0x1

    new-array v2, v2, [I

    const/4 v3, 0x0

    aput v0, v2, v3

    new-instance v0, Lcom/dchoc/idead/events/TimedEvent;

    const/16 v3, 0x3e8

    const/16 v4, 0x2d

    const/4 v5, 0x0

    invoke-direct {v0, v3, v4, v2, v5}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v0}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCoins()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addCoins(I)V

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCash()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addCash(I)V

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCash()I

    move-result v0

    if-lez v0, :cond_0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level Up Cash Reward - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCash()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    sget-object v4, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Cash"

    invoke-static {v2, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Cash"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCash()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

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

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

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

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_0
    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCoins()I

    move-result v0

    if-lez v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level Up Coins Reward - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCoins()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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

    sget-object v4, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Coins"

    invoke-static {v2, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v0, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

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

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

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

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_1
    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    invoke-virtual {v1}, Lcom/dchoc/idead/tuner/LevelDefinition;->getMaxEnergyIncrease()I

    move-result v1

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->setFullEnergy()V

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->mLevelUpEvent:Lcom/dchoc/idead/tracking/LevelUpEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/LevelUpEvent;->trackEvent()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Level Reached"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Level Up"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->LEVEL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->LEVEL_UP:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_2
    return-void
.end method

.method public static buyItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;
    .locals 8

    const/4 v0, 0x0

    const/4 v2, -0x1

    const/16 v7, 0x9d6

    const/4 v1, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v3

    if-gtz v3, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-static {p0, p1, v1}, Lcom/dchoc/idead/player/PlayerProfile;->canBuy(Lcom/dchoc/idead/items/Item;IZ)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v3

    mul-int/2addr v3, p1

    const/16 v4, 0x9

    if-ne v0, v4, :cond_4

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->removeCoins(I)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Buy "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v5

    invoke-static {v5}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Coins"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Spend Coins"

    invoke-static {v4, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v5, "Coins"

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_2
    :goto_1
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    :goto_2
    :pswitch_0
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v3

    invoke-static {v7, v3, p1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {v7, v0, p1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v0

    invoke-static {v7, v0, p1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v0

    const/16 v3, 0x773

    if-ne v0, v3, :cond_6

    move-object v0, p0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getMaxAmmo()I

    move-result v0

    :goto_3
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v3

    packed-switch v3, :pswitch_data_1

    :pswitch_1
    move v1, v2

    :goto_4
    :pswitch_2
    if-eq v1, v2, :cond_3

    sget-object v2, Lcom/dchoc/idead/player/PlayerProfile;->smSlotEvents:[Lcom/dchoc/idead/tracking/SpendEvent;

    aget-object v1, v2, v1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v4

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/dchoc/idead/tracking/SpendEvent;->trackSpend(IIII)V

    :cond_3
    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    mul-int/2addr v0, p1

    invoke-virtual {v1, p0, v0}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    goto/16 :goto_0

    :cond_4
    const/4 v4, 0x7

    if-ne v0, v4, :cond_5

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->removeCash(I)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Buy "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v5

    invoke-static {v5}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Cash"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Spend Cash"

    invoke-static {v4, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v5, "Cash"

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_5
    const/16 v4, 0xd

    if-ne v0, v4, :cond_2

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->removeFood(I)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Buy "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v5

    invoke-static {v5}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Food"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Spend Food"

    invoke-static {v4, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v5, "Food"

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    const-string v5, "Spend Food"

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :pswitch_3
    const/16 v0, 0x195

    goto/16 :goto_2

    :pswitch_4
    const/4 v1, 0x0

    goto/16 :goto_4

    :pswitch_5
    const/4 v1, 0x2

    goto/16 :goto_4

    :cond_6
    move v0, v1

    goto/16 :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x791
        :pswitch_3
        :pswitch_0
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7
        :pswitch_4
        :pswitch_4
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method public static canBuy(Lcom/dchoc/idead/items/Item;IZ)Z
    .locals 7

    const/16 v6, 0xb

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    if-gtz v0, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getCurrency()I

    move-result v4

    invoke-virtual {p0}, Lcom/dchoc/idead/items/Item;->getPrice()I

    move-result v0

    mul-int/2addr v0, p1

    sparse-switch v4, :sswitch_data_0

    move v3, v2

    :goto_1
    if-eqz p2, :cond_2

    if-nez v3, :cond_2

    const/16 v0, 0xd

    if-eq v4, v0, :cond_2

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v6}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowOutOfCashCoins;

    const/16 v5, 0x9

    if-ne v4, v5, :cond_6

    :goto_2
    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->setMode(I)V

    invoke-static {v6}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :cond_2
    move v2, v3

    goto :goto_0

    :sswitch_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v3

    if-lt v3, v0, :cond_3

    move v0, v1

    :goto_3
    move v3, v0

    goto :goto_1

    :cond_3
    move v0, v2

    goto :goto_3

    :sswitch_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v3

    if-lt v3, v0, :cond_4

    move v0, v1

    :goto_4
    move v3, v0

    goto :goto_1

    :cond_4
    move v0, v2

    goto :goto_4

    :sswitch_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v3

    if-lt v3, v0, :cond_5

    move v0, v1

    :goto_5
    move v3, v0

    goto :goto_1

    :cond_5
    move v0, v2

    goto :goto_5

    :cond_6
    move v1, v2

    goto :goto_2

    :sswitch_data_0
    .sparse-switch
        0x7 -> :sswitch_1
        0x9 -> :sswitch_0
        0xd -> :sswitch_2
    .end sparse-switch
.end method

.method public static changeWeapon(Lcom/dchoc/idead/player/InventoryItem;)V
    .locals 2

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/player/InventoryItem;->isUsable()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/Profile;->setActiveWeapon(Lcom/dchoc/idead/items/WeaponItem;)V

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    goto :goto_0
.end method

.method public static getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    return-object v0
.end method

.method public static getAmountOfNeighbors()I
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_0
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    goto :goto_0
.end method

.method public static getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Profile;->getAvatar(I)Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    return-object v0
.end method

.method public static getAvatars()Ljava/util/Vector;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getAvatars()Ljava/util/Vector;

    move-result-object v0

    return-object v0
.end method

.method public static getCash()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    return v0
.end method

.method public static getCoins()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    return v0
.end method

.method public static getCurrentAmmo()I
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getCurrentLevel()Lcom/dchoc/idead/tuner/LevelDefinition;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->getLevel(I)Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v0

    return-object v0
.end method

.method public static getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;
    .locals 2

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getDailyRewards()Lcom/dchoc/idead/player/DailyRewards;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smDailyRewards:Lcom/dchoc/idead/player/DailyRewards;

    return-object v0
.end method

.method public static getEnergy()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    return v0
.end method

.method public static getEnergyChargeTime(Z)I
    .locals 2

    sget-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    invoke-static {v0, v1}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v0

    long-to-int v0, v0

    rsub-int v1, v0, 0x7530

    if-eqz p0, :cond_0

    const/16 v0, 0x3e8

    :goto_0
    div-int v0, v1, v0

    return v0

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static getEnergyMax()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    return v0
.end method

.method public static getFood()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    return v0
.end method

.method public static getFriendCode()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smFriendCode:Ljava/lang/String;

    return-object v0
.end method

.method public static getFullEnergyChargeTime()J
    .locals 2

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sub-int/2addr v0, v1

    if-lez v0, :cond_0

    add-int/lit8 v0, v0, -0x1

    mul-int/lit16 v0, v0, 0x7530

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergyChargeTime(Z)I

    move-result v1

    add-int/2addr v0, v1

    int-to-long v0, v0

    :goto_0
    return-wide v0

    :cond_0
    const-wide/16 v0, 0x0

    goto :goto_0
.end method

.method public static getHireCountdownLeft()J
    .locals 4

    const-wide/16 v0, 0x0

    sget-wide v2, Lcom/dchoc/idead/player/PlayerProfile;->smHireCountdown:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_0

    :goto_0
    return-wide v0

    :cond_0
    sget-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smHireCountdown:J

    invoke-static {v0, v1}, Lcom/dchoc/idead/Timing;->getCoundownLeft(J)J

    move-result-wide v0

    goto :goto_0
.end method

.method public static getHiresLeft()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smHiresLeft:I

    return v0
.end method

.method public static getHiresMax()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smHiresMax:I

    return v0
.end method

.method public static getInventory()Lcom/dchoc/idead/player/Inventory;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    return-object v0
.end method

.method public static getLevel()I
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v0

    return v0
.end method

.method public static getProfile()Lcom/dchoc/idead/player/Profile;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    return-object v0
.end method

.method public static getRewardIcon(II)Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    const/4 v1, 0x0

    const/16 v0, 0x9

    if-ne p0, v0, :cond_0

    const v0, 0x1039d

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    :goto_0
    return-object v0

    :cond_0
    const/16 v0, 0xd

    if-ne p0, v0, :cond_1

    const v0, 0x103ab

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getScore()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    return v0
.end method

.method public static getSessionCount()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smSessionCount:I

    return v0
.end method

.method public static getStone()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    return v0
.end method

.method public static getVisitingRewards()Lcom/dchoc/idead/player/VisitingRewards;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smVisitingRewards:Lcom/dchoc/idead/player/VisitingRewards;

    return-object v0
.end method

.method public static getXp()I
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    return v0
.end method

.method public static getXpForLevelUp()I
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXpLimit()I

    move-result v0

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public static getXpLimit()I
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->getNextLevel(I)Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getXpLimit()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getXpLimitForPreviousLevel()I
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getLevel()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/tuner/Tuner;->getLevel(I)Lcom/dchoc/idead/tuner/LevelDefinition;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/tuner/LevelDefinition;->getXpLimit()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static hasFullEnergy()Z
    .locals 2

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static hasName()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static init()V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v1, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/idead/player/Profile;

    const-string v3, "Neighbor"

    invoke-direct {v0, v3, v2}, Lcom/dchoc/idead/player/Profile;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v3

    sput-wide v3, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    new-instance v0, Lcom/dchoc/idead/player/Inventory;

    invoke-direct {v0}, Lcom/dchoc/idead/player/Inventory;-><init>()V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    new-instance v0, Lcom/dchoc/idead/player/DailyRewards;

    invoke-direct {v0}, Lcom/dchoc/idead/player/DailyRewards;-><init>()V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smDailyRewards:Lcom/dchoc/idead/player/DailyRewards;

    new-instance v0, Lcom/dchoc/idead/player/VisitingRewards;

    invoke-direct {v0}, Lcom/dchoc/idead/player/VisitingRewards;-><init>()V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smVisitingRewards:Lcom/dchoc/idead/player/VisitingRewards;

    new-instance v0, Ljava/util/Vector;

    const/16 v3, 0x8

    invoke-direct {v0, v3}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    sput v2, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    sput v2, Lcom/dchoc/idead/player/PlayerProfile;->smHiresLeft:I

    sput v2, Lcom/dchoc/idead/player/PlayerProfile;->smHiresMax:I

    const-wide/16 v3, 0x0

    sput-wide v3, Lcom/dchoc/idead/player/PlayerProfile;->smHireCountdown:J

    new-instance v0, Lcom/dchoc/idead/tracking/LevelUpEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/LevelUpEvent;-><init>()V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->mLevelUpEvent:Lcom/dchoc/idead/tracking/LevelUpEvent;

    const-string v0, "RMS_PROFILE"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    if-nez v3, :cond_1

    move v0, v1

    :goto_0
    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->loadDefaults(Z)V

    if-eqz v3, :cond_0

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    :cond_0
    new-array v0, v6, [Lcom/dchoc/idead/tracking/SpendEvent;

    new-instance v3, Lcom/dchoc/idead/tracking/SpendEvent;

    invoke-direct {v3, v6}, Lcom/dchoc/idead/tracking/SpendEvent;-><init>(I)V

    aput-object v3, v0, v2

    new-instance v2, Lcom/dchoc/idead/tracking/SpendEvent;

    invoke-direct {v2, v5}, Lcom/dchoc/idead/tracking/SpendEvent;-><init>(I)V

    aput-object v2, v0, v1

    new-instance v2, Lcom/dchoc/idead/tracking/SpendEvent;

    const/16 v3, 0x10

    invoke-direct {v2, v3}, Lcom/dchoc/idead/tracking/SpendEvent;-><init>(I)V

    aput-object v2, v0, v5

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smSlotEvents:[Lcom/dchoc/idead/tracking/SpendEvent;

    new-instance v0, Lcom/dchoc/idead/tracking/ConsumeEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/ConsumeEvent;-><init>()V

    sput-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smConsumeEvent:Lcom/dchoc/idead/tracking/ConsumeEvent;

    sput-boolean v1, Lcom/dchoc/idead/player/PlayerProfile;->smInitialized:Z

    return-void

    :cond_1
    move v0, v2

    goto :goto_0
.end method

.method public static isInitialized()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/player/PlayerProfile;->smInitialized:Z

    return v0
.end method

.method public static isNeighborAccepted(Lcom/dchoc/idead/player/NeighborProfile;)Z
    .locals 4

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static load(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 4

    if-nez p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_0
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Profile;->load(Lcom/dchoc/toolkit/DChocByteArray;)Z

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smSessionCount:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Inventory;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentWeapon()Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-nez v0, :cond_2

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    const/16 v1, 0x31

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Inventory;->getItem(I)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->changeWeapon(Lcom/dchoc/idead/player/InventoryItem;)V

    :cond_2
    invoke-static {p0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    const/4 v0, 0x0

    :goto_1
    if-ge v0, v1, :cond_0

    sget-object v2, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocByteArray;->readUTF()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method private static loadDefaultAvatarItems(IILcom/dchoc/idead/player/AvatarDescription;)V
    .locals 4

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :try_start_0
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    :cond_0
    :goto_0
    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getAvatar(I)Lcom/dchoc/idead/items/AvatarItem;

    move-result-object v1

    if-eqz v1, :cond_0

    sget-object v2, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v2, v1}, Lcom/dchoc/idead/player/Inventory;->getItemCount(Lcom/dchoc/idead/items/Item;)I

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    :cond_1
    invoke-virtual {p2, v1, p1}, Lcom/dchoc/idead/player/AvatarDescription;->equipItemForGender(Lcom/dchoc/idead/items/AvatarItem;I)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    return-void
.end method

.method public static loadDefaultAvatarItems(Lcom/dchoc/idead/player/AvatarDescription;)V
    .locals 2

    const/16 v1, 0x2b

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    if-ne v0, v1, :cond_1

    const v0, 0x1490d

    invoke-static {v0, v1, p0}, Lcom/dchoc/idead/player/PlayerProfile;->loadDefaultAvatarItems(IILcom/dchoc/idead/player/AvatarDescription;)V

    goto :goto_0

    :cond_1
    const v0, 0x1490b

    const/16 v1, 0x781

    invoke-static {v0, v1, p0}, Lcom/dchoc/idead/player/PlayerProfile;->loadDefaultAvatarItems(IILcom/dchoc/idead/player/AvatarDescription;)V

    const v0, 0x1490c

    const/16 v1, 0x782

    invoke-static {v0, v1, p0}, Lcom/dchoc/idead/player/PlayerProfile;->loadDefaultAvatarItems(IILcom/dchoc/idead/player/AvatarDescription;)V

    goto :goto_0
.end method

.method public static loadDefaults(Z)V
    .locals 3

    if-eqz p0, :cond_0

    const/16 v0, 0xf

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/dchoc/idead/player/PlayerProfile;->addAvatar(IZ)V

    :cond_0
    const v0, 0x14907

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :try_start_0
    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/player/Profile;->setLevel(I)V

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    sput v1, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    sput v1, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    sput v1, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    sput v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    sput v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v1

    sput v1, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static logicUpdate(I)I
    .locals 6

    const/4 v5, 0x0

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    if-ge v0, v1, :cond_0

    sget-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    invoke-static {v0, v1}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v0

    long-to-int v0, v0

    const/16 v1, 0x7530

    if-lt v0, v1, :cond_0

    div-int/lit16 v0, v0, 0x7530

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    sget v2, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v0, v5}, Lcom/dchoc/idead/player/PlayerProfile;->addEnergy(IZ)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->hasFullEnergy()Z

    move-result v1

    if-nez v1, :cond_0

    sget-wide v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    mul-int/lit16 v0, v0, 0x7530

    int-to-long v3, v0

    add-long v0, v1, v3

    sput-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    :cond_0
    return v5
.end method

.method public static removeCash(I)V
    .locals 2

    const/4 v1, 0x1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    sub-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    return-void
.end method

.method public static removeCoins(I)V
    .locals 2

    const/4 v1, 0x1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    sub-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    return-void
.end method

.method public static removeEnergy(I)V
    .locals 4

    const/16 v3, 0x9ac

    const/4 v2, 0x1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sub-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    if-ge v0, v1, :cond_0

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    add-int/2addr v0, p0

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    if-lt v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    :cond_0
    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    if-gez v0, :cond_1

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    :cond_1
    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    if-nez v0, :cond_2

    const/16 v0, 0x6b

    invoke-static {v3, v0, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v0, 0x50

    invoke-static {v3, v0, v2}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :cond_2
    return-void
.end method

.method public static removeFood(I)V
    .locals 2

    const/4 v1, 0x1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    sub-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    return-void
.end method

.method public static removeStone(I)V
    .locals 1

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    sub-int/2addr v0, p0

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    return-void
.end method

.method public static save()Lcom/dchoc/toolkit/DChocByteArray;
    .locals 3

    const-string v0, "PJ"

    const-string v1, "save : "

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->save()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v2

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smSessionCount:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCash:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/Inventory;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    sget-wide v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyChargeTimestamp:J

    invoke-static {v0, v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smAcceptedNeighbors:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v2, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeUTF(Ljava/lang/String;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-object v2
.end method

.method public static setActiveAvatar(I)V
    .locals 3

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Profile;->setActiveAvatar(I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    :cond_0
    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer(Lcom/dchoc/idead/player/AvatarDescription;)Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->setPlayer(Lcom/dchoc/idead/characters/PlayerCharacter;)V

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->centerToObject(Lcom/dchoc/idead/isometric/IsometricObject;)V

    :cond_1
    return-void
.end method

.method public static setCoins(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smCoins:I

    return-void
.end method

.method public static setEnergy(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    return-void
.end method

.method public static setEnergyMax(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    return-void
.end method

.method public static setFood(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smFood:I

    return-void
.end method

.method public static setFriendCode(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/dchoc/idead/player/PlayerProfile;->smFriendCode:Ljava/lang/String;

    return-void
.end method

.method public static setFullEnergy()V
    .locals 2

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    sget v1, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    if-ge v0, v1, :cond_0

    sget v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergyMax:I

    sput v0, Lcom/dchoc/idead/player/PlayerProfile;->smEnergy:I

    :cond_0
    return-void
.end method

.method public static setHireCountdown(J)V
    .locals 0

    sput-wide p0, Lcom/dchoc/idead/player/PlayerProfile;->smHireCountdown:J

    return-void
.end method

.method public static setHiresLeft(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smHiresLeft:I

    return-void
.end method

.method public static setHiresMax(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smHiresMax:I

    return-void
.end method

.method public static setLevel(I)V
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Profile;->setLevel(I)V

    return-void
.end method

.method public static setScore(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smScore:I

    return-void
.end method

.method public static setStone(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smStone:I

    return-void
.end method

.method public static setXp(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/player/PlayerProfile;->smXp:I

    return-void
.end method

.method public static switchWeapon()V
    .locals 6

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/AvatarDescription;->getGender()I

    move-result v0

    const/16 v1, 0x2b

    if-ne v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Inventory;->getWeaponItems()Ljava/util/Vector;

    move-result-object v3

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    sget-object v1, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getActiveWeapon()Lcom/dchoc/idead/items/WeaponItem;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->changeWeapon(Lcom/dchoc/idead/player/InventoryItem;)V

    :cond_2
    move v1, v2

    :goto_1
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getID()I

    move-result v0

    invoke-virtual {v4}, Lcom/dchoc/idead/player/InventoryItem;->getID()I

    move-result v5

    if-ne v0, v5, :cond_3

    add-int/lit8 v0, v1, 0x1

    :goto_2
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v1

    if-lt v0, v1, :cond_4

    :goto_3
    invoke-virtual {v3, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->changeWeapon(Lcom/dchoc/idead/player/InventoryItem;)V

    goto :goto_0

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_4
    move v2, v0

    goto :goto_3

    :cond_5
    move v0, v2

    goto :goto_2
.end method

.method public static useItem(Lcom/dchoc/idead/items/Item;Z)Z
    .locals 1

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/dchoc/idead/player/PlayerProfile;->useItem(Lcom/dchoc/idead/player/InventoryItem;Z)Z

    move-result v0

    return v0
.end method

.method public static useItem(Lcom/dchoc/idead/player/InventoryItem;Z)Z
    .locals 8

    const/16 v7, 0x50

    const/16 v2, 0xa

    const/4 v0, 0x0

    const/16 v5, 0x64

    const/4 v3, 0x1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/InventoryItem;->isUsable()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    :sswitch_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v4

    sparse-switch v4, :sswitch_data_0

    :goto_1
    move v0, v3

    goto :goto_0

    :sswitch_1
    move-object v0, v1

    check-cast v0, Lcom/dchoc/idead/items/EdibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getID()I

    move-result v4

    invoke-static {v5, v4, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getType()I

    move-result v4

    invoke-static {v5, v4, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {v5, v7, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getEnergyGain()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getEnergyGain()I

    move-result v2

    invoke-static {v2, v3}, Lcom/dchoc/idead/player/PlayerProfile;->addEnergy(IZ)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getEnergyGain()I

    move-result v0

    :goto_2
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Consume Edible - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Energy"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Earn Energy"

    invoke-static {v4, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v5, "Energy"

    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Earn Energy"

    invoke-virtual {v4, v5, v6, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    const/16 v2, 0xb93

    invoke-static {v2, v7, v0}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smConsumeEvent:Lcom/dchoc/idead/tracking/ConsumeEvent;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getType()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lcom/dchoc/idead/tracking/ConsumeEvent;->trackConsume(II)V

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0, p0, v3}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/player/InventoryItem;I)V

    goto/16 :goto_1

    :cond_2
    invoke-virtual {v1}, Lcom/dchoc/idead/items/Item;->getID()I

    move-result v4

    const/16 v5, 0xbc1

    if-ne v4, v5, :cond_3

    invoke-static {v2, v3}, Lcom/dchoc/idead/player/PlayerProfile;->addEnergy(IZ)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Energy Amount - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Tapjoy Free Energy Pack Consumed"

    invoke-static {v4, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v5, "Tapjoy Free Energy Pack Consumed"

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v5

    const-string v6, "Spend Energy"

    invoke-virtual {v4, v5, v6, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move v0, v2

    goto/16 :goto_2

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergyMax()I

    move-result v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v4

    sub-int/2addr v2, v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getMaxEnergyGain()I

    move-result v4

    add-int/2addr v2, v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergyMax()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/EdibleItem;->getMaxEnergyGain()I

    move-result v0

    add-int/2addr v0, v4

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setEnergyMax(I)V

    move v0, v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->setFullEnergy()V

    goto/16 :goto_2

    :sswitch_2
    check-cast v1, Lcom/dchoc/idead/items/AvatarItem;

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smProfile:Lcom/dchoc/idead/player/Profile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/AvatarDescription;->equipItem(Lcom/dchoc/idead/items/AvatarItem;)V

    goto/16 :goto_1

    :sswitch_3
    invoke-static {p0}, Lcom/dchoc/idead/player/PlayerProfile;->changeWeapon(Lcom/dchoc/idead/player/InventoryItem;)V

    goto/16 :goto_1

    :sswitch_data_0
    .sparse-switch
        0x65 -> :sswitch_1
        0x93 -> :sswitch_0
        0x195 -> :sswitch_0
        0x450 -> :sswitch_0
        0x62f -> :sswitch_0
        0x773 -> :sswitch_3
        0x777 -> :sswitch_2
    .end sparse-switch
.end method

.method public static useWeapon(Lcom/dchoc/idead/items/WeaponItem;)Z
    .locals 7

    const/4 v3, 0x1

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/player/Inventory;->getItem(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/player/InventoryItem;

    move-result-object v0

    if-nez v0, :cond_0

    :goto_0
    return v2

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getAmount()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v4

    sub-int/2addr v1, v4

    if-gtz v1, :cond_4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->switchWeapon()V

    move v1, v2

    :goto_1
    sget-object v4, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->getAmmoUsage()I

    move-result v5

    invoke-virtual {v4, v0, v5}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/player/InventoryItem;I)V

    sget-object v0, Lcom/dchoc/idead/player/PlayerProfile;->smInventory:Lcom/dchoc/idead/player/Inventory;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Inventory;->getWeaponItems()Ljava/util/Vector;

    move-result-object v5

    move v4, v2

    :goto_2
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v4, v0, :cond_3

    invoke-virtual {v5, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/InventoryItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/InventoryItem;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/WeaponItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/WeaponItem;->getSubType()I

    move-result v0

    const/16 v6, 0x4f

    if-eq v0, v6, :cond_2

    :goto_3
    if-nez v3, :cond_1

    if-nez v1, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/items/WeaponItem;->getID()I

    move-result v0

    const/16 v2, 0x31

    if-eq v0, v2, :cond_1

    const/16 v0, 0xc

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :cond_1
    move v2, v1

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_2

    :cond_3
    move v3, v2

    goto :goto_3

    :cond_4
    move v1, v3

    goto :goto_1
.end method
