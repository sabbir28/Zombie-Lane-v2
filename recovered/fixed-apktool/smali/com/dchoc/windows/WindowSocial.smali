.class public final Lcom/dchoc/windows/WindowSocial;
.super Lcom/dchoc/windows/Window;

# interfaces
.implements Lcom/dchoc/idead/social/ISocialListener;


# static fields
.field public static final APPLICATION_FRIENDS_INITIAL_CAPACITY:I = 0x10

.field public static final BUTTON_CLOSE:I = 0x0

.field public static final BUTTON_CONNECTIVITY:I = 0x4

.field public static final BUTTON_INVITE:I = 0x3

.field public static final BUTTON_MAILBOX:I = 0x1

.field public static final BUTTON_NEIGHBORS:I = 0x2

.field public static final COLLISION_BACKGROUND:I = 0x2

.field public static final COLLISION_CLOSE:I = 0x0

.field public static final COLLISION_TITLE:I = 0x1

.field public static final COLLISION_TOUCH_AREA:I = 0x3

.field public static final FRIENDS_INITIAL_CAPACIITY:I = 0x10

.field public static final GIFTS_INITIAL_CAPACITY:I = 0x20

.field public static final INVITE_INITIAL_CAPACITY:I = 0x10

.field public static final MAILBOX_INITIAL_CAPACITY:I = 0x10

.field public static final MAX_NEIGHBOUR_COUNT:I = 0x14

.field public static final NEIGHBORS_INITIAL_CAPACITY:I = 0x10

.field private static final TAB_NAMES:[Ljava/lang/String;


# instance fields
.field private dummyNeighborProfile:Lcom/dchoc/idead/player/NeighborProfile;

.field private dummyNeighborProfile2:Lcom/dchoc/idead/player/NeighborProfile;

.field public mActiveAreaName:Ljava/lang/String;

.field private mApplicationFriends:Ljava/util/Vector;

.field private mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

.field private mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

.field private mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

.field private mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

.field private mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

.field private mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

.field private mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

.field private mFacebookAppFriends:Ljava/util/Vector;

.field private mFacebookFriends:Ljava/util/Vector;

.field private mGameCenterFriends:Ljava/util/Vector;

.field private mGifts:Ljava/util/Vector;

.field private mHUDItemAcceptNeighbor:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Lcom/dchoc/hud/HUDItemAcceptNeighbor;",
            ">;"
        }
    .end annotation
.end field

.field private mNeighbors:Ljava/util/Vector;

.field private mNewMessages:Z

.field private mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

.field private mPendingPostType:I

.field private mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

.field private mRetryTimer:J

.field private mTabs:[Lcom/dchoc/hud/HUDTab;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private mUpdatingFacebookAppFriends:Z

.field private mUpdatingFacebookFriends:Z

.field private mUpdatingGameCenterFriends:Z


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string/jumbo v2, "tab_mailbox"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string/jumbo v2, "tab_neighbors"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string/jumbo v2, "tab_invite"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string/jumbo v2, "tab_connectivity"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/windows/WindowSocial;->TAB_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 13

    const/4 v12, 0x2

    const/4 v11, 0x3

    const/16 v10, 0x10

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13a47

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->initCollisions()V

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowSocial;->constructCloseButton(I)V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v12}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0xa02

    const/4 v4, 0x5

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    const/4 v0, 0x4

    new-array v0, v0, [Lcom/dchoc/hud/HUDTab;

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v6, 0x4

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    const/16 v6, 0x72f

    invoke-direct {v3, v2, v4, v5, v6}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v1

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v6, 0x5

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    const/16 v6, 0x72b

    invoke-direct {v3, v12, v4, v5, v6}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v2

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v6, 0x6

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    const/16 v6, 0x72d

    invoke-direct {v3, v11, v4, v5, v6}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v12

    new-instance v3, Lcom/dchoc/hud/HUDTab;

    const/4 v4, 0x4

    iget-object v5, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v6, 0xb

    invoke-virtual {v5, v6}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v7, 0x7

    invoke-virtual {v6, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    const/16 v7, 0xa64

    invoke-direct {v3, v4, v5, v6, v7}, Lcom/dchoc/hud/HUDTab;-><init>(ILcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/spriteobject/CollisionBox;I)V

    aput-object v3, v0, v11

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    move v0, v1

    :goto_0
    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    invoke-virtual {v3, v4}, Lcom/dchoc/hud/HUDTab;->setNeighbors([Lcom/dchoc/hud/HUDTab;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/dchoc/hud/HUDItemEmptyMailbox;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDItemEmptyMailbox;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    new-instance v0, Lcom/dchoc/hud/HUDItemEmptyInvite;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDItemEmptyInvite;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    new-instance v0, Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDItemEmptyNeighbors;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v3, Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/hud/HUDConnectivity;-><init>(II)V

    iput-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    new-instance v5, Ljava/util/Vector;

    invoke-direct {v5, v10}, Ljava/util/Vector;-><init>(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    invoke-virtual {v5, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    new-instance v0, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v4

    move v3, v1

    move v6, v2

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    new-instance v8, Ljava/util/Vector;

    invoke-direct {v8, v10}, Ljava/util/Vector;-><init>(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    invoke-virtual {v8, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    new-instance v3, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    move v4, v2

    move v5, v1

    move v6, v2

    move v9, v2

    invoke-direct/range {v3 .. v9}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    iput-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setSorted(Z)V

    new-instance v8, Ljava/util/Vector;

    invoke-direct {v8, v10}, Ljava/util/Vector;-><init>(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    invoke-virtual {v8, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    new-instance v3, Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    move v4, v2

    move v5, v2

    move v6, v1

    move v9, v2

    invoke-direct/range {v3 .. v9}, Lcom/dchoc/hud/HUDTouchArea;-><init>(ZZZLcom/dchoc/spriteobject/CollisionBox;Ljava/util/Vector;Z)V

    iput-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setScrollbar(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setFadingBorder(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->setSortByStrings()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTouchArea;->setSorted(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mButtonClose:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mRectangleBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v3, v3, v1

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v2, v3, v2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v2, v2, v12

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v2, v2, v11

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getGameCenter()Lcom/dchoc/idead/social/SocialGameCenter;

    move-result-object v0

    invoke-virtual {v2, p0}, Lcom/dchoc/idead/social/SocialFacebook;->setListener(Lcom/dchoc/idead/social/ISocialListener;)V

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/social/SocialGameCenter;->setListener(Lcom/dchoc/idead/social/ISocialListener;)V

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v10}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    const/16 v2, 0x20

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGifts:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v10}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v10}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookAppFriends:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v10}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGameCenterFriends:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v10}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookFriends:Ljava/util/Vector;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lcom/dchoc/windows/WindowSocial;->mRetryTimer:J

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookFriends:Z

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookAppFriends:Z

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingGameCenterFriends:Z

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowSocial;->mNewMessages:Z

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mHUDItemAcceptNeighbor:Ljava/util/Vector;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->showMailbox()V

    return-void
.end method

.method private addInviteItem(Lcom/dchoc/hud/HUDItemInvite;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->removeItem(Lcom/dchoc/hud/HUDItem;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    return-void
.end method

.method private addMailboxItem(Lcom/dchoc/hud/HUDItem;)V
    .locals 3

    const/4 v2, 0x1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ne v0, v2, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->removeItem(Lcom/dchoc/hud/HUDItem;)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mNewMessages:Z

    return-void
.end method

.method private static copyFriends(Ljava/util/Vector;Ljava/util/Vector;)V
    .locals 3

    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " before friends.size"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " friendsCopy:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_1
    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {p0, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "after friends.size"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p0}, Ljava/util/Vector;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " friendsCopy:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private executeInvite(Lcom/dchoc/toolkit/FacebookPost;ILjava/lang/String;)V
    .locals 3

    const-string v0, "PJ"

    const-string/jumbo v1, "windowsocail :: executeInivite"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFacebook;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "PJ"

    const-string/jumbo v2, "windowsocail :: executeInvite :: facebookConnected"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFacebook;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/dchoc/toolkit/FacebookPost;->setTargetUserId(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/idead/social/SocialFacebook;->postToInivite(Lcom/dchoc/toolkit/FacebookPost;ILjava/lang/String;)V

    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    iput p2, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPostType:I

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->getFacebookFriends()V

    goto :goto_0
.end method

.method private executePost(Lcom/dchoc/toolkit/FacebookPost;I)V
    .locals 3

    const-string v0, "PJ"

    const-string/jumbo v1, "windowsocail :: executePost"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v0

    const/4 v1, 0x0

    iput-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFacebook;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "PJ"

    const-string/jumbo v2, "windowsocail :: executePost :: facebookConnected"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFacebook;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lcom/dchoc/toolkit/FacebookPost;->setTargetUserId(Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/social/SocialFacebook;->postToFeed(Lcom/dchoc/toolkit/FacebookPost;I)V

    :goto_0
    return-void

    :cond_1
    iput-object p1, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    iput p2, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPostType:I

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->getFacebookFriends()V

    goto :goto_0
.end method

.method private isInviteAdded(Lcom/dchoc/idead/social/SocialFriend;Z)Z
    .locals 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    if-eq v0, v4, :cond_2

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemInvite;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemInvite;->getSocialFriend()Lcom/dchoc/idead/social/SocialFriend;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/dchoc/idead/social/SocialFriend;->compare(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz p2, :cond_0

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowSocial;->removeInviteItem(Lcom/dchoc/hud/HUDItemInvite;)V

    :cond_0
    const/4 v2, 0x1

    :cond_1
    return v2

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method private removeInviteItem(Lcom/dchoc/hud/HUDItemInvite;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDTouchArea;->removeItem(Lcom/dchoc/hud/HUDItem;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    :cond_0
    return-void
.end method

.method private removeMailboxItem(Lcom/dchoc/hud/HUDItem;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDTouchArea;->removeItem(Lcom/dchoc/hud/HUDItem;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mNewMessages:Z

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/hud/HUDItem;->getType()B

    move-result v0

    const/16 v1, 0x12

    if-ne v0, v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->getGiftsLeft()I

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetAccountInformation()V

    :cond_1
    return-void
.end method

.method private setAreaVisible(ZZZZ)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p2}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, p3}, Lcom/dchoc/hud/HUDTouchArea;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0, p4}, Lcom/dchoc/hud/HUDConnectivity;->setVisible(Z)V

    return-void
.end method

.method private updateApplicationFriends(I)V
    .locals 5

    const/4 v2, 0x0

    iget-wide v0, p0, Lcom/dchoc/windows/WindowSocial;->mRetryTimer:J

    int-to-long v3, p1

    add-long/2addr v0, v3

    iput-wide v0, p0, Lcom/dchoc/windows/WindowSocial;->mRetryTimer:J

    iget-wide v0, p0, Lcom/dchoc/windows/WindowSocial;->mRetryTimer:J

    const-wide/16 v3, 0x7530

    cmp-long v0, v0, v3

    if-lez v0, :cond_0

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    const-string v0, "PJ"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v4, "updateApplicationFriends:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-static {v2, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    goto :goto_1

    :cond_0
    move v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviting()Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviteAdded()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviteFailed()Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-static {v2, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    goto :goto_1

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->isInviting()Z

    move-result v3

    if-nez v3, :cond_4

    if-eqz v1, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->invite()V

    const-wide/16 v3, 0x0

    iput-wide v3, p0, Lcom/dchoc/windows/WindowSocial;->mRetryTimer:J

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    return-void
.end method

.method private updateInvites(I)V
    .locals 4

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    if-eq v0, v3, :cond_1

    check-cast v0, Lcom/dchoc/hud/HUDItemInvite;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemInvite;->getSocialFriend()Lcom/dchoc/idead/social/SocialFriend;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v3}, Lcom/dchoc/idead/social/SocialFriend;->isAdded()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowSocial;->removeInviteItem(Lcom/dchoc/hud/HUDItemInvite;)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method private updateMailbox(I)V
    .locals 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    if-eq v0, v4, :cond_2

    check-cast v0, Lcom/dchoc/hud/HUDItemMailbox;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemMailbox;->isAccepted()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowSocial;->removeMailboxItem(Lcom/dchoc/hud/HUDItem;)V

    :cond_0
    invoke-virtual {v3}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mNewMessages:Z

    :cond_1
    return-void

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method


# virtual methods
.method public addAppFriends(Ljava/util/Vector;)V
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->isNeighbor(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v2

    if-eqz v2, :cond_2

    :goto_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lcom/dchoc/windows/WindowSocial;->isInviteAdded(Lcom/dchoc/idead/social/SocialFriend;Z)Z

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->invite()V

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v2, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/util/Vector;->removeAllElements()V

    goto :goto_0
.end method

.method public addDummyNeighbour()V
    .locals 10

    const/16 v4, 0x786

    const/4 v5, 0x0

    const/4 v3, 0x1

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const-string v1, "AJ"

    const-string v2, "1066"

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->dummyNeighborProfile:Lcom/dchoc/idead/player/NeighborProfile;

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const-string v1, "Ananda"

    const-string v2, "1067"

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->dummyNeighborProfile2:Lcom/dchoc/idead/player/NeighborProfile;

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->dummyNeighborProfile:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->dummyNeighborProfile2:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    const/16 v1, 0x30

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v6

    new-instance v4, Lcom/dchoc/idead/player/NeighborGift;

    iget-object v5, p0, Lcom/dchoc/windows/WindowSocial;->dummyNeighborProfile:Lcom/dchoc/idead/player/NeighborProfile;

    const-wide/32 v7, 0x4996032c

    move v9, v3

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    invoke-virtual {v0, v4}, Lcom/dchoc/windows/WindowSocial;->addGift(Lcom/dchoc/idead/player/NeighborGift;)V

    return-void
.end method

.method public addFriends(Ljava/util/Vector;)V
    .locals 4

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->isNeighbor(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    :goto_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    invoke-direct {p0, v0, v2}, Lcom/dchoc/windows/WindowSocial;->isInviteAdded(Lcom/dchoc/idead/social/SocialFriend;Z)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Lcom/dchoc/hud/HUDItemInvite;

    invoke-direct {v3}, Lcom/dchoc/hud/HUDItemInvite;-><init>()V

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDItemInvite;->setSocialFriend(Lcom/dchoc/idead/social/SocialFriend;)V

    invoke-direct {p0, v3}, Lcom/dchoc/windows/WindowSocial;->addInviteItem(Lcom/dchoc/hud/HUDItemInvite;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p1}, Ljava/util/Vector;->removeAllElements()V

    goto :goto_0
.end method

.method public addGift(Lcom/dchoc/idead/player/NeighborGift;)V
    .locals 2

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborGift;->getID()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/windows/WindowSocial;->getGift(J)Lcom/dchoc/idead/player/NeighborGift;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGifts:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    new-instance v0, Lcom/dchoc/hud/HUDItemAcceptGift;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDItemAcceptGift;-><init>()V

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItemAcceptGift;->setGift(Lcom/dchoc/idead/player/NeighborGift;)V

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowSocial;->addMailboxItem(Lcom/dchoc/hud/HUDItem;)V

    goto :goto_0
.end method

.method public addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 6

    const/4 v5, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    const/16 v1, 0x14

    if-le v0, v1, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-nez v0, :cond_0

    move v1, v2

    :goto_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {p1, v0}, Lcom/dchoc/idead/player/NeighborProfile;->compare(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v0, v5}, Lcom/dchoc/idead/social/SocialFriend;->setAdded(Z)V

    :cond_3
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaInvite:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v3

    move v1, v2

    :goto_2
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_4

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    if-eq v0, v4, :cond_7

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemInvite;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemInvite;->getSocialFriend()Lcom/dchoc/idead/social/SocialFriend;

    move-result-object v4

    invoke-virtual {p1, v4}, Lcom/dchoc/idead/player/NeighborProfile;->compare(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-virtual {v0, v5}, Lcom/dchoc/hud/HUDItemInvite;->setAccepted(Z)V

    :cond_4
    new-instance v0, Lcom/dchoc/hud/HUDItemNeighbor;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDItemNeighbor;-><init>()V

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItemNeighbor;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ne v1, v5, :cond_5

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDTouchArea;->removeItem(Lcom/dchoc/hud/HUDItem;)V

    :cond_5
    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v1, v0}, Lcom/dchoc/hud/HUDTouchArea;->addItem(Lcom/dchoc/hud/HUDItem;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v1

    :goto_3
    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_8

    invoke-virtual {v1, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemNeighbor;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemNeighbor;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_1

    :cond_7
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_8
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getAddNeighbourToHUD()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/AlljoynBridge;->showNewNeighbourToast(Ljava/lang/String;Ljava/lang/String;)V

    :cond_9
    invoke-static {p1}, Lcom/dchoc/idead/player/PlayerProfile;->isNeighborAccepted(Lcom/dchoc/idead/player/NeighborProfile;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDItemAcceptNeighbor;-><init>()V

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItemAcceptNeighbor;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mHUDItemAcceptNeighbor:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowSocial;->addMailboxItem(Lcom/dchoc/hud/HUDItem;)V

    goto/16 :goto_0
.end method

.method public callback(I)V
    .locals 3

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelName(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->hostAdvertiseChannel()V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :pswitch_1
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->showMailbox()V

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->showNeighbors(Lcom/dchoc/idead/player/NeighborProfile;)V

    goto :goto_0

    :pswitch_3
    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->showInvite()V

    goto :goto_0

    :pswitch_4
    const-string v0, "PJ"

    const-string v1, "facebook button pressed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->showConnectivity()V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public clearPendingPost()V
    .locals 1

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    return-void
.end method

.method public connect(II)V
    .locals 5

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v3

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getGameCenter()Lcom/dchoc/idead/social/SocialGameCenter;

    move-result-object v4

    if-nez p1, :cond_2

    move v0, v1

    :goto_0
    if-ne p2, v1, :cond_4

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPost:Lcom/dchoc/toolkit/FacebookPost;

    iget v1, p0, Lcom/dchoc/windows/WindowSocial;->mPendingPostType:I

    invoke-direct {p0, v0, v1}, Lcom/dchoc/windows/WindowSocial;->executePost(Lcom/dchoc/toolkit/FacebookPost;I)V

    :cond_0
    invoke-virtual {v3}, Lcom/dchoc/idead/social/SocialFacebook;->getAppFriends()V

    :cond_1
    :goto_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConnectivity;->updateStatus()V

    return-void

    :cond_2
    move v0, v2

    goto :goto_0

    :cond_3
    const-string v0, "Failed to connect to Facebook"

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->debug(Ljava/lang/String;)V

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookFriends:Z

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookAppFriends:Z

    goto :goto_1

    :cond_4
    if-nez p2, :cond_1

    if-eqz v0, :cond_5

    invoke-virtual {v4}, Lcom/dchoc/idead/social/SocialGameCenter;->getFriends()V

    goto :goto_1

    :cond_5
    const-string v0, "Failed to connect to GameCenter"

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->debug(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public getActiveAreaName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mActiveAreaName:Ljava/lang/String;

    return-object v0
.end method

.method public getAppFriends(ILjava/util/Vector;I)V
    .locals 3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    move v0, v1

    :goto_0
    if-ne p3, v1, :cond_3

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookAppFriends:Ljava/util/Vector;

    invoke-static {p2, v0}, Lcom/dchoc/windows/WindowSocial;->copyFriends(Ljava/util/Vector;Ljava/util/Vector;)V

    :goto_1
    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookAppFriends:Z

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFacebook;->getFriends()V

    :cond_0
    :goto_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConnectivity;->updateStatus()V

    return-void

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    const-string v0, "Failed to get Facebook application friends"

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->debug(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    if-nez p3, :cond_0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGameCenterFriends:Ljava/util/Vector;

    invoke-static {p2, v0}, Lcom/dchoc/windows/WindowSocial;->copyFriends(Ljava/util/Vector;Ljava/util/Vector;)V

    :goto_3
    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingGameCenterFriends:Z

    goto :goto_2

    :cond_4
    const-string v0, "Failed to get GameCenter application friends"

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->debug(Ljava/lang/String;)V

    goto :goto_3
.end method

.method public getFacebookFriends()V
    .locals 3

    const/4 v2, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isNetworkAvailable()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/DCiDead;->getNetworkHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-static {}, Landroid/os/Message;->obtain()Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getFacebook()Lcom/dchoc/idead/social/SocialFacebook;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookFriends:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookAppFriends:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookFriends:Z

    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookAppFriends:Z

    const-string v1, "PJ"

    const-string v2, "getFacebookFriends - WindowSocial"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFacebook;->connect()V

    goto :goto_0
.end method

.method public getFriends(ILjava/util/Vector;I)V
    .locals 3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_1

    move v0, v1

    :goto_0
    if-ne p3, v1, :cond_0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookFriends:Ljava/util/Vector;

    invoke-static {p2, v0}, Lcom/dchoc/windows/WindowSocial;->copyFriends(Ljava/util/Vector;Ljava/util/Vector;)V

    :goto_1
    iput-boolean v2, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookFriends:Z

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConnectivity;->updateStatus()V

    return-void

    :cond_1
    move v0, v2

    goto :goto_0

    :cond_2
    const-string v0, "Failed to get Facebook friends"

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->debug(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public getGameCenterFriends()V
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getGameCenter()Lcom/dchoc/idead/social/SocialGameCenter;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mGameCenterFriends:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->removeAllElements()V

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingGameCenterFriends:Z

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialGameCenter;->connect()V

    return-void
.end method

.method public getGift(J)Lcom/dchoc/idead/player/NeighborGift;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGifts:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGifts:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getID()J

    move-result-wide v2

    cmp-long v2, v2, p1

    if-nez v2, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getGiftsLeft()I
    .locals 5

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mAreaMailbox:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v3

    move v1, v0

    move v2, v0

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItem;->getType()B

    move-result v0

    const/16 v4, 0x12

    if-ne v0, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return v2
.end method

.method public getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;
    .locals 4

    const/4 v2, 0x0

    if-nez p1, :cond_1

    move-object v0, v2

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public getNeighbors()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    return-object v0
.end method

.method public hasNewMessages()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mNewMessages:Z

    return v0
.end method

.method public isConnectingFacebook()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookFriends:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookAppFriends:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isConnectingGameCenter()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingGameCenterFriends:Z

    return v0
.end method

.method public isNeighbor(Lcom/dchoc/idead/social/SocialFriend;)Z
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/player/NeighborProfile;->compare(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v2, v3

    :cond_0
    :goto_1
    return v2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mApplicationFriends:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/social/SocialFriend;->compare(Lcom/dchoc/idead/social/SocialFriend;)Z

    move-result v0

    if-eqz v0, :cond_3

    move v2, v3

    goto :goto_1

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2
.end method

.method public logicUpdate(I)V
    .locals 3

    invoke-super {p0, p1}, Lcom/dchoc/windows/Window;->logicUpdate(I)V

    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookAppFriends:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookAppFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dd Facebook app friends"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookAppFriends:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookAppFriends:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->addAppFriends(Ljava/util/Vector;)V

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingGameCenterFriends:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGameCenterFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mGameCenterFriends:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->addAppFriends(Ljava/util/Vector;)V

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/windows/WindowSocial;->mUpdatingFacebookFriends:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mFacebookFriends:Ljava/util/Vector;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->addFriends(Ljava/util/Vector;)V

    :cond_2
    invoke-direct {p0, p1}, Lcom/dchoc/windows/WindowSocial;->updateMailbox(I)V

    invoke-direct {p0, p1}, Lcom/dchoc/windows/WindowSocial;->updateInvites(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyMailbox:Lcom/dchoc/hud/HUDItemEmptyMailbox;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItemEmptyMailbox;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyInvite:Lcom/dchoc/hud/HUDItemEmptyInvite;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItemEmptyInvite;->logicUpdate(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    invoke-virtual {v0, p1}, Lcom/dchoc/hud/HUDItemEmptyNeighbors;->logicUpdate(I)V

    invoke-direct {p0, p1}, Lcom/dchoc/windows/WindowSocial;->updateApplicationFriends(I)V

    return-void
.end method

.method public open()V
    .locals 5

    invoke-super {p0}, Lcom/dchoc/windows/Window;->open()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mConnectivity:Lcom/dchoc/hud/HUDConnectivity;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDConnectivity;->updateStatus()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-object v4, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    if-eq v0, v4, :cond_1

    invoke-virtual {v3, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemNeighbor;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemNeighbor;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v4

    if-ne v4, v2, :cond_0

    :cond_0
    invoke-virtual {v4}, Lcom/dchoc/idead/player/NeighborProfile;->updateGifts()V

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDItemNeighbor;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/hud/HUD;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->hasNewMessages()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->showMailbox()V

    :cond_3
    :goto_1
    return-void

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowSocial;->showNeighbors(Lcom/dchoc/idead/player/NeighborProfile;)V

    goto :goto_1
.end method

.method public postFacebook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 7

    if-eqz p1, :cond_0

    if-nez p2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    const-string v5, "Play on Android"

    const-string v3, "http://play.google.com/store/apps/details?id=com.sc.switchcompagnie"

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getFacebookID()Ljava/lang/String;

    move-result-object v6

    if-nez p3, :cond_2

    const-string v4, "https://crm.digitalchocolate.online/dead/dchoc_zombielane.png"

    :goto_1
    new-instance v0, Lcom/dchoc/toolkit/FacebookPost;

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/toolkit/FacebookPost;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, p4}, Lcom/dchoc/windows/WindowSocial;->executePost(Lcom/dchoc/toolkit/FacebookPost;I)V

    goto :goto_0

    :cond_2
    move-object v4, p3

    goto :goto_1
.end method

.method public postInvite(Lcom/dchoc/idead/social/SocialFriend;)V
    .locals 7

    const-string v0, "PJ"

    const-string/jumbo v1, "windowsocail :: postInvite"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/16 v0, 0x9e9

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    const/16 v0, 0x9ed

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "Play on Android"

    const-string v3, "http://play.google.com/store/apps/details?id=com.sc.switchcompagnie"

    const-string v4, "https://crm.digitalchocolate.online/dead/dchoc_zombielane.png"

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v6

    new-instance v0, Lcom/dchoc/toolkit/FacebookPost;

    invoke-direct/range {v0 .. v6}, Lcom/dchoc/toolkit/FacebookPost;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1, v6}, Lcom/dchoc/windows/WindowSocial;->executeInvite(Lcom/dchoc/toolkit/FacebookPost;ILjava/lang/String;)V

    goto :goto_0
.end method

.method public postToFeed(II)V
    .locals 0

    return-void
.end method

.method public postTwitter(Ljava/lang/String;)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getTwitter()Lcom/dchoc/idead/social/SocialTwitter;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/dchoc/idead/social/SocialTwitter;->postToFeed(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public removeAcceptNeighborItems()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mHUDItemAcceptNeighbor:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItemAcceptNeighbor;

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowSocial;->removeMailboxItem(Lcom/dchoc/hud/HUDItem;)V

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mHUDItemAcceptNeighbor:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    return-void
.end method

.method public removeAllNeighbors()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTouchArea;->removeItems()V

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mNeighbors:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->clear()V

    return-void
.end method

.method public showConnectivity()V
    .locals 4

    const/4 v3, 0x3

    const/4 v2, 0x0

    const-string v0, "PJ"

    const-string/jumbo v1, "showConnectivity"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    sget-object v0, Lcom/dchoc/windows/WindowSocial;->TAB_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v3

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mActiveAreaName:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v2, v2, v2, v0}, Lcom/dchoc/windows/WindowSocial;->setAreaVisible(ZZZZ)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->trackTab()V

    return-void
.end method

.method public showInvite()V
    .locals 3

    const/4 v2, 0x2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    sget-object v0, Lcom/dchoc/windows/WindowSocial;->TAB_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v2

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mActiveAreaName:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v1, v1, v0, v1}, Lcom/dchoc/windows/WindowSocial;->setAreaVisible(ZZZZ)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->trackTab()V

    const/16 v0, 0x13

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowNpcDialog;->checkConnectionDialog()Z

    return-void
.end method

.method public showMailbox()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v0, v0, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDTab;->press()V

    sget-object v0, Lcom/dchoc/windows/WindowSocial;->TAB_NAMES:[Ljava/lang/String;

    aget-object v0, v0, v1

    iput-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mActiveAreaName:Ljava/lang/String;

    const/4 v0, 0x1

    invoke-direct {p0, v0, v1, v1, v1}, Lcom/dchoc/windows/WindowSocial;->setAreaVisible(ZZZZ)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->trackTab()V

    return-void
.end method

.method public showNeighbors(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 4

    const/4 v2, 0x1

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mTabs:[Lcom/dchoc/hud/HUDTab;

    aget-object v1, v1, v2

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTab;->press()V

    sget-object v1, Lcom/dchoc/windows/WindowSocial;->TAB_NAMES:[Ljava/lang/String;

    aget-object v1, v1, v2

    iput-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mActiveAreaName:Ljava/lang/String;

    invoke-direct {p0, v0, v2, v0, v0}, Lcom/dchoc/windows/WindowSocial;->setAreaVisible(ZZZZ)V

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowSocial;->trackTab()V

    if-eqz p1, :cond_0

    iget-object v1, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v1}, Lcom/dchoc/hud/HUDTouchArea;->getItems()Ljava/util/Vector;

    move-result-object v2

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/hud/HUDItem;

    iget-object v3, p0, Lcom/dchoc/windows/WindowSocial;->mEmptyNeighbors:Lcom/dchoc/hud/HUDItemEmptyNeighbors;

    if-eq v0, v3, :cond_1

    check-cast v0, Lcom/dchoc/hud/HUDItemNeighbor;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDItemNeighbor;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-ne p1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowSocial;->mAreaNeighbors:Lcom/dchoc/hud/HUDTouchArea;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDTouchArea;->setPage(I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
