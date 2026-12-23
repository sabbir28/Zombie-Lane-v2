.class public final Lcom/dchoc/hud/HUDProgressbarExperience;
.super Lcom/dchoc/hud/HUDProgressbar;


# static fields
.field private static mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

.field private static mExperience:Lcom/dchoc/hud/HUDInteger;


# direct methods
.method public constructor <init>(III)V
    .locals 3

    invoke-direct {p0, p1, p2, p3}, Lcom/dchoc/hud/HUDProgressbar;-><init>(III)V

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    const v1, 0x10041

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDInteger;-><init>(I)V

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarExperience;->mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

    new-instance v0, Lcom/dchoc/hud/HUDInteger;

    const v1, 0x10031

    const v2, 0x10029

    invoke-direct {v0, v1, v2}, Lcom/dchoc/hud/HUDInteger;-><init>(II)V

    sput-object v0, Lcom/dchoc/hud/HUDProgressbarExperience;->mExperience:Lcom/dchoc/hud/HUDInteger;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXpLimit()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarExperience;->setMaxValue(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXp()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarExperience;->setValue(I)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 4

    invoke-super {p0}, Lcom/dchoc/hud/HUDProgressbar;->draw()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarExperience;->mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->specialPos1X:I

    add-int/2addr v2, v0

    iget v3, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->specialPos1Y:I

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarExperience;->mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDInteger;->draw()V

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarExperience;->mExperience:Lcom/dchoc/hud/HUDInteger;

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->specialPos2X:I

    add-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->specialPos2Y:I

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDInteger;->setPosition(II)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarExperience;->mExperience:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDInteger;->draw()V

    return-void
.end method

.method public getX()I
    .locals 2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    iget v1, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->specialPos2X:I

    add-int/2addr v0, v1

    return v0
.end method

.method public getY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->specialPos2Y:I

    return v0
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v1

    const/4 v2, 0x1

    if-le v1, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXpLimitForPreviousLevel()I

    move-result v0

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXpLimit()I

    move-result v1

    sub-int/2addr v1, v0

    iput v1, p0, Lcom/dchoc/hud/HUDProgressbarExperience;->mMaxValue:I

    sget-object v1, Lcom/dchoc/hud/HUDProgressbarExperience;->mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDInteger;->getValue()I

    move-result v1

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarExperience;->mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    sget-object v2, Lcom/dchoc/hud/HUDProgressbarExperience;->mExperience:Lcom/dchoc/hud/HUDInteger;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXp()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDInteger;->setValue(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXp()I

    move-result v2

    sub-int v0, v2, v0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDProgressbarExperience;->setValue(I)V

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDProgressbar;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarExperience;->mCurrentLevel:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    sget-object v0, Lcom/dchoc/hud/HUDProgressbarExperience;->mExperience:Lcom/dchoc/hud/HUDInteger;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDInteger;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v0

    if-eq v1, v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDProgressbarExperience;->finishAnimation()V

    :cond_1
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    const/4 v0, 0x3

    invoke-super {p0, p1, v0}, Lcom/dchoc/hud/HUDProgressbar;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;I)V

    return-void
.end method
