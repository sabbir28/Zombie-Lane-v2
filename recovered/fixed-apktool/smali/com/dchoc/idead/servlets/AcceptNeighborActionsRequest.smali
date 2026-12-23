.class public Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_ID:Ljava/lang/String; = "id"

.field public static final INITIAL_ACTIONS_CAPACITY:I = 0x10


# instance fields
.field private mAccept:Z

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "AcceptNeighborActions"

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
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->hasPendingActions()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDGame;->removeAcceptHelp(Lcom/dchoc/idead/player/NeighborProfile;)V

    :cond_0
    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 8

    const-string v0, "id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getActions()Ljava/util/Vector;

    move-result-object v5

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v5, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getID()J

    move-result-wide v6

    cmp-long v2, v6, v3

    if-nez v2, :cond_0

    iget-boolean v2, p0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->mAccept:Z

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    :goto_1
    invoke-virtual {v0, v2}, Lcom/dchoc/idead/actions/ActionTarget;->setStatus(I)V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    goto :goto_1

    :cond_2
    return-void
.end method

.method public init(Lcom/dchoc/idead/player/NeighborProfile;Z)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->clearParameters()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iput-boolean p2, p0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->mAccept:Z

    const-string v0, "neighbor_dcgid"

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const-string v0, "cancel"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
