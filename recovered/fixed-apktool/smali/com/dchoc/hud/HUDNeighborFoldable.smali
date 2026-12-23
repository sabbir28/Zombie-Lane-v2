.class public Lcom/dchoc/hud/HUDNeighborFoldable;
.super Lcom/dchoc/hud/HUDCollection;


# static fields
.field public static final BUTTON_CLOSE:I = 0x1

.field private static final BUTTON_NAMES:[Ljava/lang/String;

.field public static final BUTTON_OPEN:I = 0x0

.field public static final COLLISION_OPEN:I = 0x0

.field public static final FOLDABLE_OBJECTS_MAX:I = 0x3

.field public static final FOLD_TIME:I = 0x12c

.field private static final SHOW_FRIEND_POPUP_TIME:J = 0x1388L

.field public static final STATE_CLOSED:I = 0x0

.field public static final STATE_CLOSING:I = 0x3

.field public static final STATE_OPENED:I = 0x2

.field public static final STATE_OPENING:I = 0x1

.field private static mName:Ljava/lang/String;

.field private static mText:Ljava/lang/String;

.field private static mTimer:J


# instance fields
.field private mButtonArrow:Lcom/dchoc/hud/HUDButton;

.field private mButtonFriends:Lcom/dchoc/hud/HUDButton;

.field private mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

.field private mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFoldableTimer:I

.field private mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

.field private mImageMenu:Lcom/dchoc/hud/HUDImage;

.field private mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mOffsetX:I

.field private mState:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Open"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Close"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/hud/HUDNeighborFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 12

    const v2, 0x13dd5

    const/16 v5, 0xa

    const/4 v7, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13dc9

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13dd1

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v4, 0x12282

    move v2, v1

    move v3, v1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonFriends:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonFriends:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonFriends:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonFriends:Lcom/dchoc/hud/HUDButton;

    sget-object v2, Lcom/dchoc/hud/HUDNeighborFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v6, Lcom/dchoc/hud/HUDButton;

    const v10, 0x13dcd

    move v8, v1

    move v9, v1

    move v11, v5

    invoke-direct/range {v6 .. v11}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v6, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    sget-object v2, Lcom/dchoc/hud/HUDNeighborFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v7

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonFriends:Lcom/dchoc/hud/HUDButton;

    iget-object v2, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v3, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    invoke-direct {p0, v0, v2, v3}, Lcom/dchoc/hud/HUDNeighborFoldable;->setFoldable(Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDAutoTextField;Lcom/dchoc/hud/HUDButton;)V

    iput v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mOffsetX:I

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    return-void
.end method

.method public static getName()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/hud/HUDNeighborFoldable;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public static getTimer()J
    .locals 2

    sget-wide v0, Lcom/dchoc/hud/HUDNeighborFoldable;->mTimer:J

    return-wide v0
.end method

.method private isFoldable(Lcom/dchoc/hud/HUDObject;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_1

    const/4 v0, 0x1

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private setFoldable(Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDAutoTextField;Lcom/dchoc/hud/HUDButton;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x2

    aput-object p2, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x1

    aput-object p3, v0, v1

    return-void
.end method

.method private setFoldableVisible(Z)V
    .locals 3

    const/4 v2, 0x1

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x3

    if-ge v0, v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->setVisible(Z)V

    :cond_0
    if-ne v0, v2, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDObject;->setVisible(Z)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static setName(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mName:Ljava/lang/String;

    return-void
.end method

.method public static setText(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mText:Ljava/lang/String;

    return-void
.end method

.method public static setTimer(J)V
    .locals 0

    sput-wide p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mTimer:J

    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public changeState(I)V
    .locals 2

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->setFoldableVisible(Z)V

    iput p1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    iput v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    return-void

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public draw()V
    .locals 11

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDNeighborFoldable;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v7

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_4

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v0

    sub-int v0, v2, v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v1

    sub-int v1, v3, v1

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v8

    iget-object v9, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v9

    invoke-static {v0, v1, v8, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    iget v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mOffsetX:I

    add-int/2addr v1, v8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v8

    invoke-virtual {v0, v1, v8}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    :goto_1
    const/4 v0, 0x0

    move v1, v0

    :goto_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mObjects:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDObject;->isVisible()Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->isFoldable(Lcom/dchoc/hud/HUDObject;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v0

    sub-int v0, v2, v0

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v8

    sub-int v8, v3, v8

    iget-object v9, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v9

    iget-object v10, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v10}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v10

    invoke-static {v0, v8, v9, v10}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v8

    sub-int v8, v2, v8

    add-int/lit8 v8, v8, 0x1e

    iget-object v9, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v9

    sub-int v9, v3, v9

    add-int/lit8 v9, v9, 0x1e

    invoke-virtual {v0, v8, v9}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v9, Lcom/dchoc/hud/HUDNeighborFoldable;->mName:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    sget-object v9, Lcom/dchoc/hud/HUDNeighborFoldable;->mText:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x2

    invoke-virtual {v0, v8, v9}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mHudAutoTextField:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->draw()V

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v8

    sub-int v8, v2, v8

    add-int/lit8 v8, v8, 0x23

    iget-object v9, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v9

    sub-int v9, v3, v9

    invoke-virtual {v0, v8, v9}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mButtonArrow:Lcom/dchoc/hud/HUDButton;

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v8

    sub-int v8, v2, v8

    iget-object v9, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v9

    sub-int v9, v3, v9

    invoke-virtual {v0, v8, v9}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_2

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v0

    sub-int v0, v2, v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v1

    sub-int v1, v3, v1

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v8

    iget-object v9, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v9

    invoke-static {v0, v1, v8, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    iget-object v8, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v8

    add-int/2addr v1, v8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v8

    invoke-virtual {v0, v1, v8}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto/16 :goto_1

    :cond_5
    invoke-static {v4, v5, v6, v7}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_3

    :cond_6
    invoke-static {v4, v5, v6, v7}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    return v0
.end method

.method public logicUpdate(I)V
    .locals 10

    const/4 v5, 0x2

    const/4 v9, 0x3

    const/4 v8, 0x1

    const/4 v1, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-ne v0, v8, :cond_3

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v4

    if-le v0, v4, :cond_3

    invoke-virtual {p0, v5}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    :cond_0
    :goto_0
    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-ne v0, v5, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sget-wide v6, Lcom/dchoc/hud/HUDNeighborFoldable;->mTimer:J

    sub-long/2addr v4, v6

    const-wide/16 v6, 0x1388

    cmp-long v0, v4, v6

    if-lez v0, :cond_1

    invoke-virtual {p0, v9}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-ne v0, v8, :cond_4

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget v4, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    invoke-virtual {v0, v8, v4, v1}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mOffsetX:I

    :goto_2
    if-ge v1, v9, :cond_5

    iget-object v4, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v4, v4, v1

    if-eqz v4, :cond_2

    iget-object v4, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    add-int/2addr v5, v2

    add-int/2addr v5, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v4, v3

    iget-object v6, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v6, v6, v1

    invoke-virtual {v6, v5, v4}, Lcom/dchoc/hud/HUDObject;->setPosition(II)V

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_3
    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-ne v0, v9, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v4

    if-le v0, v4, :cond_0

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    goto :goto_0

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mState:I

    if-ne v0, v9, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget v4, p0, Lcom/dchoc/hud/HUDNeighborFoldable;->mFoldableTimer:I

    invoke-virtual {v0, v8, v4, v1}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    goto :goto_1

    :cond_5
    return-void

    :cond_6
    move v0, v1

    goto :goto_1
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/touch/TouchEvent;->getType()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    const/16 v0, 0x9

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->isNPCDialogOpen(I)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowNpcDialog;->closeTooltip()V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    :cond_0
    return-void
.end method
