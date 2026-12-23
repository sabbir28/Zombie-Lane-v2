.class public Lcom/dchoc/hud/RoundRectangle;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final RECTANGLE_TYPE_ORANGE:I = 0x5

.field public static final RECTANGLE_TYPE_TAB:I = 0x1

.field public static final RECTANGLE_TYPE_TOUCH_BG:I = 0x3

.field public static final RECTANGLE_TYPE_TOUCH_MASK:I = 0x4

.field public static final RECTANGLE_TYPE_TOUCH_OVERLAY:I = 0x2

.field public static final RECTANGLE_TYPE_YELLOW:I

.field private static mMaskLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mMaskLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mMaskRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mMaskRightTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOrangeLabelMiddle:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOverlayLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOverlayLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOverlayRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOverlayRightTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTabRightUp:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTabTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTouchBgLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTouchBgRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mTouchBgRightTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowLeft:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowRightTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smAssetsLoaded:Z


# instance fields
.field private final COLOR_BORDER:I

.field private final COLOR_MIDDLE:I

.field private final COLOR_TOP:I

.field private mHasBottomPart:Z

.field private mHasGradient:Z

.field private mHasLeftPart:Z

.field private mHasRightPart:Z

.field public mRectangleType:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    const/4 v1, 0x1

    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const v0, 0x40311a

    iput v0, p0, Lcom/dchoc/hud/RoundRectangle;->COLOR_BORDER:I

    const v0, -0xa266f

    iput v0, p0, Lcom/dchoc/hud/RoundRectangle;->COLOR_TOP:I

    const/16 v0, -0x135d

    iput v0, p0, Lcom/dchoc/hud/RoundRectangle;->COLOR_MIDDLE:I

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasGradient:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    iput p1, p0, Lcom/dchoc/hud/RoundRectangle;->mRectangleType:I

    invoke-direct {p0}, Lcom/dchoc/hud/RoundRectangle;->loadAssets()V

    return-void
.end method

.method public constructor <init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;)V
    .locals 2

    const/4 v1, 0x1

    const/16 v0, 0x9

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    const v0, 0x40311a

    iput v0, p0, Lcom/dchoc/hud/RoundRectangle;->COLOR_BORDER:I

    const v0, -0xa266f

    iput v0, p0, Lcom/dchoc/hud/RoundRectangle;->COLOR_TOP:I

    const/16 v0, -0x135d

    iput v0, p0, Lcom/dchoc/hud/RoundRectangle;->COLOR_MIDDLE:I

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasGradient:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    iput-boolean v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    iput p1, p0, Lcom/dchoc/hud/RoundRectangle;->mRectangleType:I

    invoke-virtual {p0, p2}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    invoke-virtual {p0, p3}, Lcom/dchoc/hud/RoundRectangle;->setParent(Lcom/dchoc/hud/HUDObject;)V

    invoke-direct {p0}, Lcom/dchoc/hud/RoundRectangle;->loadAssets()V

    return-void
.end method

.method private drawOrangeRectangle(II)V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mIsMirrored:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    int-to-float v1, v1

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v1, p1

    int-to-float v1, v1

    int-to-float v2, p2

    invoke-virtual {v0, v1, v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FFI)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    add-int/2addr v0, p1

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelMiddle:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, p2, v1, v2}, Lcom/dchoc/hud/RoundRectangle;->tileRect(IIILcom/dchoc/spriteobject/SpriteObject;)V

    :goto_0
    invoke-virtual {p0, p1, p2}, Lcom/dchoc/hud/RoundRectangle;->setPosition(II)V

    invoke-virtual {p0}, Lcom/dchoc/hud/RoundRectangle;->drawDebug()V

    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    add-int/2addr v0, p1

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelMiddle:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v0, p2, v1, v2}, Lcom/dchoc/hud/RoundRectangle;->tileRect(IIILcom/dchoc/spriteobject/SpriteObject;)V

    goto :goto_0
.end method

.method private drawOverlayRectangle(II)V
    .locals 8

    const/4 v7, 0x0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v1, p2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v2, p2

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    sub-int v2, v0, v1

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    move v0, v1

    :goto_0
    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v0, v3, :cond_1

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v3, v0

    add-int v4, v1, v2

    if-le v3, v4, :cond_0

    add-int v3, v1, v2

    sub-int/2addr v3, v0

    :cond_0
    add-int v3, p1, v1

    add-int v4, v1, v2

    sget-object v5, Lcom/dchoc/hud/RoundRectangle;->mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    invoke-static {v3, v7, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

    add-int v4, p1, v0

    invoke-virtual {v3, v4, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v0, v3

    goto :goto_0

    :cond_1
    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    sub-int v2, v0, v1

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    move v0, v1

    :goto_1
    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v3, v2

    if-gt v0, v3, :cond_3

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v3, v0

    add-int v4, v1, v2

    if-le v3, v4, :cond_2

    add-int v3, v1, v2

    sub-int/2addr v3, v0

    :cond_2
    add-int v3, p1, v1

    add-int v4, v1, v2

    sget-object v5, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    invoke-static {v3, v7, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    add-int v4, p1, v0

    iget v5, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v5, p2

    sget-object v6, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v0, v3

    goto :goto_1

    :cond_3
    return-void
.end method

.method private drawTabRectangle(II)V
    .locals 6

    const v4, 0x4e3825

    const/4 v5, 0x0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabRightUp:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTabRightUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    add-int/2addr v1, p2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-static {p1, v1, v2, v0}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    add-int/2addr v2, p2

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-static {v1, v2, v3, v0}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabRightUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTabTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    invoke-static {v1, p2, v0, v2}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const v0, 0xc7a97c

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    add-int/2addr v0, p1

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    add-int/2addr v1, p2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTabRightUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v4, Lcom/dchoc/hud/RoundRectangle;->mTabTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    add-int/2addr v0, p1

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    add-int/2addr v1, p2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v4, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    return-void
.end method

.method private drawTouchBgRectangle(II)V
    .locals 5

    const/4 v4, 0x0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v1, p2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v2, p2

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    const v0, 0x4f4b36

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    add-int/2addr v0, p1

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    invoke-static {v0, p2, v1, v2}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, p2

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-static {p1, v0, v1, v2}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    return-void
.end method

.method private drawTouchMask(II)V
    .locals 5

    const/4 v4, 0x0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mMaskRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v1, p2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mMaskLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v1, p1

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mMaskRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v2, p2

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mMaskRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    return-void
.end method

.method private drawYellowRectangle(II)V
    .locals 11

    const/16 v10, -0x135d

    const v9, 0x40311a

    const v8, -0xa266f

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v2, p1

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, v2, p2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v2, p2

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int/2addr v2, v3

    invoke-virtual {v0, p1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v2, p1

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v3, p2

    sget-object v4, Lcom/dchoc/hud/RoundRectangle;->mYellowRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    sub-int/2addr v3, v4

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_3
    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_6

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    :goto_0
    sub-int/2addr v2, v0

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    if-eqz v0, :cond_7

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    :goto_1
    sub-int/2addr v2, v0

    invoke-static {v9}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_8

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    :goto_2
    add-int/2addr v0, p1

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    invoke-static {v0, p2, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v0, :cond_c

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_9

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    :goto_3
    sub-int/2addr v2, v0

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    if-eqz v0, :cond_a

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    :goto_4
    sub-int v4, v2, v0

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_b

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    :goto_5
    move v2, v0

    :goto_6
    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v3, v4

    if-gt v2, v3, :cond_c

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int v5, v2, v3

    add-int v6, v0, v4

    if-le v5, v6, :cond_4

    add-int v3, v0, v4

    sub-int/2addr v3, v2

    :cond_4
    if-lez v3, :cond_5

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    add-int v5, p1, v2

    iget v6, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    add-int/2addr v6, p2

    sget-object v7, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-virtual {v3, v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_5
    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_6

    :cond_6
    move v0, v1

    goto/16 :goto_0

    :cond_7
    move v0, v1

    goto/16 :goto_1

    :cond_8
    move v0, v1

    goto/16 :goto_2

    :cond_9
    move v0, v1

    goto :goto_3

    :cond_a
    move v0, v1

    goto :goto_4

    :cond_b
    move v0, v1

    goto :goto_5

    :cond_c
    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-static {v9}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    add-int v3, p2, v0

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v4, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v4

    sub-int v4, v0, v4

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v0, :cond_d

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v0

    :goto_7
    sub-int v0, v4, v0

    invoke-static {p1, v3, v2, v0}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    move v0, v2

    :goto_8
    iget-boolean v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    if-eqz v2, :cond_19

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mYellowLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-static {v9}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    add-int/2addr v2, p1

    sub-int v4, v2, v3

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v2

    add-int v5, p2, v2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v6, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v6

    sub-int v6, v2, v6

    iget-boolean v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v2, :cond_e

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v2

    :goto_9
    sub-int v2, v6, v2

    invoke-static {v4, v5, v3, v2}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    move v2, v3

    :goto_a
    invoke-static {v8}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v3, :cond_f

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    :goto_b
    add-int v4, p1, v3

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int v5, p2, v3

    iget v6, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    if-eqz v3, :cond_10

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    :goto_c
    sub-int/2addr v6, v3

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    if-eqz v3, :cond_11

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    :goto_d
    sub-int v3, v6, v3

    sget-object v6, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    sget-object v7, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v7, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v7

    sub-int/2addr v6, v7

    invoke-static {v4, v5, v3, v6}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasGradient:Z

    if-eqz v3, :cond_15

    invoke-static {v8}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    add-int v4, p1, v0

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int v5, p2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sub-int/2addr v3, v0

    sub-int v6, v3, v2

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v7, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v7, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v7

    sub-int v7, v3, v7

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v3, :cond_12

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    :goto_e
    sub-int v3, v7, v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v4, v5, v6, v3, v1}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    invoke-static {v10}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    invoke-static {v8}, Lcom/dchoc/opengl/OGL;->setColor2ARGB(I)V

    add-int v4, p1, v0

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int v5, p2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v6, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    sub-int v6, v3, v6

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v3, :cond_13

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    :goto_f
    sub-int v3, v6, v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v5

    iget v5, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sub-int v0, v5, v0

    sub-int v2, v0, v2

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v5, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    sub-int v5, v0, v5

    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v0, :cond_14

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    :goto_10
    sub-int v0, v5, v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x1

    invoke-static {v4, v3, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->fillRectGradient(IIIIZ)V

    :goto_11
    return-void

    :cond_d
    move v0, v1

    goto/16 :goto_7

    :cond_e
    move v2, v1

    goto/16 :goto_9

    :cond_f
    move v3, v1

    goto/16 :goto_b

    :cond_10
    move v3, v1

    goto/16 :goto_c

    :cond_11
    move v3, v1

    goto/16 :goto_d

    :cond_12
    move v3, v1

    goto :goto_e

    :cond_13
    move v3, v1

    goto :goto_f

    :cond_14
    move v0, v1

    goto :goto_10

    :cond_15
    invoke-static {v8}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    add-int v4, p1, v0

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int v5, p2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sub-int/2addr v3, v0

    sub-int v6, v3, v2

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v7, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v7, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v7

    sub-int v7, v3, v7

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v3, :cond_17

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    :goto_12
    sub-int v3, v7, v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {v4, v5, v6, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    add-int v4, p1, v0

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int v5, p2, v3

    iget v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v6, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    sub-int v6, v3, v6

    iget-boolean v3, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v3, :cond_18

    sget-object v3, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    :goto_13
    sub-int v3, v6, v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v3, v5

    iget v5, p0, Lcom/dchoc/hud/RoundRectangle;->mWidth:I

    sub-int v0, v5, v0

    sub-int/2addr v0, v2

    iget v2, p0, Lcom/dchoc/hud/RoundRectangle;->mHeight:I

    sget-object v5, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    sub-int/2addr v2, v5

    iget-boolean v5, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    if-eqz v5, :cond_16

    sget-object v5, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    :cond_16
    sub-int v1, v2, v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x1

    invoke-static {v4, v3, v0, v1}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    goto/16 :goto_11

    :cond_17
    move v3, v1

    goto :goto_12

    :cond_18
    move v3, v1

    goto :goto_13

    :cond_19
    move v2, v1

    goto/16 :goto_a

    :cond_1a
    move v0, v1

    goto/16 :goto_8
.end method

.method private loadAssets()V
    .locals 3

    const v2, 0x1389b

    const v1, 0x13834

    sget-boolean v0, Lcom/dchoc/hud/RoundRectangle;->smAssetsLoaded:Z

    if-nez v0, :cond_0

    const v0, 0x1387b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13870

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13830

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x138c2

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13887

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowBottom:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mYellowLeft:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13844

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13858

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13868

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13883

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTouchBgRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13864

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x138af

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1384c

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x138ab

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13838

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayUp:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13854

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOverlayDown:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1388b

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabLeftUp:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1383c

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabRightUp:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v2}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabTop:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v1}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mTabLeft:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13adc

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskLeftTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ad8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskRightTop:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ad4

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskLeftBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ad0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mMaskRightBottom:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13acc

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ac4

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelMiddle:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13ac8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/hud/RoundRectangle;->smAssetsLoaded:Z

    :cond_0
    return-void
.end method

.method private static tileRect(IIILcom/dchoc/spriteobject/SpriteObject;)V
    .locals 5

    const/4 v4, 0x0

    move v0, p0

    :goto_0
    add-int v1, p0, p2

    invoke-virtual {p3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    add-int/2addr v1, v2

    if-gt v0, v1, :cond_2

    invoke-virtual {p3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int v2, v0, v1

    add-int v3, p0, p2

    if-le v2, v3, :cond_0

    add-int v1, p0, p2

    sub-int/2addr v1, v0

    :cond_0
    if-lez v1, :cond_1

    add-int v1, p0, p2

    sget-object v2, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelMiddle:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-static {p0, v4, v1, v2}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v1, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelMiddle:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    invoke-virtual {p3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v1

    add-int/2addr v0, v1

    goto :goto_0

    :cond_2
    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 0

    return-void
.end method

.method public draw()V
    .locals 9

    const/4 v8, 0x0

    iget v1, p0, Lcom/dchoc/hud/RoundRectangle;->mPosX:I

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mPosY:I

    iget-object v2, p0, Lcom/dchoc/hud/RoundRectangle;->mParent:Lcom/dchoc/hud/HUDObject;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/RoundRectangle;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDObject;->getX()I

    move-result v2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/hud/RoundRectangle;->mParent:Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDObject;->getY()I

    move-result v2

    add-int/2addr v0, v2

    :cond_0
    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v7

    invoke-static {v8, v8, v6, v7}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    iget v6, p0, Lcom/dchoc/hud/RoundRectangle;->mRectangleType:I

    packed-switch v6, :pswitch_data_0

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/hud/RoundRectangle;->drawDebug()V

    invoke-static {v2, v3, v4, v5}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    return-void

    :pswitch_0
    invoke-direct {p0, v1, v0}, Lcom/dchoc/hud/RoundRectangle;->drawYellowRectangle(II)V

    goto :goto_0

    :pswitch_1
    invoke-direct {p0, v1, v0}, Lcom/dchoc/hud/RoundRectangle;->drawTouchBgRectangle(II)V

    goto :goto_0

    :pswitch_2
    invoke-direct {p0, v1, v0}, Lcom/dchoc/hud/RoundRectangle;->drawOverlayRectangle(II)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0, v1, v0}, Lcom/dchoc/hud/RoundRectangle;->drawTabRectangle(II)V

    goto :goto_0

    :pswitch_4
    invoke-direct {p0, v1, v0}, Lcom/dchoc/hud/RoundRectangle;->drawTouchMask(II)V

    goto :goto_0

    :pswitch_5
    invoke-direct {p0, v1, v0}, Lcom/dchoc/hud/RoundRectangle;->drawOrangeRectangle(II)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public getLeftBorderHeight()I
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mRectangleType:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :pswitch_0
    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public getLeftBorderWidth()I
    .locals 2

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mRectangleType:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :pswitch_0
    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mIsMirrored:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public getRightBorderWidth()I
    .locals 2

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/hud/RoundRectangle;->mRectangleType:I

    packed-switch v0, :pswitch_data_0

    const/4 v0, -0x1

    :goto_0
    return v0

    :pswitch_0
    iget-boolean v0, p0, Lcom/dchoc/hud/RoundRectangle;->mIsMirrored:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelLeft:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/hud/RoundRectangle;->mOrangeLabelRight:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x5
        :pswitch_0
    .end packed-switch
.end method

.method public logicUpdate(I)V
    .locals 0

    return-void
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 0

    return-void
.end method

.method public setBottomPart(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasBottomPart:Z

    return-void
.end method

.method public setGradient(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasGradient:Z

    return-void
.end method

.method public setLeftPart(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasLeftPart:Z

    return-void
.end method

.method public setRightPart(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/hud/RoundRectangle;->mHasRightPart:Z

    return-void
.end method
