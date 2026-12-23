.class public Lcom/dchoc/idead/servlets/GetAccountInformation;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_ACTION:Ljava/lang/String; = "action"

.field public static final ELEMENT_AMOUNT:Ljava/lang/String; = "amount"

.field public static final ELEMENT_AVATAR:Ljava/lang/String; = "avatar"

.field public static final ELEMENT_DAILY_REWARD:Ljava/lang/String; = "daily_reward"

.field public static final ELEMENT_FLAG:Ljava/lang/String; = "flag"

.field public static final ELEMENT_FRIEND_CODE:Ljava/lang/String; = "friend_code"

.field public static final ELEMENT_GIFT:Ljava/lang/String; = "gift"

.field public static final ELEMENT_GIFT_ID:Ljava/lang/String; = "itemId"

.field public static final ELEMENT_HIRED_NEIGHBOR:Ljava/lang/String; = "hired_neighbor"

.field public static final ELEMENT_ID:Ljava/lang/String; = "id"

.field public static final ELEMENT_ITEM_ID:Ljava/lang/String; = "item_id"

.field public static final ELEMENT_KEY:Ljava/lang/String; = "key"

.field public static final ELEMENT_LAST_VERSION:Ljava/lang/String; = "last_version"

.field public static final ELEMENT_NEIGHBOR:Ljava/lang/String; = "neighbor"

.field public static final ELEMENT_NEIGHBOR_AVATAR:Ljava/lang/String; = "neighbor_avatar"

.field public static final ELEMENT_NEIGHBOR_ID:Ljava/lang/String; = "neighbor_dcgid"

.field public static final ELEMENT_NEIGHBOR_ID2:Ljava/lang/String; = "neighbor_dcgId"

.field public static final ELEMENT_OPTION:Ljava/lang/String; = "option"

.field public static final ELEMENT_RECIEVER_ID:Ljava/lang/String; = "receiver_dcgId"

.field public static final ELEMENT_REWARDS:Ljava/lang/String; = "rewards"

.field public static final ELEMENT_SENDER_ID:Ljava/lang/String; = "sender_dcgId"

.field public static final ELEMENT_SENDPUSH_HIRE:Ljava/lang/String; = "sendpush_hire"

.field public static final ELEMENT_STATUS:Ljava/lang/String; = "status"

.field public static final ELEMENT_UPDATED_HEALTH:Ljava/lang/String; = "updated_health"

.field public static final ELEMENT_USER_ID:Ljava/lang/String; = "dcgId"

.field public static final ELEMENT_VALUE:Ljava/lang/String; = "value"

.field public static final INITIAL_ACTIONS_CAPACITY:I = 0x20


# instance fields
.field private mActions:Ljava/util/Vector;

.field private mAmount:I

.field private mAvatar:Ljava/lang/String;

.field private mDailyRewardDay:I

.field private mID:J

.field private mItemID:I

.field private mKey:Ljava/lang/String;

.field private mLastVersion:I

.field private mNeighborID:Ljava/lang/String;

.field private mRecieverID:Ljava/lang/String;

.field private mSenderID:Ljava/lang/String;

.field private mUpdatedHealth:I

.field private mValue:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "GetAccountInformation"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x20

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mActions:Ljava/util/Vector;

    return-void
.end method

.method private getGift(J)Lcom/dchoc/idead/player/NeighborGift;
    .locals 2

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/windows/WindowSocial;->getGift(J)Lcom/dchoc/idead/player/NeighborGift;

    move-result-object v0

    goto :goto_0
.end method

.method private getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowSocial;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    goto :goto_0
.end method

.method private static loadAvatarData(Lcom/dchoc/idead/player/NeighborProfile;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    const-string v1, "null"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-static {p1}, Lcom/dchoc/idead/network/Base64;->decode(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v2, v1

    invoke-static {v1, v0, v2}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/player/NeighborProfile;->load(Lcom/dchoc/toolkit/DChocByteArray;)Z

    move-result v0

    :cond_0
    if-nez v0, :cond_1

    :cond_1
    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/dchoc/idead/player/NeighborProfile;->addAction(Lcom/dchoc/idead/actions/ActionTarget;)V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    iget v1, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mDailyRewardDay:I

    const/4 v2, 0x1

    if-lt v1, v2, :cond_2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Lcom/dchoc/idead/servlets/CollectDailyRewards;

    invoke-direct {v1}, Lcom/dchoc/idead/servlets/CollectDailyRewards;-><init>()V

    iget v2, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mDailyRewardDay:I

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/servlets/CollectDailyRewards;->init(I)V

    invoke-virtual {v1}, Lcom/dchoc/idead/servlets/CollectDailyRewards;->execute()V

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetTimers()V

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const/16 v4, 0x786

    const/16 v7, 0x12

    const/4 v5, 0x0

    const/4 v2, -0x1

    const/4 v3, 0x1

    const-string v0, "dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "neighbor_dcgid"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "neighbor_dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_0
    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mNeighborID:Ljava/lang/String;

    :cond_1
    :goto_0
    const-string v0, "neighbor"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {v5}, Lcom/dchoc/AlljoynBridge;->setAddNeighbourToHUD(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mNeighborID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-nez v0, :cond_16

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const-string v1, "Neighbor"

    iget-object v2, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mNeighborID:Ljava/lang/String;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    move-object v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mAvatar:Ljava/lang/String;

    invoke-static {v1, v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->loadAvatarData(Lcom/dchoc/idead/player/NeighborProfile;Ljava/lang/String;)V

    invoke-static {v7}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    :cond_2
    :goto_2
    return-void

    :cond_3
    const-string v0, "amount"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {p3, v3}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mAmount:I

    goto :goto_0

    :cond_4
    const-string v0, "friend_code"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p3}, Lcom/dchoc/idead/player/PlayerProfile;->setFriendCode(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const-string/jumbo v0, "sender_dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mSenderID:Ljava/lang/String;

    goto :goto_0

    :cond_6
    const-string v0, "last_version"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p3, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mLastVersion:I

    goto :goto_0

    :cond_7
    const-string v0, "receiver_dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mRecieverID:Ljava/lang/String;

    goto :goto_0

    :cond_8
    const-string v0, "id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-wide/16 v0, 0x0

    invoke-static {p3, v0, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mID:J

    goto :goto_0

    :cond_9
    const-string/jumbo v0, "value"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mValue:Ljava/lang/String;

    goto/16 :goto_0

    :cond_a
    const-string v0, "key"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mKey:Ljava/lang/String;

    goto/16 :goto_0

    :cond_b
    const-string v0, "flag"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mKey:Ljava/lang/String;

    const-string v1, "daily_reward"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p3, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mDailyRewardDay:I

    goto/16 :goto_0

    :cond_c
    const-string v0, "option"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mKey:Ljava/lang/String;

    const-string/jumbo v1, "sendpush_hire"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/Game;->getInstance()Lcom/dchoc/idead/Game;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mValue:Ljava/lang/String;

    const-string/jumbo v2, "true"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/Game;->setNeighborActions(Z)V

    goto/16 :goto_0

    :cond_d
    const-string v0, "item_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "itemId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    :cond_e
    invoke-static {p3, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mItemID:I

    goto/16 :goto_0

    :cond_f
    const-string/jumbo v0, "updated_health"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p3, v3}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mUpdatedHealth:I

    goto/16 :goto_0

    :cond_10
    const-string v0, "neighbor_avatar"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mAvatar:Ljava/lang/String;

    goto/16 :goto_0

    :cond_11
    const-string v0, "action"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mNeighborID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    if-eqz v1, :cond_12

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_12
    if-nez v1, :cond_13

    const/4 v0, 0x0

    :goto_3
    if-eqz v1, :cond_2

    if-nez v0, :cond_2

    new-instance v0, Lcom/dchoc/idead/actions/ActionTarget;

    iget v2, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mItemID:I

    iget v3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mUpdatedHealth:I

    iget-wide v4, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mID:J

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/actions/ActionTarget;-><init>(Lcom/dchoc/idead/player/NeighborProfile;IIJ)V

    iget-object v1, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mActions:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto/16 :goto_2

    :cond_13
    iget-wide v2, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mID:J

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/idead/player/NeighborProfile;->getAction(J)Lcom/dchoc/idead/actions/ActionTarget;

    move-result-object v0

    goto :goto_3

    :cond_14
    const-string v0, "gift"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iget-wide v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mID:J

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/GetAccountInformation;->getGift(J)Lcom/dchoc/idead/player/NeighborGift;

    move-result-object v0

    if-nez v0, :cond_2

    iget v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mItemID:I

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v6

    if-eqz v6, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mSenderID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    if-nez v1, :cond_15

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const/16 v1, 0x9a7

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mSenderID:Ljava/lang/String;

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    move-object v1, v0

    :cond_15
    new-instance v0, Lcom/dchoc/idead/player/NeighborGift;

    iget-wide v3, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mID:J

    iget v5, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mAmount:I

    move-object v2, v6

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    invoke-static {v7}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v1

    check-cast v1, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v1, v0}, Lcom/dchoc/windows/WindowSocial;->addGift(Lcom/dchoc/idead/player/NeighborGift;)V

    goto/16 :goto_2

    :cond_16
    move-object v1, v0

    goto/16 :goto_1
.end method

.method public init()V
    .locals 2

    const/4 v1, -0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->clearParameters()V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iput v1, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mDailyRewardDay:I

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mAmount:I

    iput v1, p0, Lcom/dchoc/idead/servlets/GetAccountInformation;->mLastVersion:I

    return-void
.end method

.method public startElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V
    .locals 0

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->startElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V

    return-void
.end method
