.class public Lcom/dchoc/idead/isometric/Feedback;
.super Ljava/lang/Object;


# instance fields
.field private mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mElapsedTime:I

.field private mPosition:Lcom/dchoc/math/Vec2;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x1244a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mPosition:Lcom/dchoc/math/Vec2;

    iget-object v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    return-void
.end method


# virtual methods
.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/idead/isometric/Feedback;->isActive()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/idead/isometric/Feedback;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v1}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/idead/isometric/Feedback;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    iget-object v2, p0, Lcom/dchoc/idead/isometric/Feedback;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    goto :goto_0
.end method

.method public getElapsedTime()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    return v0
.end method

.method public init(FF)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/math/Vec2;->set(FF)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    return-void
.end method

.method public isActive()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    iget-object v1, p0, Lcom/dchoc/idead/isometric/Feedback;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v1

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/isometric/Feedback;->mElapsedTime:I

    const/4 v0, 0x0

    return v0
.end method
