.class public Lcom/dchoc/windows/WindowTooltip;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final SEPARATOR:Ljava/lang/String; = "/"

.field public static final SPACE:Ljava/lang/String; = " "

.field private static final TEXT:[S

.field private static final TOOLTIP_OPEN_UNTIL_ACTION:[I

.field public static final TOUCH_TYPE_HOLD:B = 0x0t

.field public static final TOUCH_TYPE_NONE:B = -0x1t

.field public static final TOUCH_TYPE_TAPPED:B = 0x1t

.field public static final TYPE_BOTTOM_HUD_FIRST:B = 0x7t

.field public static final TYPE_BOTTOM_HUD_LAST:B = 0x17t

.field public static final TYPE_DIALOG_CENTER_CAMERA:B = 0x18t

.field public static final TYPE_DIALOG_FIRST:B = 0x18t

.field public static final TYPE_DIALOG_LAST:B = 0x18t

.field public static final TYPE_HUD_ACCEPT:B = 0xet

.field public static final TYPE_HUD_AMMO:B = 0x17t

.field public static final TYPE_HUD_BRICKS:B = 0x1t

.field public static final TYPE_HUD_CANCEL:B = 0xct

.field public static final TYPE_HUD_CASH:B = 0x6t

.field public static final TYPE_HUD_COINS:B = 0x5t

.field public static final TYPE_HUD_CUSTOMIZE:B = 0x16t

.field public static final TYPE_HUD_EDIT:B = 0x9t

.field public static final TYPE_HUD_ENERGY:B = 0x2t

.field public static final TYPE_HUD_FOOD:B = 0x0t

.field public static final TYPE_HUD_GOBACK:B = 0xdt

.field public static final TYPE_HUD_GOHOME:B = 0x12t

.field public static final TYPE_HUD_HAPPINESS:B = 0x4t

.field public static final TYPE_HUD_INVENTORY:B = 0x8t

.field public static final TYPE_HUD_MARKET:B = 0x7t

.field public static final TYPE_HUD_ROTATE:B = 0xft

.field public static final TYPE_HUD_SELL:B = 0x10t

.field public static final TYPE_HUD_SETTINGS:B = 0xbt

.field public static final TYPE_HUD_SOCIAL:B = 0xat

.field public static final TYPE_HUD_STORE:B = 0x11t

.field public static final TYPE_HUD_SWITCH_WEAPON:B = 0x15t

.field public static final TYPE_HUD_VISIT_NEXT:B = 0x13t

.field public static final TYPE_HUD_VISIT_PREVIOUS:B = 0x14t

.field public static final TYPE_HUD_XP:B = 0x3t

.field public static final TYPE_NONE:B = -0x1t

.field public static final TYPE_SCENE_FIRST:B = 0x19t

.field public static final TYPE_SCENE_LAST:B = 0x1at

.field public static final TYPE_SCENE_OBJECT:B = 0x19t

.field public static final TYPE_SCENE_SPEECH_BUBBLE:B = 0x1at

.field public static final TYPE_TOP_HUD_CENTER_FIRST:B = 0x2t

.field public static final TYPE_TOP_HUD_CENTER_LAST:B = 0x4t

.field public static final TYPE_TOP_HUD_FIRST:B = 0x0t

.field public static final TYPE_TOP_HUD_LAST:B = 0x6t

.field public static final TYPE_TOP_HUD_LEFT_FIRST:B = 0x0t

.field public static final TYPE_TOP_HUD_LEFT_LAST:B = 0x1t

.field public static final TYPE_TOP_HUD_RIGHT_FIRST:B = 0x5t

.field public static final TYPE_TOP_HUD_RIGHT_LAST:B = 0x6t

.field private static smBottomBorder:I

.field private static smEnableTooltips:Z

.field private static smLoadText:Z

.field private static smParams:[Ljava/lang/String;

.field private static smTextIndex:I

.field private static smTexts:[Ljava/lang/String;

.field private static smTopBorder:I


# instance fields
.field private mBubble:Lcom/dchoc/hud/HUDBubble;

.field private mBubbleX:I

.field private mBubbleY:I

.field private mCloseAfterOpening:Z

.field private mCloseTimer:I

.field private mForcedText:Ljava/lang/String;

.field private mHealthBar:Lcom/dchoc/hud/HealthBar;

.field private mIsTopLayer:Z

.field private mLanguageIndex:I

.field private mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private mTargetX:F

.field private mTargetY:F

.field private mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

.field private mTipType:I

.field private mTouchType:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, -0x1

    new-array v0, v2, [I

    sput-object v0, Lcom/dchoc/windows/WindowTooltip;->TOOLTIP_OPEN_UNTIL_ACTION:[I

    const/16 v0, 0x19

    new-array v0, v0, [S

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowTooltip;->TEXT:[S

    sput v1, Lcom/dchoc/windows/WindowTooltip;->smTopBorder:I

    sput v1, Lcom/dchoc/windows/WindowTooltip;->smBottomBorder:I

    sput-boolean v2, Lcom/dchoc/windows/WindowTooltip;->smEnableTooltips:Z

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/windows/WindowTooltip;->smLoadText:Z

    return-void

    :array_0
    .array-data 2
        0x31ds
        0x31cs
        0x31es
        0x320s
        0x31fs
        0x31as
        0x31bs
        0x65s
        0x3bs
        0x62s
        0x9a9s
        0x9fes
        0x61s
        0xa30s
        0xa03s
        0x9ffs
        0xa00s
        0xa01s
        0x67s
        0x9cfs
        0x9d0s
        0x10s
        0x64s
        0xb6s
        0xa84s
    .end array-data
.end method

.method public constructor <init>()V
    .locals 5

    const/4 v4, 0x1

    const/4 v1, 0x0

    const/4 v3, -0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    iput v3, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTooltip;->setAsTooltipBubble()V

    iput v3, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowTooltip;->mFadeBackground:Z

    new-instance v0, Lcom/dchoc/hud/HUDBubble;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDBubble;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDBubble;->setAsTooltip()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDBubble;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    sget-boolean v0, Lcom/dchoc/windows/WindowTooltip;->smLoadText:Z

    if-eqz v0, :cond_1

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->TEXT:[S

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->TEXT:[S

    aget-short v2, v2, v0

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x307

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x30f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x671

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x30a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x2d

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x162

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x305

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x314

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x14

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x15

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x16

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x17

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    const/16 v0, 0x317

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    new-array v0, v4, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    sput-boolean v1, Lcom/dchoc/windows/WindowTooltip;->smLoadText:Z

    :cond_1
    sget v0, Lcom/dchoc/windows/WindowTooltip;->smTopBorder:I

    if-ne v0, v3, :cond_2

    const v0, 0x10019

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/windows/WindowTooltip;->smTopBorder:I

    :cond_2
    sget v0, Lcom/dchoc/windows/WindowTooltip;->smBottomBorder:I

    if-ne v0, v3, :cond_3

    const v0, 0x10074

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/16 v1, 0x63

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/windows/WindowTooltip;->smBottomBorder:I

    :cond_3
    return-void
.end method

.method public static addText(Ljava/lang/String;)Z
    .locals 2

    sget v0, Lcom/dchoc/windows/WindowTooltip;->smTextIndex:I

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    sget v1, Lcom/dchoc/windows/WindowTooltip;->smTextIndex:I

    aput-object p0, v0, v1

    sget v0, Lcom/dchoc/windows/WindowTooltip;->smTextIndex:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/windows/WindowTooltip;->smTextIndex:I

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private afterCloseActions()V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iput v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    iput-byte v1, p0, Lcom/dchoc/windows/WindowTooltip;->mPositionType:B

    return-void
.end method

.method private centerText()V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getWidth()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    sub-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getY()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getHeight()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getHeight()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    sub-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setPosition(II)V

    return-void
.end method

.method private static clearExtraTextArray()V
    .locals 3

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/windows/WindowTooltip;->smTextIndex:I

    :goto_0
    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private enableBubbleTextScale(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDBubble;->enableCenterScale(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->enableCenterScale(Z)V

    return-void
.end method

.method public static enableTooltips(Z)V
    .locals 0

    sput-boolean p0, Lcom/dchoc/windows/WindowTooltip;->smEnableTooltips:Z

    return-void
.end method

.method private getBorderHeight()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDBubble;->getBackground()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    return v0
.end method

.method private getBorderWidth()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDBubble;->getBackground()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    return v0
.end method

.method public static isEnableTooltips()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/windows/WindowTooltip;->smEnableTooltips:Z

    return v0
.end method

.method private setBubbleDimensions(IIII)V
    .locals 2

    const/4 v1, -0x1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v0

    if-eq v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDBubble;->getY()I

    move-result v0

    if-ne v0, v1, :cond_1

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/dchoc/hud/HUDBubble;->setSizes(IIII)V

    :goto_0
    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->centerText()V

    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, p3, p4}, Lcom/dchoc/hud/HUDBubble;->setSize(II)V

    goto :goto_0
.end method

.method private setBubbleSize()V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getTextWidth()I

    move-result v0

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->getBorderWidth()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getHeight()I

    move-result v1

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->getBorderHeight()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2, v0}, Lcom/dchoc/hud/HUDBubble;->setWidth(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDBubble;->setHeight(I)V

    return-void
.end method

.method private setCounterText(II)V
    .locals 11

    const/4 v10, -0x1

    const/4 v9, 0x3

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v6, 0x0

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v1, 0x1a

    if-ne v0, v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/windows/WindowTooltip;->clearExtraTextArray()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    if-nez v0, :cond_7

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/ConstructionObject;

    move-object v1, v2

    check-cast v1, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/ConstructionItem;->getActions()[I

    move-result-object v4

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getState()I

    move-result v5

    if-nez v5, :cond_5

    if-eq p1, v10, :cond_4

    if-eq p2, v10, :cond_4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    :goto_1
    if-eqz v4, :cond_2

    array-length v0, v4

    if-lt v0, v7, :cond_2

    aget v0, v4, v6

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    :cond_2
    invoke-virtual {v1}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v0

    if-lez v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/ConstructionItem;->getStonePerClick()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v6

    const/16 v0, 0x30f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    :cond_3
    invoke-virtual {v1}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v0

    if-lez v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/ConstructionItem;->getCoinsPerClick()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v6

    const/16 v0, 0x310

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/idead/objects/ConstructionObject;->getClicks()I

    move-result v0

    invoke-virtual {v1}, Lcom/dchoc/idead/items/ConstructionItem;->getRequiredClicks()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "/"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto :goto_1

    :cond_5
    if-ne v5, v7, :cond_6

    invoke-static {v3}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    check-cast v2, Lcom/dchoc/idead/items/ConstructionItem;

    invoke-virtual {v2}, Lcom/dchoc/idead/items/ConstructionItem;->getCollectibleItems()[[I

    move-result-object v0

    if-eqz v0, :cond_0

    if-eqz v4, :cond_0

    array-length v0, v4

    if-lt v0, v8, :cond_0

    aget v0, v4, v7

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_6
    invoke-static {v3}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    if-eqz v4, :cond_0

    array-length v0, v4

    if-lt v0, v9, :cond_0

    aget v0, v4, v8

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_7
    if-ne v0, v8, :cond_8

    invoke-static {v3}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_8
    const/4 v1, 0x5

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/FenceObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getHealth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FenceObject;->getMaxHealth()I

    move-result v0

    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v6

    invoke-static {v3}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v2, 0x2d

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v2, v3}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_9
    if-ne v0, v9, :cond_a

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootObject;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootObject;->getHealth()I

    move-result v0

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v1, v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x162

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_a
    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v1

    check-cast v1, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FarmingItem;->getActions()[I

    move-result-object v2

    invoke-static {v3}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v3

    if-nez v3, :cond_c

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-virtual {v1}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v1

    if-eqz v1, :cond_c

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v1

    if-nez v1, :cond_c

    :cond_b
    aget v0, v2, v7

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_c
    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v1

    if-eqz v1, :cond_d

    aget v0, v2, v8

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0

    :cond_d
    invoke-virtual {v0}, Lcom/dchoc/idead/objects/FarmingObject;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    aget v0, v2, v9

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowTooltip;->addText(Ljava/lang/String;)Z

    goto/16 :goto_0
.end method

.method private setTextField()V
    .locals 7

    const/4 v3, 0x0

    const/4 v6, -0x1

    const/4 v5, 0x3

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mForcedText:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mForcedText:Ljava/lang/String;

    invoke-virtual {v0, v1, v5}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setText(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getTextWidth()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getTextHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setSize(II)V

    :goto_0
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mLanguageIndex:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v1

    if-eq v0, v1, :cond_0

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->updateBubbleSize()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v0

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mLanguageIndex:I

    :cond_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    if-eq v0, v6, :cond_0

    const-string v1, ""

    sget-object v4, Lcom/dchoc/hud/HUDAutoTextField;->LINE_CHANGE_SYMBOL:Ljava/lang/String;

    move v2, v3

    :goto_1
    sget-object v0, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    array-length v0, v0

    if-ge v2, v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    aget-object v0, v0, v2

    if-eqz v0, :cond_2

    if-lez v2, :cond_a

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->smTexts:[Ljava/lang/String;

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_2
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v2, 0x19

    if-lt v0, v2, :cond_7

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v2, 0x1a

    if-gt v0, v2, :cond_7

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v2

    const/4 v0, 0x0

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getType()I

    move-result v3

    if-ne v3, v5, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    check-cast v0, Lcom/dchoc/idead/objects/LootObject;

    :cond_4
    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/dchoc/idead/objects/LootObject;->isAlive()Z

    move-result v0

    if-nez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_5
    :goto_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0, v1, v5}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setText(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getTextWidth()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getTextHeight()I

    move-result v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setSize(II)V

    goto/16 :goto_0

    :cond_6
    invoke-virtual {v2}, Lcom/dchoc/idead/items/Item;->getAction()I

    move-result v0

    if-eq v0, v6, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_7
    const-string v0, ""

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_8
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    if-ne v0, v5, :cond_9

    sget-object v0, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getXpForLevelUp()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->TEXT:[S

    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    aget-short v1, v1, v2

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->smParams:[Ljava/lang/String;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_3

    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowTooltip;->TEXT:[S

    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    aget-short v1, v1, v2

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_3

    :cond_a
    move-object v0, v1

    goto/16 :goto_2
.end method

.method private updateBubbleSize()V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setBubbleSize()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->updatePositionWithTarget()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->centerText()V

    return-void
.end method

.method private updatePosition()V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenX()F

    move-result v2

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenY()F

    move-result v3

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v1

    sub-float v1, v3, v1

    mul-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetX:F

    cmpl-float v1, v2, v1

    if-nez v1, :cond_2

    iget v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetY:F

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_0

    :cond_2
    iput v2, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetX:F

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetY:F

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->updatePositionWithTarget()V

    goto :goto_0
.end method

.method private updatePositionWithTarget()V
    .locals 12

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v1, 0x1a

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-byte v1, p0, Lcom/dchoc/windows/WindowTooltip;->mPositionType:B

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDBubble;->getPipkaWidth()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getPipkaHeight()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v0 .. v8}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIZZI)[I

    move-result-object v0

    :goto_0
    const/4 v1, 0x0

    aget v1, v0, v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleX:I

    const/4 v1, 0x1

    aget v1, v0, v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleY:I

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleX:I

    iget v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleY:I

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDBubble;->setPosition(II)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->centerText()V

    const/4 v1, 0x2

    aget v0, v0, v1

    int-to-byte v0, v0

    iput-byte v0, p0, Lcom/dchoc/windows/WindowTooltip;->mPositionType:B

    iget-byte v0, p0, Lcom/dchoc/windows/WindowTooltip;->mPositionType:B

    packed-switch v0, :pswitch_data_0

    :goto_1
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-byte v1, p0, Lcom/dchoc/windows/WindowTooltip;->mPositionType:B

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getHeight()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDBubble;->getPipkaWidth()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getPipkaHeight()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, -0x1

    invoke-static/range {v0 .. v8}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIZZI)[I

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    iget-byte v1, p0, Lcom/dchoc/windows/WindowTooltip;->mPositionType:B

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    invoke-virtual {v2}, Lcom/dchoc/hud/HealthBar;->getPositionType()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDBubble;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getPipkaWidth()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDBubble;->getPipkaHeight()I

    move-result v6

    iget-object v7, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    invoke-virtual {v7}, Lcom/dchoc/hud/HealthBar;->getWidth()I

    move-result v7

    iget-object v8, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    invoke-virtual {v8}, Lcom/dchoc/hud/HealthBar;->getHeight()I

    move-result v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, -0x1

    invoke-static/range {v0 .. v11}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPositionTypeXY(Lcom/dchoc/idead/isometric/IsometricObject;IIIIIIIIZZI)[I

    move-result-object v0

    goto/16 :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_1

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_1

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_1

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method


# virtual methods
.method public checkCloseAfterAction(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-ne p1, v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->hasActionWith(Lcom/dchoc/idead/isometric/IsometricObject;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    :cond_0
    return-void
.end method

.method public checkCloseAfterRelease()V
    .locals 5

    const/16 v4, 0x18

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    const/4 v2, 0x1

    if-eq v0, v2, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    if-eqz v0, :cond_2

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->TOOLTIP_OPEN_UNTIL_ACTION:[I

    array-length v2, v2

    if-ge v0, v2, :cond_2

    sget-object v2, Lcom/dchoc/windows/WindowTooltip;->TOOLTIP_OPEN_UNTIL_ACTION:[I

    aget v2, v2, v0

    iget v3, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    if-ne v2, v3, :cond_1

    :cond_0
    :goto_1
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v2, 0x1a

    if-eq v0, v2, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    if-lt v0, v4, :cond_3

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    if-le v0, v4, :cond_0

    :cond_3
    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    goto :goto_1
.end method

.method public closeTooltip(Z)V
    .locals 2

    if-nez p1, :cond_2

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseAfterOpening:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseAfterOpening:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    if-nez v0, :cond_0

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTooltip;->close()V

    goto :goto_0
.end method

.method public getTargetObject()Lcom/dchoc/idead/isometric/IsometricObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    return-object v0
.end method

.method public getTooltipType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    return v0
.end method

.method public getTouchType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    return v0
.end method

.method public initNewTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)V
    .locals 1

    const/high16 v0, -0x40800000    # -1.0f

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetX:F

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetY:F

    iput-object p1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-static {}, Lcom/dchoc/windows/WindowTooltip;->clearExtraTextArray()V

    return-void
.end method

.method public isTopLayer()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTooltip;->mIsTopLayer:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 7

    const/4 v6, -0x1

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    const/4 v5, 0x0

    const/4 v4, 0x1

    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    const/4 v3, 0x2

    if-eq v2, v3, :cond_0

    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_1

    :cond_0
    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mTooltipScaleTimer:I

    int-to-float v2, v2

    const/high16 v3, 0x437a0000    # 250.0f

    div-float/2addr v2, v3

    cmpl-float v3, v2, v0

    if-lez v3, :cond_7

    :goto_0
    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDBubble;->setScaleFactor(F)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->setScaleFactor(F)V

    :cond_1
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    if-eq v0, v4, :cond_2

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    :cond_2
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseAfterOpening:Z

    if-eqz v0, :cond_8

    iput-boolean v5, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseAfterOpening:Z

    const/16 v0, 0x3e8

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    :cond_3
    :goto_1
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    if-ne v0, v4, :cond_5

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseAfterOpening:Z

    if-nez v0, :cond_5

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    if-nez v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->isCloseAfterOpening()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    invoke-virtual {v0}, Lcom/dchoc/hud/HealthBar;->getCloseTimer()I

    move-result v0

    if-lez v0, :cond_5

    :cond_4
    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowTooltip;->closeTooltip(Z)V

    :cond_5
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    if-eq v0, v4, :cond_6

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_6

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    const/16 v1, 0x1a

    if-gt v0, v1, :cond_6

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->updatePosition()V

    :cond_6
    return-void

    :cond_7
    cmpg-float v0, v2, v1

    if-gez v0, :cond_a

    move v0, v1

    goto :goto_0

    :cond_8
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    if-lez v0, :cond_3

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    if-gtz v0, :cond_3

    iput v5, p0, Lcom/dchoc/windows/WindowTooltip;->mCloseTimer:I

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTooltip;->close()V

    goto :goto_1

    :cond_9
    iget v0, p0, Lcom/dchoc/windows/WindowTooltip;->mState:I

    if-ne v0, v4, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, v6, v6}, Lcom/dchoc/hud/HUDBubble;->setPosition(II)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->afterCloseActions()V

    goto :goto_1

    :cond_a
    move v0, v2

    goto :goto_0
.end method

.method protected setState(B)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :goto_0
    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->setState(I)V

    return-void

    :pswitch_0
    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowTooltip;->enableBubbleTextScale(Z)V

    goto :goto_0

    :pswitch_1
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowTooltip;->enableBubbleTextScale(Z)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_1
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public setTooltip(IIIIIILcom/dchoc/hud/HealthBar;Ljava/lang/String;)V
    .locals 9

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    iput p1, p0, Lcom/dchoc/windows/WindowTooltip;->mTipType:I

    move-object/from16 v0, p7

    iput-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mHealthBar:Lcom/dchoc/hud/HealthBar;

    move-object/from16 v0, p8

    iput-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mForcedText:Ljava/lang/String;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v1

    iput v1, p0, Lcom/dchoc/windows/WindowTooltip;->mLanguageIndex:I

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDBubble;->disablePipkaPosition()V

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v1, :cond_0

    if-eqz p7, :cond_3

    invoke-virtual/range {p7 .. p7}, Lcom/dchoc/hud/HealthBar;->getHealthCount()I

    move-result v1

    invoke-virtual/range {p7 .. p7}, Lcom/dchoc/hud/HealthBar;->getMaxCount()I

    move-result v2

    invoke-direct {p0, v1, v2}, Lcom/dchoc/windows/WindowTooltip;->setCounterText(II)V

    :cond_0
    :goto_0
    const/4 v1, -0x1

    if-eq p1, v1, :cond_1

    if-ltz p1, :cond_15

    const/16 v1, 0x17

    if-gt p1, v1, :cond_15

    :cond_1
    iget v1, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    :cond_2
    :goto_1
    return-void

    :cond_3
    const/4 v1, -0x1

    const/4 v2, -0x1

    invoke-direct {p0, v1, v2}, Lcom/dchoc/windows/WindowTooltip;->setCounterText(II)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x5

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setTextField()V

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getTextWidth()I

    move-result v2

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->getBorderWidth()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int v5, v2, v3

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getHeight()I

    move-result v2

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->getBorderHeight()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    add-int v6, v2, v3

    const/4 v2, -0x1

    if-ne p1, v2, :cond_a

    move v2, p2

    :cond_5
    :goto_2
    const/4 v3, -0x1

    if-eq p6, v3, :cond_c

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3, p6}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    :cond_6
    :goto_3
    if-ltz p1, :cond_7

    const/4 v3, 0x6

    if-le p1, v3, :cond_8

    :cond_7
    const/4 v3, 0x7

    if-lt p1, v3, :cond_1b

    const/16 v3, 0x17

    if-gt p1, v3, :cond_1b

    :cond_8
    if-gez v2, :cond_13

    :goto_4
    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_9

    iget-object v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDBubble;->getY()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_14

    :cond_9
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTooltip;->open()V

    :goto_5
    invoke-direct {p0, v1, p3, v5, v6}, Lcom/dchoc/windows/WindowTooltip;->setBubbleDimensions(IIII)V

    goto :goto_1

    :cond_a
    shr-int/lit8 v2, p4, 0x1

    add-int/2addr v2, p2

    shr-int/lit8 v3, v5, 0x1

    sub-int/2addr v2, v3

    const/4 v3, -0x1

    if-ltz p1, :cond_b

    const/4 v7, 0x6

    if-gt p1, v7, :cond_b

    add-int v3, p3, p5

    iget-object v7, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v7}, Lcom/dchoc/hud/HUDBubble;->getPipkaHeight()I

    move-result v7

    add-int/2addr v3, v7

    add-int p3, v3, v1

    :goto_6
    const/16 v3, 0x17

    if-ne p1, v3, :cond_5

    move v2, p2

    goto :goto_2

    :cond_b
    const/4 v7, 0x7

    if-lt p1, v7, :cond_1c

    const/16 v7, 0x17

    if-gt p1, v7, :cond_1c

    sub-int v3, p3, v1

    iget-object v7, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v7}, Lcom/dchoc/hud/HUDBubble;->getPipkaHeight()I

    move-result v7

    sub-int/2addr v3, v7

    sub-int p3, v3, v6

    goto :goto_6

    :cond_c
    if-ltz p1, :cond_e

    const/4 v3, 0x1

    if-gt p1, v3, :cond_e

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v7, 0x6

    invoke-virtual {v3, v7}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    :cond_d
    :goto_7
    const/16 v3, 0xc

    if-ne p1, v3, :cond_6

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    shr-int/lit8 v7, p4, 0x1

    add-int/2addr v7, p2

    const/4 v8, -0x1

    invoke-virtual {v3, v7, v8}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosition(II)V

    goto :goto_3

    :cond_e
    const/4 v3, 0x2

    if-lt p1, v3, :cond_f

    const/4 v3, 0x4

    if-gt p1, v3, :cond_f

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v7, 0x7

    invoke-virtual {v3, v7}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_7

    :cond_f
    const/4 v3, 0x5

    if-lt p1, v3, :cond_10

    const/4 v3, 0x6

    if-gt p1, v3, :cond_10

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/16 v7, 0x8

    invoke-virtual {v3, v7}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_7

    :cond_10
    const/4 v3, 0x7

    if-lt p1, v3, :cond_d

    const/16 v3, 0x17

    if-gt p1, v3, :cond_d

    const/16 v3, 0xc

    if-ne p1, v3, :cond_11

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/16 v7, 0xb

    invoke-virtual {v3, v7}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_7

    :cond_11
    const/16 v3, 0x17

    if-ne p1, v3, :cond_12

    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/16 v7, 0x9

    invoke-virtual {v3, v7}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_7

    :cond_12
    iget-object v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/16 v7, 0xa

    invoke-virtual {v3, v7}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto :goto_7

    :cond_13
    add-int v3, v2, v5

    if-le v3, v4, :cond_1b

    sub-int v2, v4, v5

    sub-int v1, v2, v1

    goto/16 :goto_4

    :cond_14
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowTooltip;->setState(I)V

    goto/16 :goto_5

    :cond_15
    const/16 v1, 0x19

    if-lt p1, v1, :cond_1a

    const/16 v1, 0x1a

    if-gt p1, v1, :cond_1a

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setTextField()V

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mText:Lcom/dchoc/hud/HUDAutoTextFieldScale;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDAutoTextFieldScale;->getText()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_16

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    :cond_16
    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->afterCloseActions()V

    goto/16 :goto_1

    :cond_17
    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setBubbleSize()V

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_18

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDBubble;->getY()I

    move-result v1

    const/4 v2, -0x1

    if-ne v1, v2, :cond_19

    :cond_18
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowTooltip;->open()V

    :goto_8
    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->updatePosition()V

    goto/16 :goto_1

    :cond_19
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowTooltip;->setState(I)V

    goto :goto_8

    :cond_1a
    const/16 v1, 0x18

    if-lt p1, v1, :cond_2

    const/16 v1, 0x18

    if-gt p1, v1, :cond_2

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setTextField()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setBubbleSize()V

    packed-switch p1, :pswitch_data_0

    :goto_9
    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    iget v2, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleX:I

    iget v3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleY:I

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDBubble;->setPosition(II)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->centerText()V

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowTooltip;->setState(I)V

    goto/16 :goto_1

    :pswitch_0
    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDBubble;->setAsTooltip()V

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDBubble;->getPipkaWidth()I

    move-result v1

    add-int/2addr v1, p2

    iput v1, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleX:I

    iput p3, p0, Lcom/dchoc/windows/WindowTooltip;->mBubbleY:I

    goto :goto_9

    :cond_1b
    move v1, v2

    goto/16 :goto_4

    :cond_1c
    move p3, v3

    goto/16 :goto_6

    nop

    :pswitch_data_0
    .packed-switch 0x18
        :pswitch_0
    .end packed-switch
.end method

.method public setTooltip(IIIIILcom/dchoc/hud/HealthBar;)V
    .locals 9

    const/4 v6, -0x1

    const/4 v8, 0x0

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move-object v7, p6

    invoke-virtual/range {v0 .. v8}, Lcom/dchoc/windows/WindowTooltip;->setTooltip(IIIIIILcom/dchoc/hud/HealthBar;Ljava/lang/String;)V

    return-void
.end method

.method public setTooltip(ILcom/dchoc/hud/HealthBar;Ljava/lang/String;)V
    .locals 9

    const/4 v2, 0x0

    const/4 v6, -0x1

    move-object v0, p0

    move v1, p1

    move v3, v2

    move v4, v2

    move v5, v2

    move-object v7, p2

    move-object v8, p3

    invoke-virtual/range {v0 .. v8}, Lcom/dchoc/windows/WindowTooltip;->setTooltip(IIIIIILcom/dchoc/hud/HealthBar;Ljava/lang/String;)V

    return-void
.end method

.method public setTopLayer(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/windows/WindowTooltip;->mIsTopLayer:Z

    return-void
.end method

.method public setTouchType(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/windows/WindowTooltip;->mTouchType:I

    return-void
.end method

.method public updateCounterText(II)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowTooltip;->mTargetObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/windows/WindowTooltip;->setCounterText(II)V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowTooltip;->setTextField()V

    :cond_0
    return-void
.end method
