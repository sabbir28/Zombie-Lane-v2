.class public Lcom/dchoc/spriteobject/ParticleObject;
.super Ljava/lang/Object;


# static fields
.field public static final MILLISECONDS_TO_SECONDS:I = 0xa


# instance fields
.field private acceleration:I

.field private animation:Lcom/dchoc/spriteobject/SpriteObject;

.field private duration:I

.field private dx:I

.field private dy:I

.field private elapsedTime:I

.field private gravityX:I

.field private gravityY:I

.field private isAlive:Z

.field private maxVelocity:I

.field private minVelocity:I

.field private velocity:I

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public isAlive()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->isAlive:Z

    return v0
.end method

.method public render(II)V
    .locals 6

    const/4 v0, 0x0

    iget-boolean v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->isAlive:Z

    if-eqz v1, :cond_1

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    mul-int/2addr v1, v2

    shr-int/lit8 v2, v1, 0xa

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    if-eqz v1, :cond_5

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    if-lez v1, :cond_2

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->maxVelocity:I

    :cond_0
    :goto_0
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->velocity:I

    sub-int v1, v0, v1

    shl-int/lit8 v1, v1, 0xa

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    div-int/2addr v1, v3

    :goto_1
    if-nez v1, :cond_3

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->velocity:I

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    mul-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0xa

    :goto_2
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->x:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->dx:I

    mul-int/2addr v3, v0

    shr-int/lit8 v3, v3, 0xf

    add-int/2addr v1, v3

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->y:I

    iget v4, p0, Lcom/dchoc/spriteobject/ParticleObject;->dy:I

    mul-int/2addr v0, v4

    shr-int/lit8 v0, v0, 0xf

    add-int/2addr v0, v3

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->gravityX:I

    mul-int/2addr v3, v2

    shr-int/lit8 v3, v3, 0xb

    add-int/2addr v1, v3

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->gravityY:I

    mul-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0xb

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleObject;->animation:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    iget-object v4, p0, Lcom/dchoc/spriteobject/ParticleObject;->animation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v4

    mul-int/2addr v3, v4

    iget v4, p0, Lcom/dchoc/spriteobject/ParticleObject;->duration:I

    div-int/2addr v3, v4

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleObject;->animation:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/2addr v1, p1

    add-int/2addr v0, p2

    invoke-virtual {v2, v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    return-void

    :cond_2
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    if-gez v1, :cond_0

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->minVelocity:I

    goto :goto_0

    :cond_3
    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    if-ge v3, v1, :cond_4

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->velocity:I

    mul-int/2addr v0, v1

    shr-int/lit8 v0, v0, 0xa

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    mul-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0xb

    add-int/2addr v0, v1

    goto :goto_2

    :cond_4
    iget v3, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    sub-int/2addr v3, v1

    iget v4, p0, Lcom/dchoc/spriteobject/ParticleObject;->velocity:I

    mul-int/2addr v4, v1

    shr-int/lit8 v4, v4, 0xa

    iget v5, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    mul-int/2addr v1, v1

    shr-int/lit8 v1, v1, 0xa

    mul-int/2addr v1, v5

    shr-int/lit8 v1, v1, 0xb

    add-int/2addr v1, v4

    mul-int/2addr v0, v3

    shr-int/lit8 v0, v0, 0xa

    add-int/2addr v0, v1

    goto :goto_2

    :cond_5
    move v1, v0

    goto :goto_1
.end method

.method public setAcceleration(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->acceleration:I

    return-void
.end method

.method public setAlive(Z)V
    .locals 1

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->isAlive:Z

    if-nez p1, :cond_0

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    :cond_0
    return-void
.end method

.method public setAngle(I)V
    .locals 2

    const/high16 v0, 0x10000

    mul-int/2addr v0, p1

    div-int/lit16 v0, v0, 0x168

    invoke-static {v0}, Lcom/dchoc/toolkit/MathUtils;->cos(I)I

    move-result v1

    iput v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->dx:I

    invoke-static {v0}, Lcom/dchoc/toolkit/MathUtils;->sin(I)I

    move-result v0

    neg-int v0, v0

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->dy:I

    return-void
.end method

.method public setAnimation(Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->animation:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public setDuration(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->duration:I

    return-void
.end method

.method public setGravity(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->gravityX:I

    iput p2, p0, Lcom/dchoc/spriteobject/ParticleObject;->gravityY:I

    return-void
.end method

.method public setStartLocation(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->x:I

    iput p2, p0, Lcom/dchoc/spriteobject/ParticleObject;->y:I

    return-void
.end method

.method public setVelocity(I)V
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->maxVelocity:I

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->minVelocity:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->velocity:I

    return-void
.end method

.method public setVelocity(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleObject;->minVelocity:I

    iput p2, p0, Lcom/dchoc/spriteobject/ParticleObject;->maxVelocity:I

    return-void
.end method

.method public update(I)V
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleObject;->elapsedTime:I

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleObject;->duration:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setAlive(Z)V

    :cond_0
    return-void
.end method
