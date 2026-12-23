.class public final Lcom/dchoc/hud/HUDDailyRewardPanel;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static final COLLISION_ID_AMOUNT_TEXT:I = 0x1e

.field private static final COLLISION_ID_DAY_TEXT:I = 0xa

.field private static final COLLISION_ID_PANEL:I = 0x14

.field private static final COLLISION_ID_TODAY_TEXT:I = 0x28


# instance fields
.field private mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mBackgroundPanel:Lcom/dchoc/hud/HUDImage;

.field private mCollection:Lcom/dchoc/hud/HUDCollection;

.field private mDayText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTodayText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(Lcom/dchoc/spriteobject/SpriteObject;III)V
    .locals 9

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    if-gt p2, p3, :cond_4

    const/4 v0, 0x1

    move v4, v0

    :goto_0
    if-ne p2, p3, :cond_5

    const/4 v0, 0x1

    move v3, v0

    :goto_1
    add-int/lit8 v0, p3, 0x1

    if-ne p2, v0, :cond_6

    const/4 v0, 0x1

    move v2, v0

    :goto_2
    const/4 v0, 0x4

    if-ne p2, v0, :cond_7

    const/4 v0, 0x1

    :goto_3
    const/16 v1, 0x14

    invoke-virtual {p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    add-int/lit8 v1, p2, 0x14

    invoke-virtual {p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v7

    sub-int/2addr v1, v7

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v7

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v8

    invoke-virtual {p0, v6, v1, v7, v8}, Lcom/dchoc/hud/HUDDailyRewardPanel;->setSizes(IIII)V

    new-instance v1, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v1}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v1, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    if-eqz v0, :cond_9

    if-eqz v4, :cond_8

    const v1, 0x10c04

    :goto_4
    new-instance v6, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v6, v1, v5}, Lcom/dchoc/hud/HUDImage;-><init>(ILcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v6, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mBackgroundPanel:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v5, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mBackgroundPanel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v5}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :goto_5
    if-nez v4, :cond_0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v5, 0xa

    invoke-virtual {p1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mDayText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mDayText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v5, 0x1

    const/4 v6, 0x1

    invoke-virtual {v1, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    const/16 v1, 0x19

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    add-int/lit8 v7, p2, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    invoke-static {v1, v5}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v5, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mDayText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v6, 0x2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v6

    invoke-virtual {v5, v1, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v5, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mDayText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v5}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_0
    if-nez v4, :cond_1

    if-nez v0, :cond_1

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x1e

    invoke-virtual {p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v1, "x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v4, 0x4

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v1, v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mAmountText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_1
    if-nez v3, :cond_2

    if-eqz v2, :cond_3

    :cond_2
    if-eqz v3, :cond_b

    const/16 v0, 0x28

    :goto_6
    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x28

    invoke-virtual {p1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mTodayText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mTodayText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v2, 0x1

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mTodayText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mTodayText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_3
    return-void

    :cond_4
    const/4 v0, 0x0

    move v4, v0

    goto/16 :goto_0

    :cond_5
    const/4 v0, 0x0

    move v3, v0

    goto/16 :goto_1

    :cond_6
    const/4 v0, 0x0

    move v2, v0

    goto/16 :goto_2

    :cond_7
    const/4 v0, 0x0

    goto/16 :goto_3

    :cond_8
    const v1, 0x109a8

    goto/16 :goto_4

    :cond_9
    if-eqz v4, :cond_a

    const v1, 0x109bc

    :goto_7
    new-instance v6, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v6, v1, v5}, Lcom/dchoc/hud/HUDImage;-><init>(ILcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v6, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mBackgroundPanel:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v5, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mBackgroundPanel:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v5}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    goto/16 :goto_5

    :cond_a
    const v1, 0x109dc

    goto :goto_7

    :cond_b
    const/16 v0, 0x29

    goto :goto_6
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDDailyRewardPanel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDDailyRewardPanel;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDDailyRewardPanel;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method
