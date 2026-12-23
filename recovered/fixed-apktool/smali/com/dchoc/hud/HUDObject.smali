.class public abstract Lcom/dchoc/hud/HUDObject;
.super Ljava/lang/Object;


# static fields
.field public static final CENTER_NONE:B = 0x0t

.field public static final CENTER_POSITION:B = 0x3t

.field public static final CENTER_X:B = 0x1t

.field public static final CENTER_Y:B = 0x2t

.field public static final ID_INVALID:I = -0x1

.field public static final TYPE_BUTTON:B = 0x0t

.field public static final TYPE_BUTTON_ON_OFF:B = 0xbt

.field public static final TYPE_COLLECTIBLE_HELPER:B = 0x1dt

.field public static final TYPE_COLLECTION:B = 0xat

.field public static final TYPE_COLLECTION_BAR:B = 0x19t

.field public static final TYPE_IMAGE:B = 0x4t

.field public static final TYPE_INPUT_FIELD:B = 0x1bt

.field public static final TYPE_INTEGER:B = 0x10t

.field public static final TYPE_INVALID:B = -0x1t

.field public static final TYPE_ITEM:B = 0x3t

.field public static final TYPE_ITEM_ACCEPT_GIFT:B = 0x12t

.field public static final TYPE_ITEM_ACCEPT_NEIGHBOR:B = 0x13t

.field public static final TYPE_ITEM_ACCEPT_REWARD:B = 0x17t

.field public static final TYPE_ITEM_EMPTY_MAILBOX:B = 0x11t

.field public static final TYPE_ITEM_INFO_SLOT:B = 0xct

.field public static final TYPE_ITEM_INVITE:B = 0x15t

.field public static final TYPE_ITEM_NEIGHBOR:B = 0x14t

.field public static final TYPE_MENU_ITEM:B = 0xet

.field public static final TYPE_MENU_PANEL:B = 0xdt

.field public static final TYPE_MISSION_ICON:B = 0x16t

.field public static final TYPE_ORANGE_LABEL:B = 0x18t

.field public static final TYPE_PAPER_DOLL:B = 0x1at

.field public static final TYPE_RECTANGLE:B = 0x6t

.field public static final TYPE_RED_COUNTER:B = 0x1ct

.field public static final TYPE_REWARDS_PANEL:B = 0xft

.field public static final TYPE_ROUND_RECTANGLE:B = 0x9t

.field public static final TYPE_SLOT_BACKGROUND:B = 0x8t

.field public static final TYPE_TAB:B = 0x7t

.field public static final TYPE_TEXT:B = 0x5t

.field public static final TYPE_TOUCH_AREA:B = 0x2t

.field public static final TYPE_WINDOW:B = 0x1t


# instance fields
.field protected mCenterType:B

.field protected mHeight:I

.field protected mId:I

.field protected mIsHighlighted:Z

.field protected mIsMirrored:Z

.field protected mIsVisible:Z

.field protected mParent:Lcom/dchoc/hud/HUDObject;

.field protected mPosX:I

.field protected mPosY:I

.field protected mPositionType:B

.field protected mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field protected mTooltipType:B

.field protected mType:B

.field protected mWidth:I


# direct methods
.method protected constructor <init>(B)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-byte v2, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDObject;->mIsVisible:Z

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDObject;->mIsMirrored:Z

    iput-boolean v2, p0, Lcom/dchoc/hud/HUDObject;->mIsHighlighted:Z

    iput-byte p1, p0, Lcom/dchoc/hud/HUDObject;->mType:B

    iput v1, p0, Lcom/dchoc/hud/HUDObject;->mId:I

    iput-byte v1, p0, Lcom/dchoc/hud/HUDObject;->mPositionType:B

    iput-byte v1, p0, Lcom/dchoc/hud/HUDObject;->mTooltipType:B

    return-void
.end method

.method protected constructor <init>(BI)V
    .locals 3

    const/4 v2, -0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-byte v1, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/hud/HUDObject;->mIsVisible:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDObject;->mIsMirrored:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/HUDObject;->mIsHighlighted:Z

    iput-byte p1, p0, Lcom/dchoc/hud/HUDObject;->mType:B

    iput p2, p0, Lcom/dchoc/hud/HUDObject;->mId:I

    iput-byte v2, p0, Lcom/dchoc/hud/HUDObject;->mPositionType:B

    iput-byte v2, p0, Lcom/dchoc/hud/HUDObject;->mTooltipType:B

    return-void
.end method


# virtual methods
.method public abstract callback(I)V
.end method

.method public changePositionY(I)V
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    return-void
.end method

.method protected createTooltip(IIIII)V
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/windows/WindowTooltip;->isEnableTooltips()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, -0x1

    if-eq p5, v0, :cond_0

    invoke-static {p5, p1, p2, p3, p4}, Lcom/dchoc/hud/HUD;->createTooltip(IIIII)V

    :cond_0
    return-void
.end method

.method protected createTooltip(Lcom/dchoc/hud/HUDImage;)V
    .locals 5

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {}, Lcom/dchoc/windows/WindowTooltip;->isEnableTooltips()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-byte v1, p0, Lcom/dchoc/hud/HUDObject;->mTooltipType:B

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->getType()B

    move-result v1

    const/4 v2, 0x3

    if-eq v1, v2, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDObject;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-nez v1, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    :goto_0
    iget-byte v2, p0, Lcom/dchoc/hud/HUDObject;->mTooltipType:B

    iget v3, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    add-int/2addr v1, v3

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDImage;->getPivotX()I

    move-result v3

    sub-int/2addr v1, v3

    iget v3, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    add-int/2addr v0, v3

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDImage;->getPivotY()I

    move-result v3

    sub-int/2addr v0, v3

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDImage;->getHeight()I

    move-result v4

    invoke-static {v2, v1, v0, v3, v4}, Lcom/dchoc/hud/HUD;->createTooltip(IIIII)V

    :cond_0
    return-void

    :cond_1
    move v1, v0

    goto :goto_0
.end method

.method public abstract draw()V
.end method

.method public drawDebug()V
    .locals 1

    const/16 v0, 0xff

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDObject;->drawDebug(I)V

    return-void
.end method

.method public drawDebug(I)V
    .locals 0

    return-void
.end method

.method public freeImages()V
    .locals 0

    return-void
.end method

.method public getCenterType()B
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    return v0
.end method

.method public getFixedX()I
    .locals 2

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    shr-int/lit8 v0, v0, 0x1

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v1

    sub-int v0, v1, v0

    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getFixedY()I
    .locals 2

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    shr-int/lit8 v0, v0, 0x1

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v1

    sub-int v0, v1, v0

    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getHeight()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    return v0
.end method

.method public getId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mId:I

    return v0
.end method

.method public getParent()Lcom/dchoc/hud/HUDObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    return-object v0
.end method

.method public getPositionX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    return v0
.end method

.method public getPositionY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    return v0
.end method

.method public getTooltipType()I
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mTooltipType:B

    return v0
.end method

.method public getType()B
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/hud/HUDObject;->mType:B

    return v0
.end method

.method public getWidth()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    return v0
.end method

.method public getX()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    goto :goto_0
.end method

.method public getY()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v0

    iget v1, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    add-int/2addr v0, v1

    :goto_0
    return v0

    :cond_0
    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    goto :goto_0
.end method

.method public isHighlighted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDObject;->mIsHighlighted:Z

    return v0
.end method

.method public isInside(II)Z
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v1

    if-gt v0, p1, :cond_0

    iget v2, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    add-int/2addr v0, v2

    if-gt p1, v0, :cond_0

    if-gt v1, p2, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    add-int/2addr v0, v1

    if-gt p2, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInside(Lcom/dchoc/idead/touch/TouchEvent;)Z
    .locals 2

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getX()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getY()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/hud/HUDObject;->isInside(II)Z

    move-result v0

    return v0
.end method

.method public isMirrored()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDObject;->mIsMirrored:Z

    return v0
.end method

.method public isVisible()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/hud/HUDObject;->mIsVisible:Z

    return v0
.end method

.method public abstract logicUpdate(I)V
.end method

.method public abstract pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
.end method

.method public setCenterType(B)V
    .locals 0

    iput-byte p1, p0, Lcom/dchoc/hud/HUDObject;->mCenterType:B

    return-void
.end method

.method public setHeight(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    return-void
.end method

.method public setHighlighted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDObject;->mIsHighlighted:Z

    return-void
.end method

.method public setId(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mId:I

    return-void
.end method

.method public setMirror(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDObject;->mIsMirrored:Z

    return-void
.end method

.method public setParent(Lcom/dchoc/hud/HUDObject;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/hud/HUDObject;->mParent:Lcom/dchoc/hud/HUDObject;

    return-void
.end method

.method public setPosition(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    iput p2, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    return-void
.end method

.method public setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 1

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    return-void
.end method

.method public setPositionX(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    return-void
.end method

.method public setPositionY(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    return-void
.end method

.method public setSize(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    iput p2, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    return-void
.end method

.method public setSizes(IIII)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    iput p2, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    iput p3, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    iput p4, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    return-void
.end method

.method public setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 1

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mPosX:I

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mPosY:I

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/dchoc/hud/HUDObject;->mHeight:I

    return-void
.end method

.method public setTooltipType(B)V
    .locals 0

    iput-byte p1, p0, Lcom/dchoc/hud/HUDObject;->mTooltipType:B

    return-void
.end method

.method public setType(B)V
    .locals 0

    iput-byte p1, p0, Lcom/dchoc/hud/HUDObject;->mType:B

    return-void
.end method

.method public setVisible(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/HUDObject;->mIsVisible:Z

    return-void
.end method

.method public setWidth(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/hud/HUDObject;->mWidth:I

    return-void
.end method
