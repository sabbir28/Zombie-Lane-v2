.class public Lcom/dchoc/windows/WindowNpcMonolog;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final COLLISION_ID_BUBBLE:I = 0x3

.field private static final COLLISION_ID_BUTTON:I = 0x1

.field private static final COLLISION_ID_CORNER:I = 0x2

.field private static final COLLISION_ID_TEXT:I = 0x0

.field public static final NPC_DAISY:I = 0xc21

.field public static final NPC_DYSON:I = 0xcaa

.field public static final NPC_FRANK:I = 0xb35

.field public static final NPC_JERRY:I = 0xb36

.field public static final NPC_KEVIN:I = 0xbc6

.field public static final NPC_NONE:I = -0x1

.field public static final NPC_PHONE:I = 0xb34

.field public static final NPC_ROB:I = 0x327

.field public static final NPC_ROB_SHOTGUN:I = 0xb3a


# instance fields
.field private mBubbleInitialWidth:I

.field private mBubbleWidth:I

.field private mButtonOK:Lcom/dchoc/hud/HUDButton;

.field private mDaisyAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mDialogPointerAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mDialogTextBGInitialHeight:I

.field private mDialogTextBGInitialWidth:I

.field private mDysonAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFlipNPC:Z

.field private mFrankAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mJerryAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mKevinAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mMarginHeight:I

.field private mMarginWidth:I

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mNPC:I

.field private mPhoneAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mRobAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mRobShotgunAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextMargin:I

.field private mUseWideBubble:Z


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v5, 0x3

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mNPC:I

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x59d8

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v5}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDButton;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    const v0, 0x1056b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mRobAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1057f

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mRobShotgunAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10c93

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPhoneAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10563

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFrankAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x105f9

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mJerryAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10be9

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10bed

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogPointerAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ecc

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mKevinAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ed0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDaisyAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x14081

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDysonAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iput-boolean v3, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mUseWideBubble:Z

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    iput v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleWidth:I

    iget v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleWidth:I

    iput v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleInitialWidth:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    sub-int v0, v2, v0

    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mTextMargin:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogTextBGInitialWidth:I

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogTextBGInitialHeight:I

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogTextBGInitialWidth:I

    iget v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogTextBGInitialHeight:I

    invoke-direct {v0, v3, v3, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginHeight:I

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginWidth:I

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private getNpcAnimation()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mNPC:I

    sparse-switch v0, :sswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :sswitch_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mRobAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mRobShotgunAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPhoneAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFrankAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_4
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mJerryAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_5
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mKevinAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_6
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDaisyAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    :sswitch_7
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDysonAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        0x327 -> :sswitch_0
        0xb34 -> :sswitch_2
        0xb35 -> :sswitch_3
        0xb36 -> :sswitch_4
        0xb3a -> :sswitch_1
        0xbc6 -> :sswitch_5
        0xc21 -> :sswitch_6
        0xcaa -> :sswitch_7
    .end sparse-switch
.end method

.method private updateButtonPosition()V
    .locals 5

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    iget v3, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleWidth:I

    iget v4, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleInitialWidth:I

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    add-int/2addr v0, v3

    iget-object v3, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v3

    iget v4, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginHeight:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    sub-int v1, v3, v1

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    const/16 v0, 0x59d8

    if-ne p1, v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->close()V

    sget v0, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    if-lez v0, :cond_0

    const/16 v0, 0x14

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/TapjoyWrapper;->awardedPoints:I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMission:Lcom/dchoc/idead/missions/Mission;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->introEventFinished()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->hasIntroEvent()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->openMission(Lcom/dchoc/idead/missions/Mission;)V

    :cond_1
    return-void
.end method

.method public draw()V
    .locals 8

    const/4 v7, 0x1

    const/4 v5, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->drawSpotlight()V

    :goto_0
    iget v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleWidth:I

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v3

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getY()I

    move-result v1

    iget v4, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginHeight:I

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static/range {v0 .. v6}, Lcom/dchoc/hud/HUDBubble;->drawBubbleBackground(IIIILcom/dchoc/spriteobject/SpriteObject;ZF)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getNpcAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-boolean v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFlipNPC:Z

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogPointerAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getX()I

    move-result v3

    add-int/2addr v3, v2

    int-to-float v3, v3

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getY()I

    move-result v4

    iget v6, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginHeight:I

    add-int/2addr v4, v6

    int-to-float v4, v4

    invoke-virtual {v1, v3, v4, v7}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getX()I

    move-result v1

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_0
    :goto_1
    iput-boolean v5, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFadeBackground:Z

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    return-void

    :cond_1
    iput-boolean v7, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFadeBackground:Z

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->fadeBackground()V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogPointerAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getX()I

    move-result v2

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getY()I

    move-result v3

    iget v4, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginHeight:I

    add-int/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getX()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginWidth:I

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_1
.end method

.method public getHeight()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v0

    iget v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginHeight:I

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    return v0
.end method

.method public logicUpdate(I)V
    .locals 1

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getNpcAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->getNpcAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->logicUpdate(I)V

    :cond_0
    return-void
.end method

.method public setMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMission:Lcom/dchoc/idead/missions/Mission;

    return-void
.end method

.method public setModal(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mIsModal:Z

    return-void
.end method

.method public setNPC(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mNPC:I

    return-void
.end method

.method public setPosition(II)V
    .locals 4

    const/4 v1, 0x0

    iput p1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPosX:I

    iput p2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPosY:I

    iget v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPosX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    iget v3, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mMarginWidth:I

    add-int/2addr v2, v3

    if-le v0, v2, :cond_1

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFlipNPC:Z

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mFlipNPC:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPosX:I

    iget-object v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v2

    sub-int/2addr v0, v2

    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mPosX:I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mDialogAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->updateButtonPosition()V

    return-void

    :cond_1
    move v0, v1

    goto :goto_0
.end method

.method public setText(Ljava/lang/String;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x50

    if-ge v0, v1, :cond_0

    const/4 v0, 0x4

    :goto_0
    iget-object v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-static {v0}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowNpcMonolog;->updateButtonPosition()V

    return-void

    :cond_0
    const/4 v0, 0x3

    goto :goto_0
.end method

.method public setWideBubble(Z)V
    .locals 3

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mUseWideBubble:Z

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mUseWideBubble:Z

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mUseWideBubble:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleInitialWidth:I

    mul-int/lit8 v0, v0, 0x3

    div-int/lit8 v0, v0, 0x2

    :goto_1
    iput v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleWidth:I

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    iget v1, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleWidth:I

    iget v2, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mTextMargin:I

    mul-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mBubbleInitialWidth:I

    goto :goto_1
.end method

.method public updateOkButton(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcMonolog;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    return-void
.end method
