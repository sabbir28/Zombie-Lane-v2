.class public final Lcom/dchoc/windows/WindowNpcDialog;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final ALIGNMENT_CENTER:I = 0x1

.field private static final ALIGNMENT_LEFT:I = 0x2

.field private static final ALIGNMENT_NONE:I = -0x1

.field private static final ALIGNMENT_RIGHT:I = 0x3

.field private static final ALIGNMENT_TOP:I = 0x0

.field private static final BOX_ID_BUBBLE_BIG:I = 0x1

.field private static final BOX_ID_BUBBLE_SMALL:I = 0x2

.field private static final BOX_ID_BUTTON_LEFT:I = 0x3

.field private static final BOX_ID_BUTTON_MIDDLE:I = 0x4

.field private static final BOX_ID_BUTTON_MIDDLE_LARGE:I = 0xf

.field private static final BOX_ID_BUTTON_RIGHT:I = 0x5

.field private static final BOX_ID_BUTTON_TEXT:I = 0x6

.field private static final BOX_ID_ENERGY_BAR:I = 0xe

.field private static final BOX_ID_ICON_LEFT:I = 0xa

.field private static final BOX_ID_ICON_TOP:I = 0xb

.field private static final BOX_ID_PORTRAIT:I = 0xd

.field private static final BOX_ID_TEXT:I = 0x8

.field private static final BOX_ID_TEXT_WITH_BUTTON:I = 0x9

.field private static final BOX_ID_TITLE:I = 0x7

.field private static final ICONS:[I

.field private static final ICON_ALIGNMENT:[I

.field private static final IMAGE_ICON_HOTDOG:I = 0x104fc

.field private static final IMAGE_ICON_PUSHUP_NOTIFICATION:I = 0x107db

.field private static final IMAGE_NONE:I = -0x1

.field private static final IMAGE_PORTRAIT_JERRY:I = 0x105f9

.field private static final IMAGE_PORTRAIT_ROB:I = 0x10573

.field private static final IMAGE_PORTRAIT_ZOMBIE:I = 0x10563

.field public static final MODE_BRAINS:I = 0x4

.field public static final MODE_CENTER_CAMERA:I = 0x9

.field public static final MODE_CONNECTIVITY_REMINDER:I = 0x7

.field public static final MODE_CRAFTING_ADVICE:I = 0xa

.field public static final MODE_FREE_HOTDOG:I = 0x5

.field public static final MODE_INAPP_SALE:I = 0xe

.field public static final MODE_MORE_BRAINS:I = 0x0

.field public static final MODE_NIEGHBOR_INFO:I = 0xb

.field public static final MODE_NONE:I = -0x1

.field public static final MODE_OFFLINE:I = 0x3

.field public static final MODE_OUT_OF_ENERGY_SHOW_HUD:I = 0x8

.field public static final MODE_PLEASE_RATE_US:I = 0x1

.field public static final MODE_SCROLL_ZOOM:I = 0x6

.field public static final MODE_SHOW_NEIGHBOR_ICON:I = 0xd

.field public static final MODE_WIFI_UNAVAILABLE:I = 0xc

.field public static final MODE_ZOMBIES_AND_FRIENDS:I = 0x2

.field private static final PORTRAITS:[I

.field public static final SPEECH_BUBBLE_PORTRAIT_MARGIN:I = -0xa

.field private static final TEXTS_1:[I

.field private static final TEXTS_2:[I

.field private static final TEXTS_2_FONT:[I

.field private static final TEXT_ALIGNMENT_HORIZONTAL:[I

.field private static final TITLES:[I

.field private static mBubble:Lcom/dchoc/hud/HUDBubble;

.field private static mBubbleMargin:I

.field private static mButtonAppstore:Lcom/dchoc/hud/HUDButton;

.field private static mButtonCancel:Lcom/dchoc/hud/HUDButton;

.field private static mButtonFacebook:Lcom/dchoc/hud/HUDButton;

.field private static mButtonGoBack:Lcom/dchoc/hud/HUDButton;

.field private static mButtonInventory:Lcom/dchoc/hud/HUDButton;

.field private static mButtonNotNow:Lcom/dchoc/hud/HUDButton;

.field private static mButtonOk:Lcom/dchoc/hud/HUDButton;

.field private static mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

.field private static mButtonPlay:Lcom/dchoc/hud/HUDButton;

.field private static mButtonPost:Lcom/dchoc/hud/HUDButton;

.field private static mButtonRetry:Lcom/dchoc/hud/HUDButton;

.field private static mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

.field private static mIcon:Lcom/dchoc/hud/HUDImage;

.field private static mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static mMode:I

.field private static mPortrait:Lcom/dchoc/hud/HUDImage;

.field private static mText1:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mText2:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static mTooltip:Lcom/dchoc/windows/WindowTooltip;

.field private static smEnableSpotlight:Z

.field private static smMirror:Z

.field private static smNextWindow:I

.field private static smPortraitMarginX:I

.field private static smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSpotlightX:I

.field private static smSpotlightY:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/16 v1, 0xf

    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->TEXT_ALIGNMENT_HORIZONTAL:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->TITLES:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_2

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_1:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_3

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_2:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_4

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_2_FONT:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_5

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->PORTRAITS:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_6

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    new-array v0, v1, [I

    fill-array-data v0, :array_7

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->ICON_ALIGNMENT:[I

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/windows/WindowNpcDialog;->smNextWindow:I

    return-void

    :array_0
    .array-data 4
        0x2
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x1
        0x2
    .end array-data

    :array_1
    .array-data 4
        0x9e9
        0x9e8
        0x9e7
        0x9e6
        0xa2b
        0x8a8
        0xa28
        0xa6f
        0x6a1
        -0x1
        -0x1
        0x72b
        0x9e6
        0x72b
        0xb2c
    .end array-data

    :array_2
    .array-data 4
        0x9ed
        0x9ec
        0x9eb
        0x9ea
        0xa2c
        0x8a9
        0xa29
        0xa70
        0x20
        0xa2a
        0x573
        0xba6
        0xba9
        0xbaa
        0xb2d
    .end array-data

    :array_3
    .array-data 4
        -0x1
        0xa62
        0xa63
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_4
    .array-data 4
        0x3
        0x4
        0x4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
    .end array-data

    :array_5
    .array-data 4
        0x10563
        0x10573
        0x105f9
        0x105f9
        0x10563
        0x10573
        0x10573
        0x105f9
        0x10573
        0x10573
        0x10573
        0x10573
        0x10563
        0x10573
        0x10573
    .end array-data

    :array_6
    .array-data 4
        0x107db
        -0x1
        -0x1
        -0x1
        -0x1
        0x104fc
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x13df1
    .end array-data

    :array_7
    .array-data 4
        0x2
        -0x1
        -0x1
        -0x1
        -0x1
        0x0
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x2
        0x2
        0x2
        0x2
    .end array-data
.end method

.method public constructor <init>()V
    .locals 9

    const/4 v8, -0x1

    const/4 v7, 0x4

    const/4 v6, 0x6

    const/4 v5, 0x3

    const/4 v4, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13a88

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->initCollisions()V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load([I)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v1, v8}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setPositionY(I)V

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    sput v0, Lcom/dchoc/windows/WindowNpcDialog;->smPortraitMarginX:I

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0, v8}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d01

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d02

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d04

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v6}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d05

    const/16 v2, 0xf

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d03

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v6}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d06

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v6}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d08

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v5}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d09

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d07

    const/4 v2, 0x5

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v5}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d0a

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v0, v1, v2, v5}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x7d0a

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x2

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xa2e

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xa30

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xa2f

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x30

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xa2d

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x8aa

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x862

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->TITLES:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->TITLES:[I

    aget v1, v1, v0

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_1:[I

    aget v1, v1, v0

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_2:[I

    aget v1, v1, v0

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x7

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDBubble;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDBubble;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDBubble;->disablePipkaPosition()V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    sub-int/2addr v0, v1

    sput v0, Lcom/dchoc/windows/WindowNpcDialog;->mBubbleMargin:I

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    const v0, 0x10be2

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/windows/WindowTooltip;

    invoke-direct {v0}, Lcom/dchoc/windows/WindowTooltip;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowTooltip;->enableFadeBackground(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->setAsTooltipBubble()V

    new-instance v0, Lcom/dchoc/hud/HUDProgressbarEnergy;

    const v1, 0x10025

    const v2, 0x1003d

    const v3, 0x125ed

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDProgressbarEnergy;-><init>(III)V

    sput-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setRefDimensions()V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDProgressbarEnergy;->enableForcedPosition(Z)V

    sput v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    return-void
.end method

.method private resetButtonPositions(I)V
    .locals 6

    const/4 v5, 0x6

    const/4 v4, 0x3

    const/4 v3, 0x5

    const/4 v2, 0x4

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonRetry:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPlay:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    :goto_0
    return-void

    :pswitch_1
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xf

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPosition(Lcom/dchoc/spriteobject/CollisionBox;)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method private setButtons(Lcom/dchoc/hud/HUDBubble;I)V
    .locals 5

    const/4 v4, 0x1

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    sub-int/2addr v0, v1

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    packed-switch v1, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v3

    add-int/2addr v2, v3

    sub-int v0, v2, v0

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v2

    sub-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto :goto_0

    :pswitch_3
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonNotNow:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto/16 :goto_0

    :pswitch_4
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonGoBack:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto/16 :goto_0

    :pswitch_5
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto/16 :goto_0

    :pswitch_6
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    packed-switch v0, :pswitch_data_1

    :pswitch_7
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOk:Lcom/dchoc/hud/HUDButton;

    :goto_1
    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v2, 0xe

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0xb2e

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    :goto_2
    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setPositionX(I)V

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDButton;->changePositionY(I)V

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    goto/16 :goto_0

    :pswitch_8
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    goto :goto_1

    :cond_0
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonOkLarge:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0x36

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_6
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_0
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_6
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x6
        :pswitch_8
        :pswitch_7
        :pswitch_8
        :pswitch_7
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
        :pswitch_8
    .end packed-switch
.end method

.method private setImages(Lcom/dchoc/spriteobject/CollisionBox;)V
    .locals 6

    const/4 v5, 0x1

    const/4 v3, -0x1

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->PORTRAITS:[I

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v0, v0, v1

    if-eq v0, v3, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->PORTRAITS:[I

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    sget-boolean v0, Lcom/dchoc/windows/WindowNpcDialog;->smMirror:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->smPortraitMarginX:I

    sub-int/2addr v1, v2

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    :goto_0
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_0
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v0, v0, v1

    if-eq v0, v3, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v0

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v1

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICON_ALIGNMENT:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    if-nez v2, :cond_4

    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {v2, v3, v0}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :cond_1
    :goto_1
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_2
    return-void

    :cond_3
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->smPortraitMarginX:I

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    goto :goto_0

    :cond_4
    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICON_ALIGNMENT:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_1

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    add-int/2addr v0, v4

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {v3, v0, v1}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto :goto_1
.end method

.method public static setNextWindow(I)V
    .locals 0

    sput p0, Lcom/dchoc/windows/WindowNpcDialog;->smNextWindow:I

    return-void
.end method

.method private setSpotlight()V
    .locals 6

    const/4 v5, 0x7

    const/4 v4, 0x1

    const/4 v3, 0x0

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowNpcDialog;->enableFadeBackground(Z)V

    sput-boolean v3, Lcom/dchoc/windows/WindowNpcDialog;->smEnableSpotlight:Z

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNpcDialog;->enableFadeBackground(Z)V

    sput-boolean v4, Lcom/dchoc/windows/WindowNpcDialog;->smEnableSpotlight:Z

    const v0, 0x10074

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    sput v2, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/2addr v0, v2

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightY:I

    :cond_0
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_1

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNpcDialog;->enableFadeBackground(Z)V

    sput-boolean v4, Lcom/dchoc/windows/WindowNpcDialog;->smEnableSpotlight:Z

    const v0, 0x13874

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    add-int/lit8 v0, v0, -0x50

    sput v0, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightY:I

    :cond_1
    return-void
.end method

.method private setText(Z)V
    .locals 3

    const/4 v2, 0x1

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->TITLES:[I

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v0, v0, v1

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :cond_0
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    if-eqz p1, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :cond_1
    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 4

    const/16 v2, 0x16

    const/16 v0, 0x12

    const/4 v1, -0x1

    const/4 v3, 0x1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->openAppStore()V

    goto :goto_0

    :pswitch_2
    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getFacebookFriends()V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :pswitch_3
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    const/16 v0, 0x14

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getFoldable()Lcom/dchoc/hud/HUDFoldable;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDFoldable;->getState()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDFoldable;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    :cond_1
    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    goto :goto_0

    :pswitch_4
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_5
    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->smNextWindow:I

    if-eq v0, v1, :cond_2

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->smNextWindow:I

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    sput v1, Lcom/dchoc/windows/WindowNpcDialog;->smNextWindow:I

    :cond_2
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_3

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->setShowNextStep(Z)V

    invoke-static {}, Lcom/dchoc/DCiDead;->saveMultiplayerTutorialState()V

    :cond_3
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0xd

    if-ne v0, v1, :cond_4

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->setCompleted(Z)V

    invoke-static {}, Lcom/dchoc/DCiDead;->saveMultiplayerTutorialState()V

    :cond_4
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0xe

    if-ne v0, v1, :cond_5

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMarket;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowMarket;->setMode(I)V

    :cond_5
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_6

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "WindowNPCDialog MODE_Brains callback"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetAccountInformation()V

    :cond_6
    const/16 v0, 0x7d04

    if-ne p1, v0, :cond_0

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/16 v0, 0xb47

    const/16 v1, 0x50

    invoke-static {v0, v1, v3}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x7d01
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_5
    .end packed-switch
.end method

.method public checkConnectionDialog()Z
    .locals 3

    const/4 v1, 0x1

    const/16 v0, 0xb3b

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_0

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->isConnectingFacebook()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFacebook;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    const/16 v0, 0xb45

    const/16 v2, 0x50

    invoke-static {v0, v2, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    move v0, v1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public closeTooltip()V
    .locals 1

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->close()V

    :cond_0
    return-void
.end method

.method public draw()V
    .locals 4

    sget-boolean v0, Lcom/dchoc/windows/WindowNpcDialog;->smEnableSpotlight:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    sget v1, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightX:I

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->smSpotlightY:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_0
    invoke-super {p0}, Lcom/dchoc/windows/Window;->draw()V

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->draw()V

    :cond_1
    :goto_0
    sget-boolean v0, Lcom/dchoc/hud/HUD;->DEBUG:Z

    if-eqz v0, :cond_2

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    const/16 v1, 0xff

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->getX()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v1, v2

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->getY()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-static {v1, v2, v3, v0}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    :cond_2
    return-void

    :cond_3
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->draw()V

    goto :goto_0
.end method

.method public getMode()I
    .locals 1

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    return v0
.end method

.method public isClosed()Z
    .locals 4

    const/4 v1, 0x0

    const/4 v0, 0x1

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v3, 0x9

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/dchoc/windows/WindowNpcDialog;->mState:I

    if-ne v2, v0, :cond_1

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v2}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    iget v2, p0, Lcom/dchoc/windows/WindowNpcDialog;->mState:I

    if-eq v2, v0, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 7

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0x8

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->getRefDimensions()[I

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDProgressbarEnergy;->getBackground()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v1

    const/4 v2, 0x2

    aget v2, v0, v2

    const/4 v3, 0x3

    aget v0, v0, v3

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v1

    const/16 v3, 0xe

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    sget-object v4, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->getX()I

    move-result v5

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v6

    add-int/2addr v5, v6

    add-int/2addr v1, v5

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v5

    sub-int v2, v5, v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {v4, v1}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setForcedX(I)V

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mEnergyBar:Lcom/dchoc/hud/HUDProgressbarEnergy;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->getY()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v2, v4

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    sub-int v0, v3, v0

    div-int/lit8 v0, v0, 0x2

    add-int/2addr v0, v2

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDProgressbarEnergy;->setForcedY(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget v0, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v1, 0x9

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowTooltip;->logicUpdate(I)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->isOpened()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTooltip;->open()V

    goto :goto_0
.end method

.method public setMode(I)Z
    .locals 13

    const/16 v12, 0xe

    const/16 v11, 0x8

    const/4 v10, -0x1

    const/4 v7, 0x1

    const/4 v4, 0x0

    if-ne p1, v10, :cond_1

    :cond_0
    :goto_0
    return v4

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowNpcDialog;->isClosed()Z

    move-result v0

    if-eqz v0, :cond_0

    if-eq p1, v7, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowNpcDialog;->mObjects:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDCollection;->setAllVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDBubble;->setVisible(Z)V

    sput p1, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    sput-boolean v4, Lcom/dchoc/windows/WindowNpcDialog;->smMirror:Z

    packed-switch p1, :pswitch_data_0

    :goto_1
    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDBubble;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    packed-switch p1, :pswitch_data_1

    :pswitch_0
    move-object v5, v0

    :goto_2
    packed-switch p1, :pswitch_data_2

    invoke-virtual {p0, v11}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    :goto_3
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->TEXT_ALIGNMENT_HORIZONTAL:[I

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v1, v1, v2

    packed-switch v1, :pswitch_data_3

    :goto_4
    if-ne p1, v12, :cond_2

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    :cond_2
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_2:[I

    sget v2, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v1, v1, v2

    if-eq v1, v10, :cond_17

    move v1, v7

    :goto_5
    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-virtual {p0, v7}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    sub-int v6, v2, v3

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    if-eq v2, v10, :cond_f

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICON_ALIGNMENT:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    const/4 v3, 0x2

    if-ne v2, v3, :cond_e

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v2

    move v3, v4

    :goto_6
    if-ne p1, v12, :cond_3

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v2, v2, v8

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v2

    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v9, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v8, v8, v9

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v8

    div-int/lit8 v8, v8, 0x4

    add-int/2addr v2, v8

    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    div-int/lit8 v9, v2, 0x2

    invoke-virtual {v8, v9}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    :cond_3
    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v8, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v8, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetY(I)V

    if-eqz v1, :cond_4

    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v8, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    :cond_4
    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v8

    sub-int v2, v8, v2

    add-int/2addr v2, v6

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    const/4 v2, 0x2

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->TITLES:[I

    sget v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v6, v6, v8

    if-eq v6, v10, :cond_10

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->TITLES:[I

    sget v9, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v8, v8, v9

    invoke-virtual {v6, v8, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    move v2, v3

    :goto_7
    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    if-ne v3, v11, :cond_11

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_1:[I

    sget v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v6, v6, v8

    const/4 v8, 0x4

    invoke-virtual {v3, v6, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    :goto_8
    if-eqz v1, :cond_5

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_2:[I

    sget v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v6, v6, v8

    sget-object v8, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_2_FONT:[I

    sget v9, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v8, v8, v9

    invoke-virtual {v3, v6, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    :cond_5
    if-eqz v1, :cond_13

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v3

    sget v6, Lcom/dchoc/windows/WindowNpcDialog;->mBubbleMargin:I

    add-int/2addr v3, v6

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v6}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v6

    add-int/2addr v3, v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    sub-int v0, v3, v0

    :goto_9
    if-ne p1, v11, :cond_6

    add-int/2addr v0, v2

    :cond_6
    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    if-eq v2, v10, :cond_7

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICON_ALIGNMENT:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    if-nez v2, :cond_7

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v2

    add-int/2addr v0, v2

    :cond_7
    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDBubble;->setWidth(I)V

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    add-int/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDBubble;->setHeight(I)V

    invoke-direct {p0, v5}, Lcom/dchoc/windows/WindowNpcDialog;->setImages(Lcom/dchoc/spriteobject/CollisionBox;)V

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v2}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v2

    sget-boolean v3, Lcom/dchoc/windows/WindowNpcDialog;->smMirror:Z

    if-eqz v3, :cond_14

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    sget v5, Lcom/dchoc/windows/WindowNpcDialog;->smPortraitMarginX:I

    sub-int/2addr v3, v5

    sub-int v2, v3, v2

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getPipkaWidth()I

    move-result v3

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v3

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v5

    add-int/2addr v3, v5

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, 0xa

    :goto_a
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v3

    add-int/2addr v3, v2

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v5

    add-int/2addr v3, v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v5

    if-lt v3, v5, :cond_8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    add-int/lit8 v2, v2, -0x5

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getWidth()I

    move-result v3

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v3

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mPortrait:Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x5

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    :cond_8
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDBubble;->setPositionX(I)V

    sget-boolean v3, Lcom/dchoc/windows/WindowNpcDialog;->smMirror:Z

    if-eqz v3, :cond_15

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    const/4 v5, 0x3

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    :goto_b
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDAutoTextField;->getOffsetX()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    if-ne p1, v12, :cond_9

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDAutoTextField;->getOffsetX()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    const/16 v5, 0x400

    if-le v3, v5, :cond_9

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDAutoTextField;->getOffsetX()I

    move-result v5

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v6, v6, v8

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x4

    add-int/2addr v5, v6

    add-int/2addr v5, v2

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    :cond_9
    if-eqz v1, :cond_a

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDAutoTextField;->getOffsetX()I

    move-result v5

    add-int/2addr v5, v2

    invoke-virtual {v3, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setOffsetX(I)V

    :cond_a
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->ICONS:[I

    sget v5, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v3, v3, v5

    if-eq v3, v10, :cond_b

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDImage;->getX()I

    move-result v5

    add-int/2addr v2, v5

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDImage;->setPositionX(I)V

    :cond_b
    invoke-direct {p0}, Lcom/dchoc/windows/WindowNpcDialog;->setSpotlight()V

    invoke-direct {p0, v1}, Lcom/dchoc/windows/WindowNpcDialog;->setText(Z)V

    invoke-direct {p0, p1}, Lcom/dchoc/windows/WindowNpcDialog;->resetButtonPositions(I)V

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-direct {p0, v2, v0}, Lcom/dchoc/windows/WindowNpcDialog;->setButtons(Lcom/dchoc/hud/HUDBubble;I)V

    if-eqz v1, :cond_c

    packed-switch p1, :pswitch_data_4

    move v1, v4

    :goto_c
    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getX()I

    move-result v3

    sget-object v5, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v5

    sub-int/2addr v1, v5

    add-int/2addr v0, v1

    invoke-virtual {v2, v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    :cond_c
    const/16 v0, 0x9

    if-ne p1, v0, :cond_d

    const v0, 0x10074

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    const/16 v1, 0xa

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int v3, v1, v0

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowTooltip;->initNewTooltip(Lcom/dchoc/idead/isometric/IsometricObject;)V

    sget-object v0, Lcom/dchoc/windows/WindowNpcDialog;->mTooltip:Lcom/dchoc/windows/WindowTooltip;

    const/16 v1, 0x18

    const/4 v6, 0x0

    move v5, v4

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/windows/WindowTooltip;->setTooltip(IIIIILcom/dchoc/hud/HealthBar;)V

    :cond_d
    move v4, v7

    goto/16 :goto_0

    :pswitch_1
    sput-boolean v7, Lcom/dchoc/windows/WindowNpcDialog;->smMirror:Z

    goto/16 :goto_1

    :pswitch_2
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    move-object v5, v0

    goto/16 :goto_2

    :pswitch_3
    const/16 v0, 0x9

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    goto/16 :goto_3

    :pswitch_4
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    goto/16 :goto_4

    :pswitch_5
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mText2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v4, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    goto/16 :goto_4

    :cond_e
    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->ICON_ALIGNMENT:[I

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v2, v2, v3

    if-nez v2, :cond_16

    sget-object v2, Lcom/dchoc/windows/WindowNpcDialog;->mImageIcon:[Lcom/dchoc/spriteobject/SpriteObject;

    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget-object v2, v2, v3

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    move v2, v4

    goto/16 :goto_6

    :cond_f
    if-ne p1, v11, :cond_16

    invoke-virtual {p0, v12}, Lcom/dchoc/windows/WindowNpcDialog;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    move v2, v4

    goto/16 :goto_6

    :cond_10
    invoke-virtual {v2}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v2

    sub-int v2, v3, v2

    goto/16 :goto_7

    :cond_11
    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    const/16 v6, 0xd

    if-ne v3, v6, :cond_12

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v6, 0xbaa

    const/4 v8, 0x4

    invoke-virtual {v3, v6, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto/16 :goto_8

    :cond_12
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v6, Lcom/dchoc/windows/WindowNpcDialog;->TEXTS_1:[I

    sget v8, Lcom/dchoc/windows/WindowNpcDialog;->mMode:I

    aget v6, v6, v8

    const/4 v8, 0x4

    invoke-virtual {v3, v6, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto/16 :goto_8

    :cond_13
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mText1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getTextHeight()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    sub-int v0, v3, v0

    goto/16 :goto_9

    :cond_14
    sget v3, Lcom/dchoc/windows/WindowNpcDialog;->smPortraitMarginX:I

    add-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getPipkaWidth()I

    move-result v3

    add-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDBubble;->getX()I

    move-result v3

    sub-int/2addr v2, v3

    add-int/lit8 v2, v2, -0xa

    goto/16 :goto_a

    :cond_15
    sget-object v3, Lcom/dchoc/windows/WindowNpcDialog;->mBubble:Lcom/dchoc/hud/HUDBubble;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDBubble;->setPipkaPosType(I)V

    goto/16 :goto_b

    :pswitch_6
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v1

    goto/16 :goto_c

    :pswitch_7
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonPost:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v1

    goto/16 :goto_c

    :pswitch_8
    sget-object v1, Lcom/dchoc/windows/WindowNpcDialog;->mButtonAppstore:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v1

    goto/16 :goto_c

    :cond_16
    move v3, v4

    move v2, v4

    goto/16 :goto_6

    :cond_17
    move v1, v4

    goto/16 :goto_5

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_1
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x1
        :pswitch_3
        :pswitch_3
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x1
        :pswitch_4
        :pswitch_5
        :pswitch_4
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_7
        :pswitch_8
        :pswitch_6
    .end packed-switch
.end method
