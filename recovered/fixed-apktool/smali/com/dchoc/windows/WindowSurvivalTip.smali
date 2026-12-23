.class public Lcom/dchoc/windows/WindowSurvivalTip;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final BUTTON_CLOSE:I = 0x1

.field public static final COLLISION_CLOSE:I = 0x0

.field public static final COLLISION_TIP:I = 0x1

.field public static final COLLISION_TITLE:I = 0x2


# instance fields
.field private mTipInfo:Lcom/dchoc/hud/HUDItemSurvivalTip;

.field private mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 5

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x139f4

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x138fe

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSurvivalTip;->initCollisions()V

    const v0, 0x9088

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSurvivalTip;->constructCloseButton(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x686

    const/4 v2, 0x5

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public setOptions(Lcom/dchoc/idead/missions/Mission;)V
    .locals 3

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getSurvivalTips()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-instance v2, Lcom/dchoc/hud/HUDItemSurvivalTip;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    invoke-direct {v2, v1, p1, v0}, Lcom/dchoc/hud/HUDItemSurvivalTip;-><init>(ILcom/dchoc/idead/missions/Mission;I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTipInfo:Lcom/dchoc/hud/HUDItemSurvivalTip;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTipInfo:Lcom/dchoc/hud/HUDItemSurvivalTip;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDItemSurvivalTip;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTipInfo:Lcom/dchoc/hud/HUDItemSurvivalTip;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDItemSurvivalTip;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTipInfo:Lcom/dchoc/hud/HUDItemSurvivalTip;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDItemSurvivalTip;->getId()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->removeObject(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSurvivalTip;->mTipInfo:Lcom/dchoc/hud/HUDItemSurvivalTip;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method
