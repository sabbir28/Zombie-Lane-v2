.class public Lcom/dchoc/idead/GameEngineUtils;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    return-object v0
.end method

.method public static isAtNeigborsPlace()Z
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v0

    return v0
.end method
