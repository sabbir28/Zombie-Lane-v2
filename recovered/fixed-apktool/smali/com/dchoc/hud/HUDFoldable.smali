.class public Lcom/dchoc/hud/HUDFoldable;
.super Lcom/dchoc/hud/HUDCollection;


# static fields
.field public static final BUTTON_CANCEL:I = 0x7

.field public static final BUTTON_CUSTOMIZE:I = 0x2

.field public static final BUTTON_EDIT:I = 0x4

.field public static final BUTTON_INVENOTRY:I = 0x1

.field public static final BUTTON_MARKET:I = 0x0

.field public static final BUTTON_MENU:I = 0x6

.field public static final BUTTON_MENU_CLOSE:I = 0x8

.field private static final BUTTON_NAMES:[Ljava/lang/String;

.field public static final BUTTON_NONE:I = -0x1

.field public static final BUTTON_SAVE:I = 0x9

.field public static final BUTTON_SETTINGS:I = 0x5

.field public static final BUTTON_SOCIAL:I = 0x3

.field public static final COLLISION_CANCEL:I = 0x0

.field public static final COLLISION_MENU:I = 0x1

.field public static final FOLDABLE_OBJECTS_MAX:I = 0x7

.field public static final FOLD_TIME:I = 0x12c

.field public static final STATE_CLOSED:I = 0x0

.field public static final STATE_CLOSING:I = 0x3

.field public static final STATE_OPENED:I = 0x2

.field public static final STATE_OPENING:I = 0x1

.field private static smSaveButtonHeight:I

.field private static smSaveButtonOffsetX:I

.field private static smSaveButtonOffsetY:I

.field private static smSaveButtonTabOffsetX:I

.field private static smSaveButtonTabX:I

.field private static smSaveButtonTabY:I

.field private static smSaveButtonWidth:I

.field private static smSaveButtonX:I

.field private static smSaveButtonY:I


# instance fields
.field private mButtonCancel:Lcom/dchoc/hud/HUDButton;

.field private mButtonCustomize:Lcom/dchoc/hud/HUDButton;

.field private mButtonEdit:Lcom/dchoc/hud/HUDButton;

.field private mButtonInventory:Lcom/dchoc/hud/HUDButton;

.field private mButtonMarket:Lcom/dchoc/hud/HUDButton;

.field private mButtonMenu:Lcom/dchoc/hud/HUDButton;

.field private mButtonSave:Lcom/dchoc/hud/HUDButton;

.field private mButtonSettings:Lcom/dchoc/hud/HUDButton;

.field private mButtonSocial:Lcom/dchoc/hud/HUDButton;

.field private mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

.field private mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

.field private mFoldableTimer:I

.field private mImageExclamation:Lcom/dchoc/hud/HUDImage;

.field private mImageMenu:Lcom/dchoc/hud/HUDImage;

.field private mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mOffsetX:I

.field private mState:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x9

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Market"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "Inventory"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "Customize"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Social"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "Edit"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Settings"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Menu_Open"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Cancel"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Menu_Close"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    return-void
.end method

.method protected constructor <init>()V
    .locals 8

    invoke-direct {p0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v7

    const v0, 0x13840

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13874

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13850

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x138bb

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/dchoc/hud/HUDObject;

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x1228a

    const/4 v5, 0x7

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMarket:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMarket:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMarket:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMarket:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x12436

    const/16 v5, 0x8

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x13410

    const/16 v5, 0x16

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCustomize:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCustomize:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCustomize:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCustomize:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x3

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x12282

    const/16 v5, 0xa

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSocial:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSocial:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSocial:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSocial:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x12286

    const/16 v5, 0x9

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonEdit:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonEdit:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonEdit:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonEdit:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x4

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x5

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v4, 0x138c6

    const/16 v5, 0xb

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSettings:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSettings:Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setClipping(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSettings:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSettings:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x5

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x139be

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mImageExclamation:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mImageExclamation:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    iget-object v1, p0, Lcom/dchoc/hud/HUDFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v6, v7, v2}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mImageMenu:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mImageMenu:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    const v4, 0x138e2

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMenu:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMenu:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMenu:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/4 v1, 0x7

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/2addr v2, v6

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v3, v7

    const v4, 0x1227e

    const/16 v5, 0xc

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCancel:Lcom/dchoc/hud/HUDButton;

    sget-object v1, Lcom/dchoc/hud/HUDFoldable;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v2, 0x7

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setTrackingEvent(Ljava/lang/String;)V

    sget-boolean v0, Lcom/dchoc/idead/tuner/Tuner;->ADD_SAVE_BUTTON:Z

    if-eqz v0, :cond_0

    const/16 v1, 0x14

    const/16 v0, 0xa

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v0, -0x64

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    sget v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    add-int/lit8 v0, v0, -0x3c

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    const/16 v0, -0x87

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    const/16 v0, 0x28

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonWidth:I

    const/16 v0, 0x28

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonHeight:I

    const/16 v1, 0x14

    const/16 v0, 0xa

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    add-int/2addr v2, v3

    sput v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    add-int/2addr v2, v3

    sput v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonY:I

    move v3, v0

    move v2, v1

    :goto_0
    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x9

    sget v4, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonX:I

    add-int/2addr v2, v4

    sget v4, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonY:I

    add-int/2addr v3, v4

    const v4, 0x12286

    const/4 v5, -0x1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIIIB)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSave:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSave:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_0
    iget-object v1, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMarket:Lcom/dchoc/hud/HUDButton;

    iget-object v2, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    iget-object v3, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonCustomize:Lcom/dchoc/hud/HUDButton;

    iget-object v4, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSocial:Lcom/dchoc/hud/HUDButton;

    iget-object v5, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonEdit:Lcom/dchoc/hud/HUDButton;

    iget-object v6, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSettings:Lcom/dchoc/hud/HUDButton;

    iget-object v7, p0, Lcom/dchoc/hud/HUDFoldable;->mImageExclamation:Lcom/dchoc/hud/HUDImage;

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/dchoc/hud/HUDFoldable;->setFoldable(Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDImage;)V

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/hud/HUDFoldable;->mOffsetX:I

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v2

    if-eqz v2, :cond_2

    const/16 v0, -0x7d

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    sget v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    add-int/lit8 v0, v0, -0x50

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    const/16 v0, -0xb1

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    const/16 v0, 0x32

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonWidth:I

    const/16 v0, 0x32

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonHeight:I

    const/16 v1, 0x14

    const/16 v0, 0x19

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    add-int/2addr v2, v3

    sput v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    add-int/2addr v2, v3

    sput v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonY:I

    move v3, v0

    move v2, v1

    goto :goto_0

    :cond_2
    sget-boolean v2, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v2, :cond_3

    const/16 v0, -0x41

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    sget v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    add-int/lit8 v0, v0, -0x28

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    const/16 v0, -0x59

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    const/16 v0, 0x19

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonWidth:I

    const/16 v0, 0x19

    sput v0, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonHeight:I

    const/16 v1, 0xf

    const/16 v0, 0xa

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    add-int/2addr v2, v3

    sput v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    add-int/2addr v2, v3

    sput v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonY:I

    :cond_3
    move v3, v0

    move v2, v1

    goto/16 :goto_0
.end method

.method private cancelPlayerActions()V
    .locals 2

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelActions(Z)V

    :cond_0
    invoke-virtual {v0, v1}, Lcom/dchoc/idead/characters/PlayerCharacter;->cancelCurrentAction(Z)V

    return-void
.end method

.method private isFoldable(Lcom/dchoc/hud/HUDObject;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/4 v2, 0x7

    if-ge v1, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v2, v2, v1

    if-ne v2, p1, :cond_1

    const/4 v0, 0x1

    :cond_0
    return v0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0
.end method

.method private setFoldable(Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDButton;Lcom/dchoc/hud/HUDImage;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x1

    aput-object p2, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x2

    aput-object p3, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x3

    aput-object p4, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x4

    aput-object p5, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x5

    aput-object p6, v0, v1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    const/4 v1, 0x6

    aput-object p7, v0, v1

    return-void
.end method

.method private setFoldableVisible(Z)V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x7

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Lcom/dchoc/hud/HUDObject;->setVisible(Z)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public callback(I)V
    .locals 4

    const/16 v1, 0x12

    const/4 v3, 0x3

    const/4 v2, 0x1

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    const/16 v0, 0x16

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_2
    const/16 v0, 0x14

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_3
    invoke-direct {p0}, Lcom/dchoc/hud/HUDFoldable;->cancelPlayerActions()V

    const/16 v0, 0x19

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_4
    invoke-static {}, Lcom/dchoc/idead/servlets/CreateNewSession;->showOfflineMode()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {v1}, Lcom/dchoc/windows/WindowNpcDialog;->setNextWindow(I)V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :cond_1
    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_5
    const/4 v0, 0x5

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto :goto_0

    :pswitch_6
    const/16 v0, 0x15

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_0

    :pswitch_7
    invoke-direct {p0}, Lcom/dchoc/hud/HUDFoldable;->cancelPlayerActions()V

    goto :goto_0

    :pswitch_8
    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    invoke-virtual {p0, v3}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    goto :goto_0

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-nez v0, :cond_0

    invoke-virtual {p0, v2}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    goto :goto_0

    :pswitch_9
    sget-boolean v0, Lcom/dchoc/idead/tuner/Tuner;->ADD_SAVE_BUTTON:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
        :pswitch_8
        :pswitch_7
        :pswitch_0
        :pswitch_9
    .end packed-switch
.end method

.method public changeState(I)V
    .locals 3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_1

    move v0, v1

    :goto_0
    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->setFoldableVisible(Z)V

    iput p1, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    iput v2, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    sget-boolean v0, Lcom/dchoc/idead/tuner/Tuner;->ADD_SAVE_BUTTON:Z

    if-eqz v0, :cond_0

    packed-switch p1, :pswitch_data_0

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSave:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->disable()V

    :cond_0
    :goto_1
    return-void

    :cond_1
    move v0, v2

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonSave:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public draw()V
    .locals 17

    invoke-virtual/range {p0 .. p0}, Lcom/dchoc/hud/HUDFoldable;->isVisible()Z

    move-result v1

    if-nez v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v13

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v14

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v15

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v16

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v1, :cond_2

    move-object/from16 v0, p0

    iget v1, v0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-eqz v1, :cond_2

    sget-boolean v1, Lcom/dchoc/idead/tuner/Tuner;->ADD_SAVE_BUTTON:Z

    if-eqz v1, :cond_1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/hud/HUDFoldable;->mOffsetX:I

    add-int/2addr v1, v2

    sget v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabOffsetX:I

    add-int/2addr v1, v2

    sput v1, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    sput v1, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabY:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    move-object/from16 v0, p0

    iget v2, v0, Lcom/dchoc/hud/HUDFoldable;->mOffsetX:I

    add-int/2addr v1, v2

    sget v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetX:I

    add-int/2addr v1, v2

    sput v1, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonX:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    sget v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonOffsetY:I

    add-int/2addr v1, v2

    sput v1, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonY:I

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    sget v2, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabX:I

    sget v3, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonTabY:I

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    move-object/from16 v0, p0

    iget v3, v0, Lcom/dchoc/hud/HUDFoldable;->mOffsetX:I

    add-int/2addr v2, v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_2
    const/4 v1, 0x0

    move v2, v1

    :goto_1
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mObjects:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v2, v1, :cond_6

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mObjects:Ljava/util/Vector;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/dchoc/hud/HUDObject;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_4

    move-object/from16 v0, p0

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDFoldable;->isFoldable(Lcom/dchoc/hud/HUDObject;)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v3

    sub-int v3, v4, v3

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotY()I

    move-result v6

    sub-int v6, v5, v6

    move-object/from16 v0, p0

    iget-object v7, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v7

    move-object/from16 v0, p0

    iget-object v8, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v8

    invoke-static {v3, v6, v7, v8}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :goto_2
    const/4 v3, 0x1

    sget-boolean v6, Lcom/dchoc/idead/tuner/Tuner;->ADD_SAVE_BUTTON:Z

    if-eqz v6, :cond_3

    move-object/from16 v0, p0

    iget-object v6, v0, Lcom/dchoc/hud/HUDFoldable;->mObjects:Ljava/util/Vector;

    invoke-virtual {v6}, Ljava/util/Vector;->size()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    if-ne v2, v6, :cond_3

    const/4 v3, 0x0

    :cond_3
    if-eqz v3, :cond_4

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDObject;->draw()V

    :cond_4
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    goto :goto_1

    :cond_5
    invoke-static/range {v13 .. v16}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_2

    :cond_6
    sget-boolean v1, Lcom/dchoc/idead/tuner/Tuner;->ADD_SAVE_BUTTON:Z

    if-eqz v1, :cond_8

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v1, :cond_8

    move-object/from16 v0, p0

    iget v1, v0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-eqz v1, :cond_8

    sget v4, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonX:I

    sget v5, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonY:I

    sget v10, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonWidth:I

    sget v11, Lcom/dchoc/hud/HUDFoldable;->smSaveButtonHeight:I

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/dchoc/hud/HUDFoldable;->mButtonSave:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDButton;->getState()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_7

    add-int/lit8 v4, v4, -0x2

    add-int/lit8 v5, v5, -0x2

    add-int/lit8 v10, v10, 0x4

    add-int/lit8 v11, v11, 0x4

    :cond_7
    const v2, 0x8888ff

    const v3, 0x222244

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v8, 0x64

    const/16 v9, 0x64

    const/4 v12, 0x2

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v12}, Lcom/dchoc/hud/HUDFoldable;->drawScaledBlockAndOutline(IIIIIIIIIII)V

    const v2, 0xeeeeee

    const v3, 0x555555

    const/16 v6, 0xa

    const/4 v7, 0x0

    const/16 v8, 0x50

    const/16 v9, 0x2d

    const/4 v12, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v12}, Lcom/dchoc/hud/HUDFoldable;->drawScaledBlockAndOutline(IIIIIIIIIII)V

    const v2, 0xaaaaaa

    const v3, 0x777777

    const/16 v6, 0xf

    const/16 v7, 0x3c

    const/16 v8, 0x46

    const/16 v9, 0x28

    const/4 v12, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v12}, Lcom/dchoc/hud/HUDFoldable;->drawScaledBlockAndOutline(IIIIIIIIIII)V

    const v2, 0x222222

    const v3, 0x111111

    const/16 v6, 0x19

    const/16 v7, 0x41

    const/16 v8, 0xa

    const/16 v9, 0x1e

    const/4 v12, 0x1

    move-object/from16 v1, p0

    invoke-virtual/range {v1 .. v12}, Lcom/dchoc/hud/HUDFoldable;->drawScaledBlockAndOutline(IIIIIIIIIII)V

    :cond_8
    invoke-static/range {v13 .. v16}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_0
.end method

.method public drawScaledBlockAndOutline(IIIIIIIIIII)V
    .locals 8

    mul-int v0, p5, p9

    div-int/lit8 v0, v0, 0x64

    add-int/2addr v0, p3

    mul-int v1, p6, p10

    div-int/lit8 v1, v1, 0x64

    add-int/2addr v1, p4

    mul-int v2, p7, p9

    div-int/lit8 v2, v2, 0x64

    mul-int v3, p8, p10

    div-int/lit8 v3, v3, 0x64

    invoke-static {p2}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sub-int v4, v0, p11

    sub-int v5, v1, p11

    mul-int/lit8 v6, p11, 0x2

    add-int/2addr v6, v2

    mul-int/lit8 v7, p11, 0x2

    add-int/2addr v7, v3

    invoke-static {v4, v5, v6, v7}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {p1}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    return-void
.end method

.method public getInventoryButton()Lcom/dchoc/hud/HUDButton;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonInventory:Lcom/dchoc/hud/HUDButton;

    return-object v0
.end method

.method public getMenuButton()Lcom/dchoc/hud/HUDButton;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mButtonMenu:Lcom/dchoc/hud/HUDButton;

    return-object v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    return v0
.end method

.method public isOpened()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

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
    .locals 7

    const/4 v6, 0x3

    const/4 v5, 0x1

    const/4 v1, 0x0

    invoke-super {p0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-ne v0, v5, :cond_2

    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v4

    if-le v0, v4, :cond_2

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    :cond_0
    :goto_0
    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-ne v0, v5, :cond_3

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableOpen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget v4, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    invoke-virtual {v0, v5, v4, v1}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    :goto_1
    iput v0, p0, Lcom/dchoc/hud/HUDFoldable;->mOffsetX:I

    :goto_2
    const/4 v4, 0x7

    if-ge v1, v4, :cond_4

    iget-object v4, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v4, v4, v1

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldable:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    add-int/2addr v5, v2

    add-int/2addr v5, v0

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/2addr v4, v3

    iget-object v6, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableObjects:[Lcom/dchoc/hud/HUDObject;

    aget-object v6, v6, v1

    invoke-virtual {v6, v5, v4}, Lcom/dchoc/hud/HUDObject;->setPosition(II)V

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-ne v0, v6, :cond_0

    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    iget-object v4, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getAnimationLength()I

    move-result v4

    if-le v0, v4, :cond_0

    invoke-virtual {p0, v1}, Lcom/dchoc/hud/HUDFoldable;->changeState(I)V

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-ne v0, v6, :cond_6

    iget-object v0, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableClose:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    iget v4, p0, Lcom/dchoc/hud/HUDFoldable;->mFoldableTimer:I

    invoke-virtual {v0, v5, v4, v1}, Lcom/dchoc/spriteobject/Animation;->getTimelineValue(IIZ)I

    move-result v0

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/dchoc/hud/HUDFoldable;->mState:I

    if-eqz v0, :cond_5

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    iget-object v1, p0, Lcom/dchoc/hud/HUDFoldable;->mImageExclamation:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->hasNewMessages()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_5
    return-void

    :cond_6
    move v0, v1

    goto :goto_1
.end method
