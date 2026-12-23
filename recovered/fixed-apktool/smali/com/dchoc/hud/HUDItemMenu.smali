.class Lcom/dchoc/hud/HUDItemMenu;
.super Lcom/dchoc/hud/HUDObject;


# instance fields
.field private mIcon:Lcom/dchoc/hud/HUDImage;

.field private mId:I

.field private mIsSelected:Z

.field private mMenuPanel:Lcom/dchoc/hud/HUDMenuPanel;

.field private mText:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(Lcom/dchoc/hud/HUDImage;II)V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x1

    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput p2, p0, Lcom/dchoc/hud/HUDItemMenu;->mId:I

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p3, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mWidth:I

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mHeight:I

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/hud/HUDImage;III)V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x0

    const/16 v0, 0xe

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    iput p2, p0, Lcom/dchoc/hud/HUDItemMenu;->mId:I

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0, p3}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    invoke-virtual {v0, v5, v1}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p4, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDAutoTextField;->setParent(Lcom/dchoc/hud/HUDObject;)V

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mWidth:I

    invoke-virtual {p1, v5}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mHeight:I

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 5

    const/4 v4, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v4, v4, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIsSelected:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mMenuPanel:Lcom/dchoc/hud/HUDMenuPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMenuPanel;->getSelector()Lcom/dchoc/hud/HUDImage;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMenu;->getX()I

    move-result v1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMenu;->getY()I

    move-result v2

    iget v3, p0, Lcom/dchoc/hud/HUDItemMenu;->mHeight:I

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    const/high16 v0, 0xff0000

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDItemMenu;->drawDebug(I)V

    return-void
.end method

.method public isSelected()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIsSelected:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->logicUpdate(I)V

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDItemMenu;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDItemMenu;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mMenuPanel:Lcom/dchoc/hud/HUDMenuPanel;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDMenuPanel;->unselectAll()V

    iget v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mId:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_2

    add-int/lit16 v0, v0, -0xc8

    :cond_2
    const/16 v1, 0x64

    if-lt v0, v1, :cond_3

    add-int/lit8 v0, v0, -0x64

    :cond_3
    iget-object v1, p0, Lcom/dchoc/hud/HUDItemMenu;->mMenuPanel:Lcom/dchoc/hud/HUDMenuPanel;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDMenuPanel;->select(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mParent:Lcom/dchoc/hud/HUDObject;

    iget v1, p0, Lcom/dchoc/hud/HUDItemMenu;->mId:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    goto :goto_0
.end method

.method public select()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIsSelected:Z

    return-void
.end method

.method public setMenuPanel(Lcom/dchoc/hud/HUDMenuPanel;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDItemMenu;->mMenuPanel:Lcom/dchoc/hud/HUDMenuPanel;

    return-void
.end method

.method public unselect()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDItemMenu;->mIsSelected:Z

    return-void
.end method
