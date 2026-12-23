.class public final Lcom/dchoc/hud/HUDRewardsPanel;
.super Lcom/dchoc/hud/HUDObject;


# instance fields
.field private mBoundsCollisionBox:Lcom/dchoc/spriteobject/CollisionBox;

.field private mFullWidth:I

.field private mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

.field private mIconCount:I

.field private mIconHeightMax:I

.field private mIconText:[Ljava/lang/String;

.field private mIconY:I

.field private mTextFont:Lcom/dchoc/imagefont/ImageFont;

.field private mTextY:I


# direct methods
.method public constructor <init>(Lcom/dchoc/spriteobject/CollisionBox;[Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/imagefont/ImageFont;)V
    .locals 3

    const/16 v0, 0xf

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput-object p2, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    iput-object p1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mBoundsCollisionBox:Lcom/dchoc/spriteobject/CollisionBox;

    iput-object p3, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconHeightMax:I

    iget-object v2, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v2, v2, v0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v2

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconHeightMax:I

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    array-length v0, v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public addIcon(ILjava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    aput-object p2, v0, p1

    iget v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconCount:I

    iget v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mFullWidth:I

    iget-object v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v1, v1, p1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mFullWidth:I

    return-void
.end method

.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 8

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDRewardsPanel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    :goto_0
    iget v3, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconY:I

    add-int/2addr v3, v0

    iget v4, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mTextY:I

    add-int/2addr v4, v0

    iget v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconCount:I

    const/4 v5, 0x1

    if-le v0, v5, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mBoundsCollisionBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iget v5, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconCount:I

    add-int/lit8 v5, v5, -0x1

    div-int/2addr v0, v5

    :goto_1
    iget-object v5, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mBoundsCollisionBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    add-int/2addr v2, v5

    div-int/lit8 v5, v0, 0x2

    add-int/2addr v2, v5

    :goto_2
    iget-object v5, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    array-length v5, v5

    if-ge v1, v5, :cond_0

    iget-object v5, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    aget-object v5, v5, v1

    if-eqz v5, :cond_2

    iget-object v5, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconAnim:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v5, v5, v1

    invoke-virtual {v5, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v5, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v6, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    aget-object v6, v6, v1

    const/16 v7, 0x11

    invoke-virtual {v5, v6, v2, v4, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    add-int/2addr v2, v0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    move v0, v1

    goto :goto_1

    :cond_4
    move v0, v1

    move v2, v1

    goto :goto_0
.end method

.method public endAddingIcons()V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mBoundsCollisionBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mBoundsCollisionBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconHeightMax:I

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mTextFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v2}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iget v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconHeightMax:I

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconY:I

    iget v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconY:I

    iget v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconHeightMax:I

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mTextY:I

    return-void
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public startAddingIcons()V
    .locals 4

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    iget-object v2, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconText:[Ljava/lang/String;

    const/4 v3, 0x0

    aput-object v3, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mIconCount:I

    iput v1, p0, Lcom/dchoc/hud/HUDRewardsPanel;->mFullWidth:I

    return-void
.end method
