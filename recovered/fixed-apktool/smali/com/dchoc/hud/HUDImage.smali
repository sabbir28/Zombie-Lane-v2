.class public final Lcom/dchoc/hud/HUDImage;
.super Lcom/dchoc/hud/HUDObject;


# instance fields
.field private mBoxHeight:I

.field private mBoxWidth:I

.field private mClipBox:Lcom/dchoc/spriteobject/CollisionBox;

.field private mColorModification:I

.field private mFrame:I

.field private mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

.field private mScaleFactor:F

.field private mSprite:Lcom/dchoc/spriteobject/SpriteObject;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public constructor <init>(III)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0, p2, p3}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    return-void
.end method

.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mBoxWidth:I

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mBoxHeight:I

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    iput-object p1, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    iput-object p1, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0, p2, p3}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/spriteobject/CollisionBox;I)V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    iput v1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    iput-object p1, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mBoxWidth:I

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mBoxHeight:I

    iput p3, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 14

    const/4 v13, 0x0

    const/4 v12, -0x1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDImage;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDImage;->getX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDImage;->getY()I

    move-result v0

    iget-byte v2, p0, Lcom/dchoc/hud/HUDImage;->mCenterType:B

    packed-switch v2, :pswitch_data_0

    :goto_1
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    if-eq v2, v12, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_2
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    cmpl-float v2, v2, v13

    if-lez v2, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    iget v4, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/opengl/OGLParameters;->setScale(FF)V

    :cond_3
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    if-ne v2, v12, :cond_d

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    :cond_4
    :goto_2
    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v7

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mClipBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v2, :cond_9

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v8

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mClipBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mClipBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    if-lt v4, v1, :cond_5

    sub-int v10, v4, v1

    sub-int/2addr v3, v10

    :cond_5
    if-lt v5, v0, :cond_6

    sub-int v10, v5, v0

    sub-int/2addr v2, v10

    :cond_6
    add-int v10, v8, v3

    if-le v10, v4, :cond_0

    add-int v10, v9, v2

    if-le v10, v5, :cond_0

    add-int v10, v8, v3

    add-int v11, v4, v6

    if-le v10, v11, :cond_7

    add-int v3, v4, v6

    sub-int/2addr v3, v8

    :cond_7
    add-int v10, v9, v2

    add-int v11, v5, v7

    if-le v10, v11, :cond_8

    add-int v2, v5, v7

    sub-int/2addr v2, v9

    :cond_8
    if-lez v3, :cond_9

    if-lez v2, :cond_9

    invoke-static {v8, v9, v3, v2}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_9
    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mClipBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_a

    invoke-static {v4, v5, v6, v7}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_a
    iget v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    cmpl-float v0, v0, v13

    if-lez v0, :cond_b

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_b
    iget v0, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    if-eq v0, v12, :cond_c

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_c
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDImage;->drawDebug()V

    goto/16 :goto_0

    :pswitch_0
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mBoxWidth:I

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    goto/16 :goto_1

    :pswitch_1
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mBoxHeight:I

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v0, v2

    goto/16 :goto_1

    :pswitch_2
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mBoxWidth:I

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mBoxHeight:I

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v0, v2

    goto/16 :goto_1

    :cond_d
    iget v2, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameCount()I

    move-result v3

    if-ge v2, v3, :cond_4

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    iget v3, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    goto/16 :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public drawDebug()V
    .locals 4

    invoke-super {p0}, Lcom/dchoc/hud/HUDObject;->drawDebug()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    const v0, 0xff00ff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDImage;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDImage;->getY()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_0
    return-void
.end method

.method public freeImages()V
    .locals 1

    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    return-void
.end method

.method public getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFrameCount()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getFrameCount()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getHeight()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getPivotX()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getPivotY()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public getScaleRatio()F
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public isEmpty()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setAlpha(F)V
    .locals 2

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float/2addr v0, p1

    float-to-int v0, v0

    shl-int/lit8 v0, v0, 0x18

    const v1, 0x808080

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    return-void
.end method

.method public setAnimation(IIZ)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    :cond_0
    return-void
.end method

.method public setAnimationFrame(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDImage;->mFrame:I

    return-void
.end method

.method public setClipRectangle(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDImage;->mClipBox:Lcom/dchoc/spriteobject/CollisionBox;

    return-void
.end method

.method public setImage(I)V
    .locals 1

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public setImage(Lcom/dchoc/spriteobject/SpriteObject;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    return-void
.end method

.method public setScaleBox(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 4

    const/4 v1, 0x0

    const/high16 v3, 0x3f800000    # 1.0f

    iput-object p1, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDImage;->mSprite:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v3

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDImage;->mScaleBox:Lcom/dchoc/spriteobject/CollisionBox;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, v3

    div-float v0, v2, v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDImage;->setScaleRatio(F)V

    goto :goto_0
.end method

.method public setScaleRatio(F)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDImage;->mScaleFactor:F

    return-void
.end method

.method public setSemitransparent(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const v0, 0x3e4ccccd    # 0.2f

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDImage;->setAlpha(F)V

    :goto_0
    return-void

    :cond_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/hud/HUDImage;->mColorModification:I

    goto :goto_0
.end method
