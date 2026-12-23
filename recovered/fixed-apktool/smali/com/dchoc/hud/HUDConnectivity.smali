.class public Lcom/dchoc/hud/HUDConnectivity;
.super Lcom/dchoc/hud/HUDObject;


# static fields
.field public static final BUTTON_ADD_FRIEND_BY_FRIENDCODE:I = 0x4

.field public static final BUTTON_ENTER_FRIEND_CODE:I = 0x5

.field public static final BUTTON_FACEBOOK:I = 0x0

.field public static final BUTTON_GAME_CENTER:I = 0x1

.field public static final BUTTON_SHARE_TO_FACEBOOK:I = 0x3

.field public static final BUTTON_TWITTER:I = 0x2

.field public static final COLLISION_BACKGROUND:I = 0x0

.field public static final COLLISION_BUTTON_1:I = 0xc

.field public static final COLLISION_BUTTON_2:I = 0xd

.field public static final COLLISION_BUTTON_3:I = 0xe

.field public static final COLLISION_CONNECTING_1:I = 0x9

.field public static final COLLISION_CONNECTING_2:I = 0xa

.field public static final COLLISION_CONNECTING_3:I = 0xb

.field public static final COLLISION_DELIMETER_1:I = 0x14

.field public static final COLLISION_DELIMETER_2:I = 0x15

.field public static final COLLISION_DELIMETER_3:I = 0x16

.field public static final COLLISION_IMAGE_1:I = 0x1

.field public static final COLLISION_IMAGE_2:I = 0x2

.field public static final COLLISION_IMAGE_3:I = 0x3

.field public static final COLLISION_IMAGE_4:I = 0x4

.field public static final COLLSION_TEXT_1:I = 0x5

.field public static final COLLSION_TEXT_2:I = 0x6

.field public static final COLLSION_TEXT_3:I = 0x7

.field public static final COLLSION_TEXT_4:I = 0x8

.field public static final COLLSION_TEXT_5:I = 0x17

.field public static final COLLSION_TEXT_6:I = 0x18

.field public static final COLLSION_TEXT_7:I = 0x1a

.field public static final EMPTY_TEXT:Ljava/lang/String; = ""

.field private static final HYPHEN_DELIMETER:Ljava/lang/String; = "-"

.field private static mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

.field private static mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;


# instance fields
.field private mButtonAddFriend:Lcom/dchoc/hud/HUDButton;

.field private mButtonEnterFriendCode:Lcom/dchoc/hud/HUDButton;

.field private mButtonFacebook:Lcom/dchoc/hud/HUDButton;

.field private mButtonShareFriendcode:Lcom/dchoc/hud/HUDButton;

.field private mCollection:Lcom/dchoc/hud/HUDCollection;

.field private mDelimeter1:Lcom/dchoc/hud/Rectangle;

.field private mDelimeter2:Lcom/dchoc/hud/Rectangle;

.field private mImageConnectingFacebook:Lcom/dchoc/hud/HUDImage;

.field private mImageDchoc:Lcom/dchoc/hud/HUDImage;

.field private mImageFacebook:Lcom/dchoc/hud/HUDImage;

.field private mLayout:Lcom/dchoc/spriteobject/SpriteObject;

.field private mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method public constructor <init>(II)V
    .locals 10

    const/16 v9, 0xd

    const/16 v8, 0xc8

    const/16 v7, 0x3c

    const/4 v6, 0x0

    const/4 v5, 0x1

    const/4 v0, -0x1

    invoke-direct {p0, v0}, Lcom/dchoc/hud/HUDObject;-><init>(B)V

    invoke-virtual {p0, p1, p2}, Lcom/dchoc/hud/HUDConnectivity;->setPosition(II)V

    const v0, 0x13ab8

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    new-instance v0, Lcom/dchoc/hud/HUDCollection;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDCollection;-><init>()V

    iput-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p0}, Lcom/dchoc/hud/HUDCollection;->setParent(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13a98

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v4

    invoke-direct {v1, v2, v3, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageFacebook:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageFacebook:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x13a94

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v4

    invoke-direct {v1, v2, v3, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageDchoc:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageDchoc:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x5

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x17

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    :goto_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x18

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v6, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

    const-string v1, "Press \"Add friend\" button."

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x1a

    invoke-virtual {v1, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v2, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v6, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/lit8 v2, v2, -0x2d

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setPosition(II)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    const v3, 0x10491

    invoke-direct {v1, v6, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0xe

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    const/4 v2, 0x4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    add-int/lit8 v4, v4, 0x50

    const v5, 0x10491

    invoke-direct {v1, v2, v3, v4, v5}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonAddFriend:Lcom/dchoc/hud/HUDButton;

    sget-boolean v1, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonAddFriend:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/hud/HUDButton;->setPosition(II)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonAddFriend:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0xbac

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonAddFriend:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x19

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/lit16 v3, v3, 0x96

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setPosition(II)V

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-virtual {v1, v8, v7}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setSize(II)V

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    const/16 v2, 0x78

    invoke-virtual {v1, v2, v7}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setButtonSize(II)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    const/16 v2, 0x400

    if-le v1, v2, :cond_1

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    add-int/lit16 v2, v2, 0xc8

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/lit16 v3, v3, 0xfa

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setPosition(II)V

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-virtual {v1, v8, v7}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setSize(II)V

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    const/16 v2, 0x78

    const/16 v3, 0x50

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setButtonSize(II)V

    :cond_1
    sget-boolean v1, Lcom/dchoc/DCiDead;->HVGA:Z

    if-eqz v1, :cond_2

    sget-object v1, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    add-int/lit8 v0, v0, 0x5a

    invoke-virtual {v1, v2, v0}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setPosition(II)V

    sget-object v0, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    const/16 v1, 0x96

    const/16 v2, 0x28

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setSize(II)V

    sget-object v0, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    const/16 v1, 0x28

    invoke-virtual {v0, v7, v1}, Lcom/dchoc/DCiDead$FriendCodeHandler;->setButtonSize(II)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDImage;

    const v2, 0x12bf5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v4

    invoke-direct {v1, v2, v3, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageConnectingFacebook:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageConnectingFacebook:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x14

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_3

    new-instance v1, Lcom/dchoc/hud/Rectangle;

    const v2, 0xbdaa74

    invoke-direct {v1, v0, p0, v2}, Lcom/dchoc/hud/Rectangle;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mDelimeter1:Lcom/dchoc/hud/Rectangle;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mDelimeter1:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mLayout:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    if-eqz v0, :cond_4

    new-instance v1, Lcom/dchoc/hud/Rectangle;

    const v2, 0xbdaa74

    invoke-direct {v1, v0, p0, v2}, Lcom/dchoc/hud/Rectangle;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V

    iput-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mDelimeter2:Lcom/dchoc/hud/Rectangle;

    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mDelimeter2:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_4
    return-void

    :cond_5
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    goto/16 :goto_0
.end method

.method public static update(Ljava/lang/String;)V
    .locals 3

    const-string v0, "AJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HUDConnectivity#update friendCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFriendCode()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xbb1

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/dchoc/idead/social/SocialFriend;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/social/SocialFriend;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->invite()V

    goto :goto_0
.end method


# virtual methods
.method public callback(I)V
    .locals 3

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    packed-switch p1, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->isConnectingFacebook()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "PJ"

    const-string v2, "Facebook button pressed HUDConnectivity"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getFacebookFriends()V

    goto :goto_0

    :pswitch_2
    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->isConnectingGameCenter()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getGameCenterFriends()V

    goto :goto_0

    :pswitch_3
    invoke-static {}, Lcom/dchoc/DCiDead;->getFriendCodeHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method

.method public draw()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDConnectivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCollection;->draw()V

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 4

    const/4 v3, 0x3

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDConnectivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->logicUpdate(I)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v1

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->isConnectingFacebook()Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0xa6e

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    :goto_1
    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mImageConnectingFacebook:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->isConnectingFacebook()Z

    move-result v0

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    if-eqz v0, :cond_7

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviting()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xbad

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lcom/dchoc/idead/social/SocialFacebook;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0xa6d

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDButton;->changeStyle(I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    const/16 v2, 0xa6c

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    goto :goto_1

    :cond_4
    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isAlreadyNeighbor()Z

    move-result v0

    if-eqz v0, :cond_5

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xbb0

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviteAdded()Z

    move-result v0

    if-eqz v0, :cond_6

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xbae

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Friend Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFriend;->getFriendCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Add Neighbor Friend Code Success"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Add Neighbor Friend Code Success"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_6
    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviteFailed()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xbaf

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Friend Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/hud/HUDConnectivity;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFriend;->getFriendCode()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Add Neighbor Friend Code Failed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Add Neighbor Friend Code Failed"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Add Neighbor Friend Code Failed"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_7
    sget-object v0, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UID : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    goto/16 :goto_0
.end method

.method public pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/hud/HUDConnectivity;->isVisible()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/hud/HUDConnectivity;->mCollection:Lcom/dchoc/hud/HUDCollection;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDCollection;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_0
.end method

.method public updateStatus()V
    .locals 10

    const/4 v9, 0x6

    const/4 v8, 0x3

    const/4 v7, 0x0

    const/4 v6, -0x1

    const/4 v5, 0x4

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/social/SocialFacebook;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0xa66

    invoke-virtual {v1}, Lcom/dchoc/idead/social/SocialFacebook;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v3, v5, v1, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    :goto_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFriendCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0xa65

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    :goto_1
    if-eqz v1, :cond_0

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x9

    if-ne v2, v3, :cond_0

    const-string v2, ""

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/16 v3, 0xbb2

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1, v7, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v1, v8, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x9

    invoke-virtual {v1, v9, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextMyFriendCode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa67

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v5, v3, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(IILjava/lang/String;I)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextUserId:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isConnected()Z

    move-result v0

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mButtonAddFriend:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextEnterFriendcode:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v1, Lcom/dchoc/hud/HUDConnectivity;->mTextFriendcodeResponseMessage:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    return-void

    :cond_3
    iget-object v1, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextFacebook:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v2, 0xa68

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_0

    :cond_4
    iget-object v2, p0, Lcom/dchoc/hud/HUDConnectivity;->mTextDchoc:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0xa68

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_1
.end method
