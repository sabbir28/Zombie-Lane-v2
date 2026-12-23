.class public final Lcom/dchoc/hud/HUDItemEmptyNeighbors;
.super Lcom/dchoc/hud/HUDItem;


# static fields
.field public static final BUTTON_GOTO_INVITE_FRIENDS:I = 0x0

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_DESCRIPTION:I = 0x3

.field public static final COLLISION_SEND_GIFTS:I = 0x1

.field public static final COLLISION_TITLE:I = 0x2


# instance fields
.field private mButtonAction:Lcom/dchoc/hud/HUDButton;

.field private mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field private mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 9

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x0

    const/4 v5, 0x1

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItem;-><init>()V

    const v0, 0x13a4b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->setSize(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/SlotBackground;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xb16

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xba8

    invoke-static {v8}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-direct {v1, v6, v0, v7}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mButtonAction:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mButtonAction:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x6b

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mButtonAction:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mButtonAction:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v6

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v5

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mButtonAction:Lcom/dchoc/hud/HUDButton;

    aput-object v1, v0, v8

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mObjects:[Lcom/dchoc/hud/HUDObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->initObjects()V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    if-nez p1, :cond_0

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->showInvite()V

    :cond_0
    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method
