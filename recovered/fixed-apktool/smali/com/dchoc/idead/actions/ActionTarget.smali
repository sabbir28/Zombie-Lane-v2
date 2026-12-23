.class public Lcom/dchoc/idead/actions/ActionTarget;
.super Ljava/lang/Object;


# static fields
.field public static final ID_INVALID:J = -0x1L

.field public static final STATUS_ACCEPTED:I = 0x1

.field public static final STATUS_DECLINED:I = 0x2

.field public static final STATUS_NONE:I


# instance fields
.field private mHealth:I

.field private mID:J

.field private mItemID:I

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mStatus:I

.field private mTarget:Lcom/dchoc/idead/isometric/IsometricObject;


# direct methods
.method public constructor <init>(Lcom/dchoc/idead/player/NeighborProfile;IIJ)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/actions/ActionTarget;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iput p2, p0, Lcom/dchoc/idead/actions/ActionTarget;->mItemID:I

    iput p3, p0, Lcom/dchoc/idead/actions/ActionTarget;->mHealth:I

    iput-wide p4, p0, Lcom/dchoc/idead/actions/ActionTarget;->mID:J

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mStatus:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/actions/ActionTarget;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iput-object p2, p0, Lcom/dchoc/idead/actions/ActionTarget;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mID:J

    iput v2, p0, Lcom/dchoc/idead/actions/ActionTarget;->mStatus:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mItemID:I

    iput v2, p0, Lcom/dchoc/idead/actions/ActionTarget;->mHealth:I

    return-void
.end method


# virtual methods
.method public getID()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mID:J

    return-wide v0
.end method

.method public getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mStatus:I

    return v0
.end method

.method public isHired()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setStatus(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/actions/ActionTarget;->mStatus:I

    return-void
.end method

.method public tryInteractWith(Lcom/dchoc/idead/characters/NeighborCharacter;)Lcom/dchoc/idead/actions/Action;
    .locals 2

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/InteractiveObject;

    if-nez v0, :cond_1

    iget v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mItemID:I

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/dchoc/idead/isometric/IsometricUtils;->getInteractableObjectByItem(Lcom/dchoc/idead/characters/PlayerCharacter;Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/InteractiveObject;

    :cond_1
    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    invoke-virtual {v0, p1}, Lcom/dchoc/idead/objects/InteractiveObject;->interactWith(Lcom/dchoc/idead/characters/PlayerCharacter;)Lcom/dchoc/idead/actions/Action;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mTarget:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    :goto_1
    invoke-virtual {v1, v0}, Lcom/dchoc/idead/actions/Action;->setHired(Z)V

    iget v0, p0, Lcom/dchoc/idead/actions/ActionTarget;->mHealth:I

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/actions/Action;->setHealth(I)V

    :cond_3
    move-object v0, v1

    goto :goto_0

    :cond_4
    const/4 v0, 0x0

    goto :goto_1
.end method
