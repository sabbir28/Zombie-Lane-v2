.class public Lcom/dchoc/hud/HUDOptionButton;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final STATE_DISABLED:I = 0x4

.field public static final STATE_PRESSED:I = 0x2

.field public static final STATE_PRESSING:I = 0x1

.field public static final STATE_UNPRESSED:I = 0x0

.field public static final STATE_UNPRESSING:I = 0x3


# instance fields
.field private mBox:Lcom/dchoc/spriteobject/CollisionBox;

.field private mFont:Lcom/dchoc/imagefont/ImageFont;

.field private mId:I

.field private mImage:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLabel:Ljava/lang/String;

.field private mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

.field private mState:I


# direct methods
.method public constructor <init>(IIII[Lcom/dchoc/hud/HUDOptionButton;)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10491

    if-ne p1, v0, :cond_1

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mFont:Lcom/dchoc/imagefont/ImageFont;

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    iput p2, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    iput p3, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    iput p4, p0, Lcom/dchoc/hud/HUDOptionButton;->mId:I

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDOptionButton;->mIsVisible:Z

    iput-object p5, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    return-void

    :cond_1
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mFont:Lcom/dchoc/imagefont/ImageFont;

    goto :goto_0
.end method

.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;I[Lcom/dchoc/hud/HUDOptionButton;)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-direct {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10491

    if-ne p1, v0, :cond_1

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mFont:Lcom/dchoc/imagefont/ImageFont;

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    iput p3, p0, Lcom/dchoc/hud/HUDOptionButton;->mId:I

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDOptionButton;->mIsVisible:Z

    iput-object p4, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    return-void

    :cond_1
    const/4 v0, -0x1

    if-ne p1, v0, :cond_0

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mFont:Lcom/dchoc/imagefont/ImageFont;

    goto :goto_0
.end method

.method private setState(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public disable()V
    .locals 1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    return-void
.end method

.method public draw()V
    .locals 7

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    :goto_1
    iget v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    packed-switch v3, :pswitch_data_0

    :goto_2
    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    add-int/2addr v3, v2

    iget v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    add-int/2addr v4, v0

    invoke-virtual {v1, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mLabel:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mFont:Lcom/dchoc/imagefont/ImageFont;

    iget-object v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mLabel:Ljava/lang/String;

    iget v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    add-int/2addr v4, v2

    iget-object v5, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v4, v5

    iget v5, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    add-int/2addr v5, v0

    iget-object v6, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    iget-object v6, p0, Lcom/dchoc/hud/HUDOptionButton;->mFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v6}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    const/16 v6, 0x21

    invoke-virtual {v1, v3, v4, v5, v6}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :cond_2
    sget-boolean v1, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v0, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    goto :goto_0

    :pswitch_0
    iget-object v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto :goto_2

    :pswitch_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto :goto_2

    :pswitch_2
    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto :goto_2

    :cond_3
    move v0, v1

    move v2, v1

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public enable()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    return-void
.end method

.method public getImage()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mImage:Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public isDisabled()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isPressed()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 7

    const/4 v1, 0x0

    const/4 v6, 0x1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    :goto_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v3

    packed-switch v3, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    iget v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    if-nez v3, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v3

    iget v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    add-int/2addr v4, v2

    iget-object v5, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    add-int/2addr v4, v5

    if-lt v3, v4, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v3

    iget v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosX:I

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v2, v4

    iget-object v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    add-int/2addr v2, v4

    if-gt v3, v2, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    add-int/2addr v3, v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v3, v4

    if-lt v2, v3, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mPosY:I

    add-int/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/hud/HUDOptionButton;->mBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int/2addr v0, v3

    if-gt v2, v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    if-eqz v0, :cond_2

    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v0, v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOptionButton;->unpress()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    invoke-direct {p0, v6}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    :cond_3
    invoke-virtual {p1, v6}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    :pswitch_2
    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    const/4 v2, 0x3

    if-ne v0, v2, :cond_4

    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mId:I

    invoke-direct {p0, v1}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    invoke-virtual {p1, v6}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    if-ne v0, v6, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mParent:Lcom/dchoc/hud/HUDObject;

    iget v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mId:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    :cond_5
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    const v0, 0x7f040027

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    invoke-virtual {p1, v6}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto/16 :goto_0

    :cond_6
    move v0, v1

    move v2, v1

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public press()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDOptionButton;->isDisabled()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDOptionButton;->mNeighbors:[Lcom/dchoc/hud/HUDOptionButton;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDOptionButton;->unpress()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    return-void
.end method

.method public setText(I)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mLabel:Ljava/lang/String;

    return-void
.end method

.method public setText(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDOptionButton;->mLabel:Ljava/lang/String;

    return-void
.end method

.method public unpress()V
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDOptionButton;->mState:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDOptionButton;->setState(I)V

    :cond_0
    return-void
.end method
