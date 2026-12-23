.class public Lcom/dchoc/hud/HUDButtonOnOff;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final OFF:Ljava/lang/String; = "off"

.field private static final ON:Ljava/lang/String; = "on"

.field public static final STATE_OFF:I = 0x1

.field public static final STATE_ON:I


# instance fields
.field private mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mDrawText:Z

.field private mLocked:Z

.field private mState:I

.field private mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;


# direct methods
.method public constructor <init>(IIIIZ)V
    .locals 2

    const/4 v1, 0x0

    const/16 v0, 0xb

    invoke-direct {p0, v0, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    invoke-virtual {p0, p2, p3}, Lcom/dchoc/hud/HUDButtonOnOff;->setPosition(II)V

    iput-boolean p5, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mDrawText:Z

    invoke-static {p4}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iput v1, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mLocked:Z

    return-void
.end method

.method private switchState()V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    goto :goto_0
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 5

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->getX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->getY()I

    move-result v2

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationCount()I

    move-result v0

    iget v3, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    if-lt v0, v3, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mDrawText:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    invoke-static {v0}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    iget v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    if-nez v0, :cond_3

    const/16 v0, 0xa1d

    :goto_2
    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    div-int/lit8 v4, v4, 0x3

    add-int/2addr v1, v4

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    sub-int/2addr v2, v4

    const/16 v4, 0x14

    invoke-virtual {v3, v0, v1, v2, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto :goto_1

    :cond_3
    const/16 v0, 0xa1e

    goto :goto_2
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    return v0
.end method

.method public isInside(II)Z
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->getX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v4, v1

    if-lt p1, v4, :cond_0

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v1, v4

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    add-int/2addr v1, v4

    if-gt p1, v1, :cond_0

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v1, v2

    if-lt p2, v1, :cond_0

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    add-int/2addr v1, v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    if-gt p2, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isLocked()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mLocked:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 4

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mLocked:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->isInside(II)Z

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getInitialY()I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->isInside(II)Z

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v2

    if-nez v2, :cond_2

    if-eqz v0, :cond_2

    const v0, 0x7f040026

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v2

    if-ne v2, v3, :cond_3

    if-eqz v1, :cond_3

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :cond_3
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_4

    if-eqz v0, :cond_4

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :cond_4
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDButtonOnOff;->switchState()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mParent:Lcom/dchoc/hud/HUDObject;

    iget v1, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mId:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    if-eqz v0, :cond_6

    iget v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    if-nez v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v1, "on"

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->setValue(Ljava/lang/String;)V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->trackEvent()V

    :cond_6
    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :cond_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    const-string v1, "off"

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;->setValue(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public setLocked(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mLocked:Z

    return-void
.end method

.method public setState(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mState:I

    return-void
.end method

.method public setStatus(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDButtonOnOff;->setState(I)V

    return-void

    :cond_0
    const/4 v0, 0x1

    goto :goto_0
.end method

.method public setTrackingEvent(Ljava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    invoke-direct {v0, p1}, Lcom/dchoc/idead/tracking/ButtonPressedEvent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDButtonOnOff;->mTrackinEvent:Lcom/dchoc/idead/tracking/ButtonPressedEvent;

    return-void
.end method
