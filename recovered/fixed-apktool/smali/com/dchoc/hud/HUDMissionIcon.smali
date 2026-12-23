.class public final Lcom/dchoc/hud/HUDMissionIcon;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final SHARP:Ljava/lang/String; = "#"


# instance fields
.field private mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

.field private mHighlightTimer:I

.field private mIsExpandable:Z

.field private mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

.field private mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

.field private mNewLabel:Lcom/dchoc/hud/HUDImage;

.field private mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 4

    const/4 v2, 0x0

    const/16 v0, 0x16

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const v0, 0x100cf

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mWidth:I

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHeight:I

    new-instance v0, Lcom/dchoc/hud/HUDOrangeLabel;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lcom/dchoc/hud/HUDOrangeLabel;-><init>(Lcom/dchoc/hud/HUDObject;Z)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    iget v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mWidth:I

    iget v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHeight:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDOrangeLabel;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setPosition(II)V

    return-void
.end method

.method private init()V
    .locals 6

    const/4 v5, -0x2

    const/4 v4, 0x0

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mPosX:I

    iget v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mWidth:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mPosY:I

    iget v3, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHeight:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mPosX:I

    iget v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mWidth:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mPosY:I

    iget v3, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHeight:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4, v5, v4}, Lcom/dchoc/hud/HUDImage;->setAnimation(IIZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x100c0

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v4, v1, v4}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimation(IIZ)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x1012e

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    iget v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mWidth:I

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4, v5, v4}, Lcom/dchoc/hud/HUDImage;->setAnimation(IIZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private setModeForLabel(Lcom/dchoc/idead/missions/Mission;)Z
    .locals 4

    const/4 v1, 0x0

    const/4 v0, 0x1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v2

    const/16 v3, 0x95f

    if-ne v2, v3, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setMode(I)V

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->isNew()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDOrangeLabel;->setMode(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->isObjectiveCompleted()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDOrangeLabel;->setMode(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v2

    if-ne v2, v0, :cond_3

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDOrangeLabel;->setMode(I)V

    goto :goto_0

    :cond_3
    move v0, v1

    goto :goto_0
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public doAction()V
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsExpandable:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDOrangeLabel;->setVisible(Z)V

    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x95f

    if-ne v0, v1, :cond_1

    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDMissions;->removeMission(Lcom/dchoc/idead/missions/Mission;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->openMission(Lcom/dchoc/idead/missions/Mission;)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->executeIntroEvent()V

    :goto_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->resetNew()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->resetObjectiveCompleted()V

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->openMission(Lcom/dchoc/idead/missions/Mission;)V

    goto :goto_1
.end method

.method public draw()V
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissionIcon;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getType()B

    move-result v0

    if-ne v0, v6, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getElapsedTime()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v5}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v2

    invoke-virtual {v0, v6, v1, v5}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v3

    const/4 v4, 0x4

    invoke-virtual {v0, v4, v1, v5}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/dchoc/opengl/OGLParameters;->setColorModification(I)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getParameters()Lcom/dchoc/opengl/OGLParameters;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Lcom/dchoc/opengl/OGLParameters;->setScaleInt(II)V

    :cond_1
    :goto_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsExpandable:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOrangeLabel;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->isFinishedAnimation()Z

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getType()B

    move-result v0

    if-ne v0, v6, :cond_9

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_3
    :goto_3
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissionIcon;->drawDebug()V

    goto :goto_0

    :cond_4
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const v0, -0x449f9fa0

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    :cond_6
    :goto_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x95f

    if-ne v0, v1, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    :cond_7
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isNew()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    goto :goto_2

    :cond_8
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    goto :goto_4

    :cond_9
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    goto :goto_3
.end method

.method public freeImages()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->freeImages()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->freeImages()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->freeImages()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->freeImages()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDOrangeLabel;->freeImages()V

    return-void
.end method

.method public getMission()Lcom/dchoc/idead/missions/Mission;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    return-object v0
.end method

.method public isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDObject;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDOrangeLabel;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 3

    const/4 v1, 0x3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissionIcon;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsExpandable:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getType()B

    move-result v0

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    check-cast v0, Lcom/dchoc/hud/HUDMissions;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissions;->getMissions()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x2

    move v1, v0

    :goto_1
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDMissionIcon;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMissionIcon;->getMission()Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDMissionIcon;->setModeForLabel(Lcom/dchoc/idead/missions/Mission;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_2
    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDImage;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDImage;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mAnimationIntro:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mNewLabel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDImage;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mLabel:Lcom/dchoc/hud/HUDOrangeLabel;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDOrangeLabel;->logicUpdate(I)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHighlightTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHighlightTimer:I

    iget v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHighlightTimer:I

    const/16 v1, 0x3e8

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    goto :goto_0

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_4
    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getType()B

    move-result v0

    if-eq v0, v1, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDMissionIcon;->setModeForLabel(Lcom/dchoc/idead/missions/Mission;)Z

    goto :goto_2
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    iput v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHighlightTimer:I

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    invoke-virtual {p1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_1
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDMissionIcon;->doAction()V

    invoke-virtual {p1, v2}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_2
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDMissionIcon;->isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsHighlighted:Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_2
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public setExpandable(Z)V
    .locals 3

    const v2, 0x13a8c

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mIsExpandable:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-direct {p0}, Lcom/dchoc/hud/HUDMissionIcon;->init()V

    return-void
.end method

.method public setOptions(Lcom/dchoc/idead/missions/Mission;)V
    .locals 5

    const/4 v3, 0x0

    const/4 v4, 0x1

    iput-object p1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMission:Lcom/dchoc/idead/missions/Mission;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getIconID()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconAccepted:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v1, 0x95f

    if-ne v0, v1, :cond_1

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x109f4

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getSurvivalTips()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "#"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x6

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    iget v1, p0, Lcom/dchoc/hud/HUDMissionIcon;->mPosX:I

    iget v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mWidth:I

    iget-object v3, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDAutoTextField;->getY()I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDMissionIcon;->mHeight:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mSurvivalTip:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    :cond_0
    :goto_0
    invoke-direct {p0}, Lcom/dchoc/hud/HUDMissionIcon;->init()V

    return-void

    :cond_1
    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getIntroIconID()I

    move-result v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDMissionIcon;->mMissionIconIntro:Lcom/dchoc/hud/HUDImage;

    goto :goto_0
.end method
