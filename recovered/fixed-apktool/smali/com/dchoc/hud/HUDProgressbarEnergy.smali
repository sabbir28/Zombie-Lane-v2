.class public final Lcom/dchoc/hud/HUDProgressbarEnergy;
.super Lcom/dchoc/hud/HUDProgressbar;


# static fields
.field public static final MODE_FRIENDS_PLACE:I = 0x1

.field public static final MODE_NORMAL:I

.field private static mBackgroundForFriendsPlace:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

.field private static mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

.field private static mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

.field private static mMode:I

.field private static mSemicolon:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mZero:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smAddZero:Z


# direct methods
.method public constructor <init>(III)V
    .locals 2

    const v1, 0x10031

    invoke-direct {p0, p1, p2, p3}, Lcom/dchoc/hud/HUDProgressbar;-><init>(III)V

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mMode:I

    const v0, 0x10ca8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mBackgroundForFriendsPlace:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1016c

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mSemicolon:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10168

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mZero:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergyMax()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setMaxValue(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setValue(I)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 8

    const/4 v7, 0x1

    const/4 v0, 0x0

    sget v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mMode:I

    if-nez v1, :cond_5

    invoke-super {p0}, Lcom/dchoc/hud/HUDProgressbar;->draw()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mSemicolon:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mZero:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->hasFullEnergy()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    sget-boolean v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->smAddZero:Z

    if-eqz v1, :cond_0

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    :cond_0
    div-int/lit8 v1, v3, 0x2

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos1X:I

    add-int/2addr v1, v2

    div-int/lit8 v2, v0, 0x2

    sub-int v2, v1, v2

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos1Y:I

    iget-boolean v6, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mForcedPosition:Z

    if-eqz v6, :cond_6

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->getBackground()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mForcedX:I

    invoke-virtual {v1, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v1, v2

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr v1, v0

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mForcedY:I

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos1Y:I

    add-int/2addr v0, v2

    :goto_0
    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    sget-object v6, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v1

    invoke-virtual {v2, v6, v0}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDInteger;->draw()V

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mSemicolon:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v6, v1

    invoke-virtual {v2, v6, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    sget-boolean v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->smAddZero:Z

    if-eqz v2, :cond_1

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mZero:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v4, v1

    invoke-virtual {v2, v4, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    :cond_1
    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    sget-object v4, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDInteger;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v1, v4

    invoke-virtual {v2, v1, v0}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mForcedPosition:Z

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->getBackground()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mForcedX:I

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    add-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mForcedY:I

    iget v3, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos2Y:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    :goto_1
    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    :cond_3
    return-void

    :cond_4
    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

    div-int/lit8 v1, v3, 0x2

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos2X:I

    add-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos2Y:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    goto :goto_1

    :cond_5
    sget v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mMode:I

    if-ne v1, v7, :cond_3

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mBackgroundForFriendsPlace:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mPosX:I

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    :goto_2
    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsLeft()I

    move-result v2

    if-ge v0, v2, :cond_3

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mBackgroundForFriendsPlace:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mSymbol:Lcom/dchoc/spriteobject/SpriteObject;

    iget v4, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mPosX:I

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    add-int/2addr v4, v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {v3, v4, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    move v0, v1

    move v1, v2

    goto/16 :goto_0
.end method

.method public getMode()I
    .locals 1

    sget v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mMode:I

    return v0
.end method

.method public getX()I
    .locals 2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos1X:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbarEnergy;->specialPos1Y:I

    return v0
.end method

.method public logicUpdate(I)V
    .locals 5

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergyChargeTime(Z)I

    move-result v1

    div-int/lit8 v2, v1, 0x3c

    rem-int/lit8 v1, v1, 0x3c

    sget-object v3, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    sget-object v3, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    const/16 v2, 0xa

    if-ge v1, v2, :cond_0

    :goto_0
    sput-boolean v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->smAddZero:Z

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergyMax()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setMaxValue(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setValue(I)V

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDProgressbar;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyMinutes:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergySeconds:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarEnergy;->mEnergyPoints:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 3

    const/4 v0, 0x2

    sget v1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    const/4 v0, 0x4

    :cond_0
    invoke-super {p0, p1, v0}, Lcom/dchoc/hud/HUDProgressbar;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;I)V

    return-void
.end method

.method public setMode(I)V
    .locals 0

    sput p1, Lcom/dchoc/hud/HUDProgressbarEnergy;->mMode:I

    return-void
.end method
