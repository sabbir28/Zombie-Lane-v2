.class public final Lcom/dchoc/hud/HUDTab;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final STATE_PRESSED:I = 0x2

.field public static final STATE_PRESSING:I = 0x1

.field public static final STATE_UNPRESSED:I = 0x0

.field public static final TAB_ACHIEVEMENTS:I = 0x3ea

.field public static final TAB_COLLECTIONS:I = 0x3e9

.field public static final TAB_CUSTOMIZATION_DOG:I = 0x7d2

.field public static final TAB_CUSTOMIZATION_MAIN:I = 0x7d0

.field public static final TAB_CUSTOMIZATION_SPOUSE:I = 0x7d1

.field public static final TAB_INVENTORY:I = 0x3e8

.field public static final TAB_SURVIVAL_TIPS:I = 0x3eb


# instance fields
.field private mActiveBox:Lcom/dchoc/hud/RoundRectangle;

.field private mActiveImage:Lcom/dchoc/hud/HUDImage;

.field private mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

.field private mInactiveImage:Lcom/dchoc/hud/HUDImage;

.field private mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

.field private mNeighborTabs:[Lcom/dchoc/hud/HUDTab;

.field private mState:I


# direct methods
.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V
    .locals 8

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v0, 0x7

    invoke-direct {p0, v0, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v3, p2, p0}, Lcom/dchoc/hud/RoundRectangle;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v4, p3, p0}, Lcom/dchoc/hud/RoundRectangle;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v7

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    move-object v1, p2

    move v2, p4

    move v5, v4

    move-object v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;IIZZLcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    move-object v1, p3

    move v2, p4

    move v5, v4

    move-object v6, p0

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;IIZZLcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v1, v7

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    mul-int/lit8 v6, v7, 0x2

    sub-int/2addr v5, v6

    invoke-virtual {p2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    add-int/2addr v1, v7

    invoke-virtual {p3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {p3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    mul-int/lit8 v6, v7, 0x2

    sub-int/2addr v5, v6

    invoke-virtual {p3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    invoke-virtual {v0, v1, v2, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setBottomPart(Z)V

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HUDTab;->setState(I)V

    return-void
.end method

.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;IZ)V
    .locals 5

    const/4 v4, 0x0

    const/4 v0, 0x7

    invoke-direct {p0, v0, p1}, Lcom/dchoc/hud/HUDObject;-><init>(BI)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v4, p2, p0}, Lcom/dchoc/hud/RoundRectangle;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x1

    invoke-direct {v0, v1, p3, p0}, Lcom/dchoc/hud/RoundRectangle;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0, p4}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveImage:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0, p4}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveImage:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDImage;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveImage:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1}, Lcom/dchoc/hud/RoundRectangle;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v3}, Lcom/dchoc/hud/RoundRectangle;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveImage:Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v1}, Lcom/dchoc/hud/RoundRectangle;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2}, Lcom/dchoc/hud/RoundRectangle;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v3}, Lcom/dchoc/hud/RoundRectangle;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/RoundRectangle;->setBottomPart(Z)V

    invoke-direct {p0, v4}, Lcom/dchoc/hud/HUDTab;->setState(I)V

    return-void
.end method

.method private setState(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDTab;->mState:I

    return-void
.end method

.method private unpressNeighbors()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mNeighborTabs:[Lcom/dchoc/hud/HUDTab;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDTab;->mNeighborTabs:[Lcom/dchoc/hud/HUDTab;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDTab;->mNeighborTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDTab;->mNeighborTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTab;->unpress()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDObject;->callback(I)V

    return-void
.end method

.method public draw()V
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTab;->mIsVisible:Z

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDTab;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_1
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTab;->drawDebug()V

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveImage:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveImage:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    goto :goto_1

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/hud/RoundRectangle;->draw()V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveImage:Lcom/dchoc/hud/HUDImage;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveImage:Lcom/dchoc/hud/HUDImage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveImage:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDImage;->draw()V

    goto :goto_1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public isPressed()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDTab;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDTab;->mState:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    return-void

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mInactiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->logicUpdate(I)V

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveText:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAutoTextField;->logicUpdate(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 4

    const/4 v3, 0x1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDTab;->mIsVisible:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/RoundRectangle;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDTab;->mState:I

    if-nez v0, :cond_0

    invoke-direct {p0, v3}, Lcom/dchoc/hud/HUDTab;->setState(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDTab;->mActiveBox:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/RoundRectangle;->isInside(II)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDTab;->mState:I

    if-ne v0, v3, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDTab;->press()V

    iget v0, p0, Lcom/dchoc/hud/HUDTab;->mId:I

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDTab;->callback(I)V

    const v0, 0x7f040027

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    invoke-virtual {p1, v3}, Lcom/dchoc/idead/touch/TouchEvent;->setConsumed(Z)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method

.method public press()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/hud/HUDTab;->unpressNeighbors()V

    const/4 v0, 0x2

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTab;->setState(I)V

    return-void
.end method

.method public setNeighbors([Lcom/dchoc/hud/HUDTab;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDTab;->mNeighborTabs:[Lcom/dchoc/hud/HUDTab;

    return-void
.end method

.method public unpress()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDTab;->setState(I)V

    return-void
.end method
