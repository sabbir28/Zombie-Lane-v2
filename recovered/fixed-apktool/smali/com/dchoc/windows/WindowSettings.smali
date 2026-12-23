.class public final Lcom/dchoc/windows/WindowSettings;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final BUTTON_CLOSE:I = 0x0

.field public static final BUTTON_ENGLISH:I = 0x6

.field public static final BUTTON_FRENCH:I = 0x7

.field public static final BUTTON_GERMAN:I = 0x9

.field public static final BUTTON_ITALIAN:I = 0x8

.field public static final BUTTON_MUSIC:I = 0x1

.field private static final BUTTON_NAMES:[Ljava/lang/String;

.field public static final BUTTON_NOTIFICATIONS1:I = 0x3

.field public static final BUTTON_NOTIFICATIONS2:I = 0x4

.field public static final BUTTON_NOTIFICATIONS3:I = 0x5

.field public static final BUTTON_SOUNDS:I = 0x2

.field public static final BUTTON_SPANISH:I = 0xa

.field public static final COLLISION_BACKGROUND:I = 0x2

.field public static final COLLISION_BUTTON_ENGLISH:I = 0x33

.field public static final COLLISION_BUTTON_FRENCH:I = 0x34

.field public static final COLLISION_BUTTON_GERMAN:I = 0x36

.field public static final COLLISION_BUTTON_ITALIAN:I = 0x35

.field public static final COLLISION_BUTTON_MUSIC:I = 0x1e

.field public static final COLLISION_BUTTON_NOTIFICATIONS1:I = 0x51

.field public static final COLLISION_BUTTON_NOTIFICATIONS2:I = 0x52

.field public static final COLLISION_BUTTON_NOTIFICATIONS3:I = 0x53

.field public static final COLLISION_BUTTON_SOUNDS:I = 0x1f

.field public static final COLLISION_BUTTON_SPANISH:I = 0x37

.field public static final COLLISION_CLOSE:I = 0x0

.field public static final COLLISION_ICON_LANGUAGES:I = 0xc

.field public static final COLLISION_ICON_MUSIC:I = 0xa

.field public static final COLLISION_ICON_NOTIFICATIONS:I = 0xd

.field public static final COLLISION_ICON_SOUNDS:I = 0xb

.field public static final COLLISION_TEXT_ENGLISH:I = 0x3d

.field public static final COLLISION_TEXT_FRENCH:I = 0x3e

.field public static final COLLISION_TEXT_GERMAN:I = 0x40

.field public static final COLLISION_TEXT_ITALIAN:I = 0x3f

.field public static final COLLISION_TEXT_LANGUAGES:I = 0x16

.field public static final COLLISION_TEXT_MUSIC:I = 0x14

.field public static final COLLISION_TEXT_NOTIFICATIONS:I = 0x17

.field public static final COLLISION_TEXT_NOTIFICATIONS1:I = 0x5b

.field public static final COLLISION_TEXT_NOTIFICATIONS2:I = 0x5c

.field public static final COLLISION_TEXT_NOTIFICATIONS3:I = 0x5d

.field public static final COLLISION_TEXT_SOUNDS:I = 0x15

.field public static final COLLISION_TEXT_SPANISH:I = 0x41

.field public static final COLLISION_TITLE:I = 0x1

.field public static final MAX_LOOP_COUNT:I = 0x2


# instance fields
.field private mButtonEnglish:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonFrench:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonGerman:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonItalian:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonMusic:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonNotifications1:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonNotifications2:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonNotifications3:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mButtonSpanish:Lcom/dchoc/hud/HUDButtonOnOff;

.field private mImageLanguages:Lcom/dchoc/hud/HUDImage;

.field private mImageMusic:Lcom/dchoc/hud/HUDImage;

.field private mImageNotifications:Lcom/dchoc/hud/HUDImage;

.field private mImageSounds:Lcom/dchoc/hud/HUDImage;

.field private mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

.field private mRestartMusic:Z

.field private mTextEnglish:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextFrench:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextGerman:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextItalian:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextLanguages:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextMusic:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextNotifications:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextNotifications1:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextNotifications2:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextNotifications3:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextSounds:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextSpanish:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mUpdateCounter:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "close"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "music"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "sfx"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "notifications1"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "notifications2"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "notifications3"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "en"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "fre"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "it"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "de"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "es"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 14

    const v4, 0x1398e

    const/4 v13, 0x4

    const/4 v12, 0x3

    const/4 v11, 0x0

    const/4 v1, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x1396a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSettings;->initCollisions()V

    invoke-virtual {p0, v11}, Lcom/dchoc/windows/WindowSettings;->constructCloseButton(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v2, v11}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x139a6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v5, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageMusic:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageMusic:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xb

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x1398a

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v5, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageSounds:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageSounds:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x13992

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v5, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageLanguages:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageLanguages:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0xd

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x139a2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v5, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageNotifications:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mImageNotifications:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0x74

    const/4 v3, 0x5

    invoke-static {v3}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x14

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextMusic:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextMusic:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v11, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextMusic:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa11

    invoke-static {v13}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextMusic:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x15

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextSounds:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextSounds:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v11, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextSounds:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa12

    invoke-static {v13}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextSounds:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x16

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextLanguages:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextLanguages:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v11, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextLanguages:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa13

    invoke-static {v13}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextLanguages:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x17

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v11, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa19

    invoke-static {v13}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x5b

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications1:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications1:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa1a

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications1:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x5c

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications2:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications2:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications2:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa1b

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x5c

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications3:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications3:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications3:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa1c

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextNotifications3:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x3d

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextEnglish:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextEnglish:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextEnglish:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa14

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextEnglish:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x3e

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextFrench:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextFrench:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextFrench:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa15

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextFrench:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x3f

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextItalian:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextItalian:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextItalian:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa16

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextItalian:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x40

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextGerman:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextGerman:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextGerman:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa17

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextGerman:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x41

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextSpanish:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextSpanish:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mTextSpanish:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa18

    invoke-static {v12}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mTextSpanish:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x1e

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    new-instance v0, Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    move v5, v1

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonMusic:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonMusic:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonMusic:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x1f

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v5, Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v6, 0x2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v7

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v8

    move v9, v4

    move v10, v1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v5, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v3, 0x2

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v11}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x51

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v5, Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v7

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v8

    move v6, v12

    move v9, v4

    move v10, v1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v5, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications1:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications1:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications1:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v12

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x52

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v5, Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v7

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v8

    move v6, v13

    move v9, v4

    move v10, v1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v5, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications2:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications2:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v13

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x52

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v5, Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v6, 0x5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v7

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v8

    move v9, v4

    move v10, v1

    invoke-direct/range {v5 .. v10}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v5, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications3:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications3:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications3:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v3, 0x5

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x33

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v3, 0x6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    const v6, 0x1399a

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonEnglish:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonEnglish:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v11}, Lcom/dchoc/hud/HUDButtonOnOff;->setState(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonEnglish:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonEnglish:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v3, 0x6

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x34

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v3, 0x7

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    const v6, 0x13996

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonFrench:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonFrench:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->setState(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonFrench:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonFrench:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/4 v3, 0x7

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x35

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButtonOnOff;

    const/16 v3, 0x8

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    const v6, 0x139aa

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonItalian:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonItalian:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->setState(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonItalian:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonItalian:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/16 v3, 0x8

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x36

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButtonOnOff;

    const/16 v3, 0x9

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    const v6, 0x1399e

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonGerman:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonGerman:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->setState(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonGerman:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonGerman:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v2, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/16 v3, 0x9

    aget-object v2, v2, v3

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x37

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDButtonOnOff;

    const/16 v3, 0xa

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    const v6, 0x139ae

    move v7, v11

    invoke-direct/range {v2 .. v7}, Lcom/dchoc/hud/HUDButtonOnOff;-><init>(IIIIZ)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSpanish:Lcom/dchoc/hud/HUDButtonOnOff;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSpanish:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->setState(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSpanish:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSpanish:Lcom/dchoc/hud/HUDButtonOnOff;

    sget-object v1, Lcom/dchoc/windows/WindowSettings;->BUTTON_NAMES:[Ljava/lang/String;

    const/16 v2, 0xa

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->setTrackingEvent(Ljava/lang/String;)V

    iput-boolean v11, p0, Lcom/dchoc/windows/WindowSettings;->mRestartMusic:Z

    iput v11, p0, Lcom/dchoc/windows/WindowSettings;->mUpdateCounter:I

    return-void
.end method

.method private updateSettings()V
    .locals 5

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/Game;->getInstance()Lcom/dchoc/idead/Game;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowSettings;->mButtonMusic:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->musicEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    sget-boolean v3, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v3, v2}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    :goto_0
    iget-object v3, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications1:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->cropsAndHarvestingEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications2:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->neighborActionsEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications3:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->energyRefillEnabled()Z

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSelectedLanguageIndex()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowSettings;->mButtonEnglish:Lcom/dchoc/hud/HUDButtonOnOff;

    if-nez v3, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowSettings;->mButtonFrench:Lcom/dchoc/hud/HUDButtonOnOff;

    if-ne v3, v1, :cond_2

    move v0, v1

    :goto_2
    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowSettings;->mButtonItalian:Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v0, 0x2

    if-ne v3, v0, :cond_3

    move v0, v1

    :goto_3
    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    iget-object v4, p0, Lcom/dchoc/windows/WindowSettings;->mButtonGerman:Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v0, 0x3

    if-ne v3, v0, :cond_4

    move v0, v1

    :goto_4
    invoke-virtual {v4, v0}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSpanish:Lcom/dchoc/hud/HUDButtonOnOff;

    const/4 v4, 0x4

    if-ne v3, v4, :cond_5

    :goto_5
    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    return-void

    :cond_0
    iget-object v3, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->soundEffectsEnabled()Z

    move-result v4

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDButtonOnOff;->setStatus(Z)V

    goto :goto_0

    :cond_1
    move v0, v2

    goto :goto_1

    :cond_2
    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v2

    goto :goto_3

    :cond_4
    move v0, v2

    goto :goto_4

    :cond_5
    move v1, v2

    goto :goto_5
.end method


# virtual methods
.method public callback(I)V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/idead/Game;->getInstance()Lcom/dchoc/idead/Game;

    move-result-object v3

    if-nez p1, :cond_2

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    :cond_0
    :goto_0
    const/4 v0, 0x6

    if-gt v0, p1, :cond_1

    const/16 v0, 0xa

    if-gt p1, v0, :cond_1

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowSettings;->mRestartMusic:Z

    iput v2, p0, Lcom/dchoc/windows/WindowSettings;->mUpdateCounter:I

    :cond_1
    invoke-direct {p0}, Lcom/dchoc/windows/WindowSettings;->updateSettings()V

    return-void

    :cond_2
    if-ne p1, v1, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonMusic:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButtonOnOff;->getState()I

    move-result v0

    if-nez v0, :cond_3

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Lcom/dchoc/idead/Game;->setMusic(Z)V

    goto :goto_0

    :cond_3
    move v0, v2

    goto :goto_1

    :cond_4
    if-ne p1, v4, :cond_6

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonSounds:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButtonOnOff;->getState()I

    move-result v0

    if-nez v0, :cond_5

    move v0, v1

    :goto_2
    invoke-virtual {v3, v0}, Lcom/dchoc/idead/Game;->setSoundEffects(Z)V

    goto :goto_0

    :cond_5
    move v0, v2

    goto :goto_2

    :cond_6
    if-ne p1, v5, :cond_8

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications1:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButtonOnOff;->getState()I

    move-result v0

    if-nez v0, :cond_7

    move v0, v1

    :goto_3
    invoke-virtual {v3, v0}, Lcom/dchoc/idead/Game;->setCropsAndHarvesting(Z)V

    goto :goto_0

    :cond_7
    move v0, v2

    goto :goto_3

    :cond_8
    if-ne p1, v6, :cond_a

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications2:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButtonOnOff;->getState()I

    move-result v0

    if-nez v0, :cond_9

    move v0, v1

    :goto_4
    invoke-virtual {v3, v0}, Lcom/dchoc/idead/Game;->setNeighborActions(Z)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setSetOption()V

    goto :goto_0

    :cond_9
    move v0, v2

    goto :goto_4

    :cond_a
    const/4 v0, 0x5

    if-ne p1, v0, :cond_c

    iget-object v0, p0, Lcom/dchoc/windows/WindowSettings;->mButtonNotifications3:Lcom/dchoc/hud/HUDButtonOnOff;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButtonOnOff;->getState()I

    move-result v0

    if-nez v0, :cond_b

    move v0, v1

    :goto_5
    invoke-virtual {v3, v0}, Lcom/dchoc/idead/Game;->setEnergyRefill(Z)V

    goto :goto_0

    :cond_b
    move v0, v2

    goto :goto_5

    :cond_c
    const/4 v0, 0x6

    if-ne p1, v0, :cond_d

    invoke-virtual {v3, v2}, Lcom/dchoc/idead/Game;->setLanguage(I)V

    goto :goto_0

    :cond_d
    const/4 v0, 0x7

    if-ne p1, v0, :cond_e

    invoke-virtual {v3, v1}, Lcom/dchoc/idead/Game;->setLanguage(I)V

    goto :goto_0

    :cond_e
    const/16 v0, 0x8

    if-ne p1, v0, :cond_f

    invoke-virtual {v3, v4}, Lcom/dchoc/idead/Game;->setLanguage(I)V

    goto/16 :goto_0

    :cond_f
    const/16 v0, 0x9

    if-ne p1, v0, :cond_10

    invoke-virtual {v3, v5}, Lcom/dchoc/idead/Game;->setLanguage(I)V

    goto/16 :goto_0

    :cond_10
    const/16 v0, 0xa

    if-ne p1, v0, :cond_0

    invoke-virtual {v3, v6}, Lcom/dchoc/idead/Game;->setLanguage(I)V

    goto/16 :goto_0
.end method

.method public logicUpdate(I)V
    .locals 2

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSettings;->mRestartMusic:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/windows/WindowSettings;->mUpdateCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/windows/WindowSettings;->mUpdateCounter:I

    iget v0, p0, Lcom/dchoc/windows/WindowSettings;->mUpdateCounter:I

    const/4 v1, 0x2

    if-le v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopMusic()V

    const v0, 0x7f040030

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowSettings;->mRestartMusic:Z

    :cond_0
    return-void
.end method

.method public open()V
    .locals 0

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    invoke-direct {p0}, Lcom/dchoc/windows/WindowSettings;->updateSettings()V

    return-void
.end method
