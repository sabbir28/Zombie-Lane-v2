.class public final Lcom/dchoc/windows/WindowVisitNeighbor;
.super Lcom/dchoc/windows/Window;


# static fields
.field protected static final COLLISION_ID_BACKGROUND_RECTANGLE:I = 0x7

.field protected static final COLLISION_ID_BUTTON:I = 0x6

.field protected static final COLLISION_ID_HEADER:I = 0x5

.field protected static final COLLISION_ID_REWARDS:I = 0xc

.field protected static final COLLISION_ID_REWARDS_TEXT:I = 0x2

.field private static final ICON_ANIM:[I


# instance fields
.field private mButtonOk:Lcom/dchoc/hud/HUDButton;

.field private mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

.field private mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

.field private mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTitleText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowVisitNeighbor;->ICON_ANIM:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x103b2
        0x1039d
        0x103a4
        0x107ef
    .end array-data
.end method

.method public constructor <init>()V
    .locals 7

    const/4 v3, 0x5

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v0, 0x0

    const/4 v4, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v1, 0x1390a

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10bb6

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowVisitNeighbor;->initCollisions()V

    new-instance v1, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v1, v0}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    const/4 v2, 0x7

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowVisitNeighbor;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowVisitNeighbor;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x6b4

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowVisitNeighbor;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/windows/WindowVisitNeighbor;->ICON_ANIM:[I

    array-length v1, v1

    new-array v1, v1, [Lcom/dchoc/spriteobject/SpriteObject;

    :goto_0
    array-length v2, v1

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowVisitNeighbor;->ICON_ANIM:[I

    aget v2, v2, v0

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v2

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    aget-object v0, v1, v4

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->setAnimationFrame(I)V

    new-instance v0, Lcom/dchoc/hud/HUDRewardsPanel;

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowVisitNeighbor;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-direct {v0, v2, v1, v3}, Lcom/dchoc/hud/HUDRewardsPanel;-><init>(Lcom/dchoc/spriteobject/CollisionBox;[Lcom/dchoc/spriteobject/SpriteObject;Lcom/dchoc/imagefont/ImageFont;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36b0

    iget-object v2, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x6

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v5}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mTitleText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRectangleBG:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public draw()V
    .locals 0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    return-void
.end method

.method public setNeighborName(Ljava/lang/String;)V
    .locals 3

    const/16 v0, 0x6b7

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardsText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    return-void
.end method

.method public setRewards(IIII)V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDRewardsPanel;->startAddingIcons()V

    if-lez p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    const/4 v1, 0x0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x683

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_0
    if-lez p2, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    const/4 v1, 0x1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x682

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_1
    if-lez p3, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    const/4 v1, 0x2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x684

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_2
    if-lez p4, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    const/4 v1, 0x3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "+"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x19d

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDRewardsPanel;->addIcon(ILjava/lang/String;)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowVisitNeighbor;->mRewardIconsPanel:Lcom/dchoc/hud/HUDRewardsPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDRewardsPanel;->endAddingIcons()V

    return-void
.end method
