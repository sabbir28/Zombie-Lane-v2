.class public final Lcom/dchoc/hud/HUDCounter;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final TYPE_AMMO:I = 0x4

.field public static final TYPE_BRICKS:I = 0x3

.field public static final TYPE_CASH:I = 0x1

.field public static final TYPE_COINS:I = 0x0

.field public static final TYPE_FOOD:I = 0x2

.field public static final TYPE_NONE:I = -0x1


# instance fields
.field private mBackground:Lcom/dchoc/hud/HUDImage;

.field private mCounterType:I

.field private mInteger:Lcom/dchoc/hud/HUDInteger;

.field private mRefDimensions:[I


# direct methods
.method public constructor <init>(IIIIB)V
    .locals 1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput v0, p0, Lcom/dchoc/hud/HUDCounter;->mCounterType:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    iput p1, p0, Lcom/dchoc/hud/HUDCounter;->mCounterType:I

    iput-byte p5, p0, Lcom/dchoc/hud/HUDCounter;->mTooltipType:B

    invoke-direct {p0, p2, p3, p4}, Lcom/dchoc/hud/HUDCounter;->init(III)V

    return-void
.end method

.method public constructor <init>(IILcom/dchoc/spriteobject/CollisionBox;)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput v0, p0, Lcom/dchoc/hud/HUDCounter;->mCounterType:I

    const/4 v0, 0x4

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    iput p1, p0, Lcom/dchoc/hud/HUDCounter;->mCounterType:I

    if-eqz p3, :cond_0

    invoke-virtual {p3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-direct {p0, p2, v0, v1}, Lcom/dchoc/hud/HUDCounter;->init(III)V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0, p2, v1, v1}, Lcom/dchoc/hud/HUDCounter;->init(III)V

    goto :goto_0
.end method

.method private init(III)V
    .locals 3

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iput p2, p0, Lcom/dchoc/hud/HUDCounter;->mPosX:I

    iput p3, p0, Lcom/dchoc/hud/HUDCounter;->mPosY:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDCounter;->mIsVisible:Z

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    const v1, 0x10031

    const v2, 0x10029

    invoke-direct {v0, v1, v2}, Lcom/dchoc/hud/HUDInteger;-><init>(II)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCounter;->setRefDimensions()V

    return-void
.end method

.method private setRefDimensions()V
    .locals 7

    const/4 v6, 0x1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getX()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getY()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v4, v6}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v3, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v2, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    :cond_0
    iget-object v4, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v5, 0x0

    aput v3, v4, v5

    iget-object v3, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    aput v2, v3, v6

    iget-object v2, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v3, 0x2

    aput v1, v2, v3

    iget-object v1, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v2, 0x3

    aput v0, v1, v2

    return-void
.end method

.method private setValue(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 5

    const/4 v4, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    iget v0, p0, Lcom/dchoc/hud/HUDCounter;->mCounterType:I

    packed-switch v0, :pswitch_data_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public getDestinationPositionForLootX()I
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getX()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public getDestinationPositionForLootY()I
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->getY()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/hud/HUDCounter;->mBackground:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    return v0
.end method

.method public isInside(II)Z
    .locals 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    aget v2, v2, v1

    iget-object v3, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    aget v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v5, 0x2

    aget v4, v4, v5

    iget-object v5, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v6, 0x3

    aget v5, v5, v6

    if-lt p1, v2, :cond_0

    add-int/2addr v2, v4

    if-gt p1, v2, :cond_0

    if-lt p2, v3, :cond_0

    add-int v2, v3, v5

    if-gt p2, v2, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDCounter;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDCounter;->mCounterType:I

    packed-switch v0, :pswitch_data_0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    goto :goto_0

    :pswitch_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getStone()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCounter;->setValue(I)V

    goto :goto_1

    :pswitch_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCounter;->setValue(I)V

    goto :goto_1

    :pswitch_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCounter;->setValue(I)V

    goto :goto_1

    :pswitch_3
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCounter;->setValue(I)V

    goto :goto_1

    :pswitch_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCurrentAmmo()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDCounter;->setValue(I)V

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 6

    const/4 v2, 0x1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/windows/WindowTooltip;->isEnableTooltips()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDCounter;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    invoke-virtual {p1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v1, 0x0

    aget v1, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    aget v2, v0, v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v3, 0x2

    aget v3, v0, v3

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mRefDimensions:[I

    const/4 v4, 0x3

    aget v4, v0, v4

    iget-byte v5, p0, Lcom/dchoc/hud/HUDCounter;->mTooltipType:B

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/hud/HUDCounter;->createTooltip(IIIII)V

    goto :goto_0
.end method

.method public setAnimated(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDCounter;->mInteger:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->setAnimated(Z)V

    return-void
.end method

.method public setTooltipType(B)V
    .locals 0

    iput-byte p1, p0, Lcom/dchoc/hud/HUDCounter;->mTooltipType:B

    return-void
.end method
