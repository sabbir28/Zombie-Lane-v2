.class public Lcom/dchoc/idead/servlets/VisitNeighbor;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_ACTIONS_LEFT:Ljava/lang/String; = "actions_left"

.field public static final ELEMENT_AVATAR:Ljava/lang/String; = "avatar"

.field public static final ELEMENT_GAMEFIELD:Ljava/lang/String; = "gamefield"

.field public static final ELEMENT_REWARDS:Ljava/lang/String; = "rewards"

.field public static final ELEMENT_SUCCESS:Ljava/lang/String; = "success"


# instance fields
.field private mAvatarData:[B

.field private mGamefieldData:[B

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mRewards:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "VisitNeighbor"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method private returnHome()V
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->returnHome()V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 9

    const/16 v8, 0x7b

    const/4 v2, 0x0

    const/4 v0, 0x0

    const/4 v7, 0x1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v3

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricScene;->removeAllObjects()V

    iget-object v3, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mAvatarData:[B

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mAvatarData:[B

    iget-object v4, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mAvatarData:[B

    array-length v4, v4

    invoke-static {v3, v0, v4}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/dchoc/idead/player/NeighborProfile;->load(Lcom/dchoc/toolkit/DChocByteArray;)Z

    :cond_0
    iget-object v1, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mGamefieldData:[B

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mGamefieldData:[B

    iget-object v3, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mGamefieldData:[B

    array-length v3, v3

    invoke-static {v1, v0, v3}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_1

    invoke-static {v1, v7, v7}, Lcom/dchoc/idead/isometric/SceneLoader;->load(Lcom/dchoc/toolkit/DChocByteArray;ZI)Z

    move-result v0

    :cond_1
    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mRewards:Ljava/lang/String;

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getVisitingRewards()Lcom/dchoc/idead/player/VisitingRewards;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/VisitingRewards;->getXpReward()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/player/VisitingRewards;->getCoinReward()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/player/VisitingRewards;->getEnergyReward()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/idead/player/VisitingRewards;->getDuctTapeReward()I

    move-result v6

    invoke-static {v1, v3, v4, v5, v6}, Lcom/dchoc/hud/HUD;->showVisitNeighbor(Ljava/lang/String;IIII)V

    iget-object v1, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v1

    invoke-static {v8, v1, v7}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v1, 0x50

    invoke-static {v8, v1, v7}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addVisitingRewards(Lcom/dchoc/idead/player/VisitingRewards;)V

    :cond_2
    :goto_1
    iput-object v2, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mGamefieldData:[B

    iput-object v2, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mAvatarData:[B

    return-void

    :cond_3
    move-object v1, v2

    goto :goto_0

    :cond_4
    const/4 v0, 0x4

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    invoke-direct {p0}, Lcom/dchoc/idead/servlets/VisitNeighbor;->returnHome()V

    goto :goto_1
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "gamefield"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p3}, Lcom/dchoc/idead/network/Base64;->decode(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mGamefieldData:[B

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "avatar"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p3}, Lcom/dchoc/idead/network/Base64;->decode(Ljava/lang/String;)[B

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mAvatarData:[B

    goto :goto_0

    :cond_2
    const-string v0, "actions_left"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v1, 0x0

    invoke-static {p3, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsLeft(I)V

    goto :goto_0

    :cond_3
    const-string v0, "rewards"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iput-object p3, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mRewards:Ljava/lang/String;

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/VisitNeighbor;->clearParameters()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const-string v0, "neighbor_dcgid"

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/VisitNeighbor;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public processResponse()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->processResponse()V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-eq v0, v1, :cond_1

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/idead/servlets/VisitNeighbor;->returnHome()V

    :cond_1
    return-void
.end method

.method public startDocument(Lcom/dchoc/parser/IParser;)V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/VisitNeighbor;->mRewards:Ljava/lang/String;

    return-void
.end method
