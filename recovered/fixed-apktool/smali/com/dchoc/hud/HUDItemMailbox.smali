.class public Lcom/dchoc/hud/HUDItemMailbox;
.super Lcom/dchoc/hud/HUDItem;


# static fields
.field public static final BUTTON_ACCEPT:I = 0x0

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_BUTTON:I = 0x1

.field public static final COLLISION_DESCRIPTION:I = 0x5

.field public static final COLLISION_DESCRIPTION_LONG:I = 0x7

.field public static final COLLISION_ICON:I = 0x2

.field public static final COLLISION_PORTRAIT:I = 0x3

.field public static final COLLISION_SIZE:I = 0x6

.field public static final COLLISION_TITLE:I = 0x4


# instance fields
.field protected mAccepted:Z

.field protected mButtonAccept:Lcom/dchoc/hud/HUDButton;

.field protected mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

.field protected mImageAllJoyn:Lcom/dchoc/hud/HUDImage;

.field protected mImageFacebook:Lcom/dchoc/hud/HUDImage;

.field protected mImageIcon:Lcom/dchoc/hud/HUDImage;

.field protected mImagePortrait:Lcom/dchoc/hud/HUDImage;

.field protected mSlotBackground:Lcom/dchoc/hud/SlotBackground;

.field protected mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field protected mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(B)V
    .locals 11

    const/4 v10, 0x4

    const/4 v9, 0x2

    const/4 v8, 0x3

    const/4 v7, 0x1

    const/4 v6, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDItem;-><init>()V

    invoke-virtual {p0, p1}, Lcom/dchoc/hud/HUDItemMailbox;->setType(B)V

    const v0, 0x13a3b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/hud/HUDItemMailbox;->setSize(II)V

    new-instance v0, Lcom/dchoc/hud/SlotBackground;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v1, v2, v3, v0, v6}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const/4 v2, 0x0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v4

    invoke-direct {v1, v2, v3, v0, v6}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x1397e

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    shr-int/lit8 v5, v5, 0x1

    add-int/2addr v4, v5

    invoke-direct {v1, v2, v3, v4}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageFacebook:Lcom/dchoc/hud/HUDImage;

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x1402e

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v4

    invoke-direct {v1, v2, v3, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageAllJoyn:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v3, 0x10491

    invoke-direct {v1, v6, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    const/16 v0, 0x8

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mSlotBackground:Lcom/dchoc/hud/SlotBackground;

    aput-object v1, v0, v6

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v7

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageFacebook:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v9

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageAllJoyn:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v8

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageIcon:Lcom/dchoc/hud/HUDImage;

    aput-object v1, v0, v10

    const/4 v1, 0x5

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemMailbox;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    aput-object v2, v0, v1

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mObjects:[Lcom/dchoc/hud/HUDObject;

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMailbox;->initObjects()V

    iput-boolean v6, p0, Lcom/dchoc/hud/HUDItemMailbox;->mAccepted:Z

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public isAccepted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mAccepted:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 0

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDItem;->logicUpdate(I)V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMailbox;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mObjects:[Lcom/dchoc/hud/HUDObject;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_0
.end method

.method public setAccepted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDItemMailbox;->mAccepted:Z

    return-void
.end method

.method protected setValues(Ljava/lang/String;IZZZ)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageFacebook:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p4}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageAllJoyn:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p5}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    const v1, 0x1397a

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    :cond_0
    return-void
.end method

.method protected setValues(Ljava/lang/String;Ljava/lang/String;ZZZ)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mButtonAccept:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageFacebook:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p4}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImageAllJoyn:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p5}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    if-eqz p3, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMailbox;->mImagePortrait:Lcom/dchoc/hud/HUDImage;

    const v1, 0x1397a

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    :cond_0
    return-void
.end method
