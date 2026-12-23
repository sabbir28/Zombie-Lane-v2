.class public final Lcom/dchoc/hud/HUDConnectToAppstore;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field private static mBackground:Lcom/dchoc/hud/SlotBackground;

.field private static mButtonRetry:Lcom/dchoc/hud/HUDButton;

.field private static mInfo:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mObjects:Lcom/dchoc/hud/HUDCollection;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v5, 0x2

    const/4 v2, 0x0

    const/4 v4, 0x3

    const/4 v3, 0x1

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const v0, 0x13c01

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDConnectToAppstore;->mWidth:I

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dchoc/hud/HUDConnectToAppstore;->mHeight:I

    new-instance v1, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/SlotBackground;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mBackground:Lcom/dchoc/hud/SlotBackground;

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa89

    invoke-virtual {v1, v2, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mInfo:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mInfo:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mInfo:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mInfo:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa8a

    invoke-virtual {v1, v2, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    const v2, 0xcf08

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-direct {v1, v2, v0, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xa2f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    sput-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mBackground:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mInfo:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/hud/HUDConnectToAppstore;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    const v0, 0xcf08

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectToAppstore;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getParent()Lcom/dchoc/hud/HUDObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMarket;->requestCashAndCoinds()V

    :cond_0
    return-void
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDConnectToAppstore;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDConnectToAppstore;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    goto :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDConnectToAppstore;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/hud/HUDConnectToAppstore;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method
