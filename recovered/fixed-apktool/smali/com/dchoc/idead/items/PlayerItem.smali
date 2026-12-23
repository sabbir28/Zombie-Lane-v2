.class public Lcom/dchoc/idead/items/PlayerItem;
.super Lcom/dchoc/idead/items/Item;


# instance fields
.field private mGender:I

.field private mTorsoAnimationIDs:[I

.field private mTorsoAnimations:[Lcom/dchoc/spriteobject/SpriteObject;


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x345

    iput v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mType:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mWalkable:Z

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/PlayerItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getGender()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mGender:I

    return v0
.end method

.method public getTorsoAnimations()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPAD1()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isIPOD4()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    const/4 v0, 0x1

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimationIDs:[I

    invoke-static {v1, v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load([II)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mLayer:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mGender:I

    invoke-static {p1, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimationIDs:[I

    invoke-static {p1, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mAnimationIDs:[I

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mCollisionIDs:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mShadowAnimation:I

    return-void
.end method

.method public unloadTorsoAnimations()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->unload([Lcom/dchoc/spriteobject/SpriteObject;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/items/PlayerItem;->mTorsoAnimations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method
