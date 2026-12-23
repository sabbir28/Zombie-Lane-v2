.class public Lcom/dchoc/windows/WindowRateApp;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static mButtonRateIt:Lcom/dchoc/hud/HUDButton;

.field private static mButtonRemindMeLater:Lcom/dchoc/hud/HUDButton;


# instance fields
.field private mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>()V
    .locals 6

    const/4 v3, 0x2

    const/4 v2, 0x1

    const/4 v5, 0x4

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13dba

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13dbe

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowRateApp;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowRateApp;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xb2a

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xb1f

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0xd6d8

    iget-object v2, p0, Lcom/dchoc/windows/WindowRateApp;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x7

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowRateApp;->mButtonRateIt:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0xdac0

    iget-object v2, p0, Lcom/dchoc/windows/WindowRateApp;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowRateApp;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    div-int/lit8 v3, v3, 0x3

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/windows/WindowRateApp;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowRateApp;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    mul-int/lit8 v4, v4, 0x2

    div-int/lit8 v4, v4, 0x3

    add-int/2addr v3, v4

    const v4, 0x13dc5

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    sput-object v0, Lcom/dchoc/windows/WindowRateApp;->mButtonRemindMeLater:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowRateApp;->mButtonRateIt:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xb2b

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/windows/WindowRateApp;->mButtonRateIt:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xb20

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowRateApp;->mTextRateApp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowRateApp;->mButtonRateIt:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowRateApp;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowRateApp;->mButtonRemindMeLater:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/WindowRateApp;->mState:I

    if-nez v0, :cond_0

    sparse-switch p1, :sswitch_data_0

    :cond_0
    :goto_0
    return-void

    :sswitch_0
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->goToRateApp(Landroid/content/Context;)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :sswitch_1
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->updateRemindCounter(Landroid/content/Context;)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :sswitch_data_0
    .sparse-switch
        0xd6d8 -> :sswitch_0
        0xdac0 -> :sswitch_1
    .end sparse-switch
.end method
