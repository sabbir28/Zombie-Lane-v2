.class public Lcom/dchoc/idead/spawning/LocationDefinition;
.super Ljava/lang/Object;


# static fields
.field public static final LOCATION_INVALID:I = -0x1


# instance fields
.field private mGamefield:I

.field private mHeight:B

.field private mID:I

.field private mMoving:Z

.field private mWidth:B

.field private mX:B

.field private mY:B


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mMoving:Z

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/spawning/LocationDefinition;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public calculateTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;
    .locals 4

    const/4 v1, 0x0

    iget-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mX:B

    if-gez v0, :cond_0

    iget-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mY:B

    if-gez v0, :cond_0

    invoke-static {p1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getRandomTile(Lcom/dchoc/idead/items/Item;)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    iget-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mX:B

    if-gez v0, :cond_1

    move v0, v1

    :goto_1
    iget-byte v2, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mY:B

    if-gez v2, :cond_2

    :goto_2
    invoke-static {p1, v0, v1}, Lcom/dchoc/idead/isometric/IsometricUtils;->getTile(Lcom/dchoc/idead/items/Item;II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mX:B

    iget-byte v2, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mX:B

    iget-byte v3, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mWidth:B

    add-int/2addr v2, v3

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    goto :goto_1

    :cond_2
    iget-byte v1, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mY:B

    iget-byte v2, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mY:B

    iget-byte v3, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mHeight:B

    add-int/2addr v2, v3

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v1

    goto :goto_2
.end method

.method public getGamefield()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mGamefield:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mID:I

    return v0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mX:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mY:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mWidth:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mHeight:B

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mMoving:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/spawning/LocationDefinition;->mGamefield:I

    return-void
.end method
