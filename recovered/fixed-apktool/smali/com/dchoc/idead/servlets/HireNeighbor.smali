.class public Lcom/dchoc/idead/servlets/HireNeighbor;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_SUCCESS:Ljava/lang/String; = "success"


# instance fields
.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mSucceed:Z

.field mTarget:Lcom/dchoc/idead/isometric/IsometricObject;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "HireNeighbor"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 5

    const/4 v4, 0x1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mSucceed:Z

    if-eqz v0, :cond_0

    invoke-static {v4}, Lcom/dchoc/hud/HUD;->changeState(I)V

    const/16 v0, 0xc8

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCoins(I)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Hire Neighbor - 200 Coins"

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

    const-string v1, "Spend Coins"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Coins"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "200"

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

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getHiresLeft()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setHiresLeft(I)V

    new-instance v0, Lcom/dchoc/idead/actions/ActionTarget;

    iget-object v1, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iget-object v2, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/actions/ActionTarget;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/actions/ActionTarget;->setStatus(I)V

    iget-object v1, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/NeighborProfile;->addAction(Lcom/dchoc/idead/actions/ActionTarget;)V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/NeighborProfile;->setHired(Z)V

    const/16 v0, 0x76

    const/16 v1, 0x50

    invoke-static {v0, v1, v4}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetTimers()V

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "success"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mSucceed:Z

    :cond_0
    return-void
.end method

.method public init(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/HireNeighbor;->clearParameters()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mSucceed:Z

    iput-object p2, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    const-string v0, "neighbors"

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/HireNeighbor;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isSucceed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/HireNeighbor;->mSucceed:Z

    return v0
.end method
