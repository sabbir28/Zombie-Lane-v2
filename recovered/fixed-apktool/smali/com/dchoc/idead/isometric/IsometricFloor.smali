.class public Lcom/dchoc/idead/isometric/IsometricFloor;
.super Ljava/lang/Object;


# instance fields
.field protected mFloor:Lcom/dchoc/spriteobject/SpriteObject;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v1, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDIngameGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    :goto_0
    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x13dc2

    invoke-direct {v2, v3, v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v2, p0, Lcom/dchoc/idead/isometric/IsometricFloor;->mFloor:Lcom/dchoc/spriteobject/SpriteObject;

    return-void

    :cond_0
    move v0, v1

    goto :goto_0
.end method


# virtual methods
.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 3

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v0

    neg-float v0, v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v1

    neg-float v1, v1

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricFloor;->mFloor:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/isometric/IsometricFloor;->mFloor:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    :cond_0
    return-void
.end method

.method public logicUpdate(I)I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricFloor;->mFloor:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/isometric/IsometricFloor;->mFloor:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
