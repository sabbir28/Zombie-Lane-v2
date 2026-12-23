.class public final Lcom/dchoc/hud/HUDOrangeLabel;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final MODE_CLICK_HERE:I = 0x2

.field public static final MODE_NEW:I = 0x0

.field public static final MODE_NEW_MESSAGE:I = 0x3

.field public static final MODE_NEW_TIP:I = 0x4

.field public static final MODE_PROGRESS:I = 0x1

.field public static final MODE_RETURN_HOME:I = 0x5

.field private static final TEXT_IDS:[I


# instance fields
.field private mAnimatedOffsetX:I

.field private mCurrentColorModification:I

.field private mCurrentMode:I

.field private mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mMissionLogArrowMovement:Lcom/dchoc/spriteobject/SpriteObject;

.field private orangeRect:Lcom/dchoc/hud/RoundRectangle;

.field private smTexts:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/hud/HUDOrangeLabel;->TEXT_IDS:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x685
        0x689
        0x8f
        0x687
        0x686
        0xa83
    .end array-data
.end method

.method public constructor <init>(Lcom/dchoc/hud/HUDObject;Z)V
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x18

    invoke-direct {p0, v2}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDOrangeLabel;->setParent(Lcom/dchoc/hud/HUDObject;)V

    if-eqz p2, :cond_0

    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x10127

    invoke-direct {v2, v3, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowMovement:Lcom/dchoc/spriteobject/SpriteObject;

    :goto_0
    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x100ed

    invoke-direct {v2, v3, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v2, v1, v1, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v2, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    new-instance v2, Lcom/dchoc/hud/RoundRectangle;

    const/4 v3, 0x5

    invoke-direct {v2, v3}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2, p0}, Lcom/dchoc/hud/RoundRectangle;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    if-nez p2, :cond_1

    :goto_1
    invoke-virtual {v2, v0}, Lcom/dchoc/hud/RoundRectangle;->setMirror(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->getLeftBorderHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mHeight:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDOrangeLabel;->setVisible(Z)V

    return-void

    :cond_0
    new-instance v2, Lcom/dchoc/spriteobject/SpriteObject;

    const v3, 0x13b66

    invoke-direct {v2, v3, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(IZI)V

    iput-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowMovement:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method private recalculate()V
    .locals 7

    const/4 v6, 0x6

    const/4 v5, 0x0

    const/4 v4, 0x1

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDOrangeLabel;->TEXT_IDS:[I

    iget v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    aget v1, v1, v2

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v2, Lcom/dchoc/hud/HUDOrangeLabel;->TEXT_IDS:[I

    iget v3, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    aget v2, v2, v3

    invoke-virtual {v1, v2, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getLeftBorderHeight()I

    move-result v2

    invoke-virtual {v1, v5, v5, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(IIII)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1}, Lcom/dchoc/hud/RoundRectangle;->getLeftBorderWidth()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getRightBorderWidth()I

    move-result v2

    add-int/2addr v1, v2

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mWidth:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    iget v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mWidth:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setWidth(I)V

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

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->getLeftBorderWidth()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1}, Lcom/dchoc/hud/RoundRectangle;->getRightBorderWidth()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x6

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    sget-object v2, Lcom/dchoc/hud/HUDOrangeLabel;->TEXT_IDS:[I

    iget v3, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    aget v2, v2, v3

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mWidth:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    iget v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mWidth:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setWidth(I)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentColorModification:I

    invoke-virtual {v0, v1}, Lcom/dchoc/opengl/OGLParameters;->setColorModification(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->isHighlighted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->isHighlighted()Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const v0, -0x449f9fa0

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    iget v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mAnimatedOffsetX:I

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/RoundRectangle;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    const v1, 0xff00

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->drawDebug(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->orangeRect:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1}, Lcom/dchoc/hud/RoundRectangle;->getLeftBorderWidth()I

    move-result v1

    iget v2, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mAnimatedOffsetX:I

    add-int/2addr v1, v2

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    const v1, 0xff00ff

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->drawDebug(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->isHighlighted()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->isHighlighted()Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_4
    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto/16 :goto_0
.end method

.method public isInside(II)Z
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentColorModification:I

    const v1, 0x808080

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1, p2}, Lcom/dchoc/hud/HUDObject;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->isVisible()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentColorModification:I

    const v1, 0x808080

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDObject;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->smTexts:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowMovement:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowMovement:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowMovement:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v3, v1, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mAnimatedOffsetX:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentColorModification:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v2, v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setVisible(Z)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public notifyChildResize(Lcom/dchoc/hud/HUDObject;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->recalculate()V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setMode(I)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput p1, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mCurrentMode:I

    iget-object v0, p0, Lcom/dchoc/hud/HUDOrangeLabel;->mMissionLogArrowAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1, v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    invoke-virtual {p0, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setVisible(Z)V

    invoke-direct {p0}, Lcom/dchoc/hud/HUDOrangeLabel;->recalculate()V

    goto :goto_0
.end method
