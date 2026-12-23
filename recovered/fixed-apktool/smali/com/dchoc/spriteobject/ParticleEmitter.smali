.class public Lcom/dchoc/spriteobject/ParticleEmitter;
.super Ljava/lang/Object;


# instance fields
.field private animationIndex:I

.field private animations:[Lcom/dchoc/spriteobject/SpriteObject;

.field private currentAngle:I

.field private drawNewestParticleFirst:Z

.field private duration:I

.field private dynamicEmitterPosition:Z

.field private elapsedTime:I

.field private emissionInterval:I

.field private fixedParticleLife:Z

.field private gravityX:I

.field private gravityY:I

.field private height:I

.field private id:I

.field private lastEmissionTime:I

.field private maxParticleCount:I

.field private particleMaxAcceleration:I

.field private particleMaxAngle:I

.field private particleMaxEndVelocity:I

.field private particleMaxLife:I

.field private particleMaxStartVelocity:I

.field private particleMinAcceleration:I

.field private particleMinAngle:I

.field private particleMinEndVelocity:I

.field private particleMinLife:I

.field private particleMinStartVelocity:I

.field private particleSpreadStep:I

.field private particles:[Lcom/dchoc/spriteobject/ParticleObject;

.field private randomizeAnimationSelection:Z

.field private randomizeParticleSpread:Z

.field private width:I

.field private x:I

.field private y:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeParticleSpread:Z

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    return-void
.end method

.method public constructor <init>(IIII)V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    iput-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeParticleSpread:Z

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/dchoc/spriteobject/ParticleEmitter;->setBounds(IIII)V

    return-void
.end method

.method private addParticle(II)V
    .locals 5

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    if-ge v0, v2, :cond_d

    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/ParticleObject;->isAlive()Z

    move-result v2

    if-nez v2, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v0, v1, v0

    :goto_1
    move-object v1, v0

    :cond_0
    :goto_2
    if-nez v1, :cond_4

    :goto_3
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    :cond_3
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/ParticleObject;->isAlive()Z

    move-result v2

    if-nez v2, :cond_3

    iget-object v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v0, v1, v0

    move-object v1, v0

    goto :goto_2

    :cond_4
    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v0, v0

    invoke-static {v0}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v0

    :goto_4
    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleObject;->setAnimation(Lcom/dchoc/spriteobject/SpriteObject;)V

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->width:I

    invoke-static {v3}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v3

    add-int/2addr v2, v3

    add-int/2addr v2, p1

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    iget v4, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->height:I

    invoke-static {v4}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v4

    add-int/2addr v3, v4

    add-int/2addr v3, p2

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/ParticleObject;->setStartLocation(II)V

    iget-boolean v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->fixedParticleLife:Z

    if-eqz v2, :cond_7

    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v2, v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setDuration(I)V

    :goto_5
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityX:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityY:I

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/spriteobject/ParticleObject;->setGravity(II)V

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinEndVelocity:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxEndVelocity:I

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/spriteobject/ParticleObject;->setVelocity(II)V

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxStartVelocity:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    if-eq v0, v2, :cond_8

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxStartVelocity:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v2

    add-int/2addr v0, v2

    :goto_6
    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setVelocity(I)V

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAcceleration:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    if-eq v0, v2, :cond_9

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAcceleration:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v2

    add-int/2addr v0, v2

    :goto_7
    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setAcceleration(I)V

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    if-eq v2, v3, :cond_5

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/ParticleEmitter;->isRandomizeParticleSpread()Z

    move-result v0

    if-eqz v0, :cond_a

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v2

    add-int/2addr v0, v2

    :cond_5
    :goto_8
    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setAngle(I)V

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setAlive(Z)V

    goto/16 :goto_3

    :cond_6
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animationIndex:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animationIndex:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animationIndex:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animationIndex:I

    iget-object v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v3, v3

    rem-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animationIndex:I

    goto/16 :goto_4

    :cond_7
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinLife:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxLife:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinLife:I

    sub-int/2addr v2, v3

    invoke-static {v2}, Lcom/dchoc/toolkit/MathUtils;->random(I)I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/ParticleObject;->setDuration(I)V

    goto :goto_5

    :cond_8
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    goto :goto_6

    :cond_9
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    goto :goto_7

    :cond_a
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    const/high16 v2, -0x80000000

    if-ne v0, v2, :cond_b

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    :cond_b
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleSpreadStep:I

    add-int/2addr v2, v3

    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    if-ge v2, v3, :cond_c

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    goto :goto_8

    :cond_c
    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    iget v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    if-le v2, v3, :cond_5

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    goto :goto_8

    :cond_d
    move-object v0, v1

    goto/16 :goto_1
.end method

.method private reset()V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    :goto_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/ParticleObject;->setAlive(Z)V

    goto :goto_0

    :cond_0
    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animationIndex:I

    const/high16 v0, -0x80000000

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->currentAngle:I

    iput v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    return-void
.end method

.method private update(III)V
    .locals 5

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    move v4, v0

    move v0, v1

    move v1, v4

    :cond_0
    :goto_0
    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1

    iget-object v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/ParticleObject;->isAlive()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v2, p1}, Lcom/dchoc/spriteobject/ParticleObject;->update(I)V

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/spriteobject/ParticleEmitter;->isActive()Z

    move-result v1

    if-eqz v1, :cond_5

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    if-nez v1, :cond_2

    :goto_1
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_5

    invoke-direct {p0, p2, p3}, Lcom/dchoc/spriteobject/ParticleEmitter;->addParticle(II)V

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->lastEmissionTime:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    if-le v1, v2, :cond_3

    const/4 v1, 0x0

    iput v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->lastEmissionTime:I

    :cond_3
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->lastEmissionTime:I

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    if-lt v1, v2, :cond_5

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    div-int/2addr v1, v2

    if-le v1, v0, :cond_6

    :goto_2
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_4

    invoke-direct {p0, p2, p3}, Lcom/dchoc/spriteobject/ParticleEmitter;->addParticle(II)V

    goto :goto_2

    :cond_4
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->lastEmissionTime:I

    :cond_5
    return-void

    :cond_6
    move v0, v1

    goto :goto_2
.end method


# virtual methods
.method public clone()Lcom/dchoc/spriteobject/ParticleEmitter;
    .locals 5

    const/4 v1, 0x0

    new-instance v2, Lcom/dchoc/spriteobject/ParticleEmitter;

    invoke-direct {v2}, Lcom/dchoc/spriteobject/ParticleEmitter;-><init>()V

    iget-object v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    array-length v0, v0

    invoke-virtual {v2, v0}, Lcom/dchoc/spriteobject/ParticleEmitter;->setMaxParticleCount(I)V

    iget-object v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v0, v0

    new-array v0, v0, [Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    iget-object v3, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v4, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->clone()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v4

    aput-object v4, v3, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->width:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->width:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->height:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->height:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->id:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->id:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->duration:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->duration:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    iput v1, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->lastEmissionTime:I

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    iput-boolean v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    iput-boolean v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->dynamicEmitterPosition:Z

    iput-boolean v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->dynamicEmitterPosition:Z

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->fixedParticleLife:Z

    iput-boolean v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->fixedParticleLife:Z

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeParticleSpread:Z

    iput-boolean v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeParticleSpread:Z

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleSpreadStep:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleSpreadStep:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinLife:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinLife:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxLife:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxLife:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxStartVelocity:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxStartVelocity:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinEndVelocity:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinEndVelocity:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxEndVelocity:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxEndVelocity:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAcceleration:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAcceleration:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityX:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityX:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityY:I

    iput v0, v2, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityY:I

    return-object v2
.end method

.method public bridge synthetic clone()Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/CloneNotSupportedException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/dchoc/spriteobject/ParticleEmitter;->clone()Lcom/dchoc/spriteobject/ParticleEmitter;

    move-result-object v0

    return-object v0
.end method

.method public getAnimationList()[Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getDuration()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->duration:I

    return v0
.end method

.method public getEmissionInterval()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    return v0
.end method

.method public getGravityX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityX:I

    return v0
.end method

.method public getGravityY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityY:I

    return v0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->height:I

    return v0
.end method

.method public getId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->id:I

    return v0
.end method

.method public getMaxParticleCount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    return v0
.end method

.method public getParticleMaxAcceleration()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAcceleration:I

    return v0
.end method

.method public getParticleMaxAngle()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    return v0
.end method

.method public getParticleMaxEndVelocity()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxEndVelocity:I

    return v0
.end method

.method public getParticleMaxLife()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxLife:I

    return v0
.end method

.method public getParticleMaxStartVelocity()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxStartVelocity:I

    return v0
.end method

.method public getParticleMinAcceleration()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    return v0
.end method

.method public getParticleMinAngle()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    return v0
.end method

.method public getParticleMinEndVelocity()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinEndVelocity:I

    return v0
.end method

.method public getParticleMinLife()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinLife:I

    return v0
.end method

.method public getParticleMinStartVelocity()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    return v0
.end method

.method public getParticleSpreadStep()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleSpreadStep:I

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->width:I

    return v0
.end method

.method public getX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    return v0
.end method

.method public hasLiveParticles()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    :cond_0
    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1

    iget-object v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/ParticleObject;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isActive()Z
    .locals 3

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->duration:I

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    iget v2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->duration:I

    if-lt v1, v2, :cond_0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isDrawNewestParticleFirst()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    return v0
.end method

.method public isDynamicEmitterPosition()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->dynamicEmitterPosition:Z

    return v0
.end method

.method public isFixedParticleLife()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->fixedParticleLife:Z

    return v0
.end method

.method public isRandomizeAnimationSelection()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    return v0
.end method

.method public isRandomizeParticleSpread()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeParticleSpread:Z

    return v0
.end method

.method public render(II)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1, p2}, Lcom/dchoc/spriteobject/ParticleObject;->render(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public setAnimations([Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->animations:[Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public setBounds(IIII)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    iput p2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    iput p3, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->width:I

    iput p4, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->height:I

    return-void
.end method

.method public setDrawNewestParticleFirst(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->drawNewestParticleFirst:Z

    return-void
.end method

.method public setDuration(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->duration:I

    return-void
.end method

.method public setDynamicEmitterPosition(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->dynamicEmitterPosition:Z

    return-void
.end method

.method public setElapsedTime(III)V
    .locals 1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lcom/dchoc/spriteobject/ParticleEmitter;->reset()V

    :cond_0
    :goto_0
    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->elapsedTime:I

    sub-int v0, p1, v0

    if-lez v0, :cond_0

    invoke-direct {p0, v0, p2, p3}, Lcom/dchoc/spriteobject/ParticleEmitter;->update(III)V

    goto :goto_0
.end method

.method public setEmissionInterval(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->emissionInterval:I

    return-void
.end method

.method public setFixedParticleLife(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->fixedParticleLife:Z

    return-void
.end method

.method public setGravity(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityX:I

    iput p2, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityY:I

    return-void
.end method

.method public setGravityX(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityX:I

    return-void
.end method

.method public setGravityY(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->gravityY:I

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->height:I

    return-void
.end method

.method public setId(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->id:I

    return-void
.end method

.method public setMaxParticleCount(I)V
    .locals 2

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->maxParticleCount:I

    new-array v0, p1, [Lcom/dchoc/spriteobject/ParticleObject;

    iput-object v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    :goto_0
    add-int/lit8 p1, p1, -0x1

    if-ltz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particles:[Lcom/dchoc/spriteobject/ParticleObject;

    new-instance v1, Lcom/dchoc/spriteobject/ParticleObject;

    invoke-direct {v1}, Lcom/dchoc/spriteobject/ParticleObject;-><init>()V

    aput-object v1, v0, p1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/spriteobject/ParticleEmitter;->reset()V

    return-void
.end method

.method public setParticleMaxAcceleration(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAcceleration:I

    return-void
.end method

.method public setParticleMaxAngle(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxAngle:I

    return-void
.end method

.method public setParticleMaxEndVelocity(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxEndVelocity:I

    return-void
.end method

.method public setParticleMaxLife(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxLife:I

    return-void
.end method

.method public setParticleMaxStartVelocity(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMaxStartVelocity:I

    return-void
.end method

.method public setParticleMinAcceleration(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAcceleration:I

    return-void
.end method

.method public setParticleMinAngle(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinAngle:I

    return-void
.end method

.method public setParticleMinEndVelocity(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinEndVelocity:I

    return-void
.end method

.method public setParticleMinLife(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinLife:I

    return-void
.end method

.method public setParticleMinStartVelocity(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleMinStartVelocity:I

    return-void
.end method

.method public setParticleSpreadStep(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->particleSpreadStep:I

    return-void
.end method

.method public setRandomizeAnimationSelection(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeAnimationSelection:Z

    return-void
.end method

.method public setRandomizeParticleSpread(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->randomizeParticleSpread:Z

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->width:I

    return-void
.end method

.method public setX(I)I
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    return p1
.end method

.method public setY(I)I
    .locals 0

    iput p1, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    return p1
.end method

.method public translate(II)V
    .locals 1

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->x:I

    iget v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    add-int/2addr v0, p2

    iput v0, p0, Lcom/dchoc/spriteobject/ParticleEmitter;->y:I

    return-void
.end method
