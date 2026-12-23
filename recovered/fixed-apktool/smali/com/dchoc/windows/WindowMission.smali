.class public final Lcom/dchoc/windows/WindowMission;
.super Lcom/dchoc/windows/Window;


# static fields
.field public static final BUTTON_BUY_OBJECTIVE:I = 0x0

.field public static final BUTTON_FACEBOOK:I = 0x4

.field public static final BUTTON_OK:I = 0x3

.field public static final BUTTON_TWITTER:I = 0x5

.field public static final COLLISION_DELIMITER_1:I = 0x6e

.field public static final COLLISION_DELIMITER_2:I = 0x6f

.field public static final COLLISION_DESCRIPTION:I = 0x2

.field public static final COLLISION_DESCRIPTION_RECTANGLE:I = 0x3d

.field public static final COLLISION_FACEBOOK:I = 0x6

.field public static final COLLISION_HINT:I = 0x3

.field public static final COLLISION_HINT_IMAGE:I = 0x8

.field public static final COLLISION_HINT_LARGE:I = 0x9

.field public static final COLLISION_HINT_RECTANGLE:I = 0x3c

.field public static final COLLISION_HINT_RECTANGLE_LARGE:I = 0x3e

.field public static final COLLISION_OBJECTIVE_BUY:I = 0x28

.field public static final COLLISION_OBJECTIVE_DESCRIPTION:I = 0x14

.field public static final COLLISION_OBJECTIVE_ICON:I = 0xa

.field public static final COLLISION_OBJECTIVE_SLOT:I = 0x32

.field public static final COLLISION_OBJECTIVE_TARGET:I = 0x1e

.field public static final COLLISION_OK:I = 0x4

.field public static final COLLISION_TIME_REMAINING:I = 0x64

.field public static final COLLISION_TIME_REMAINING_TEXT:I = 0x65

.field public static final COLLISION_TITLE:I = 0x5

.field public static final COLLISION_TWITTER:I = 0x7

.field public static final EMPTY_SPACE:Ljava/lang/String; = " "

.field public static final OBJECTIVES_MAX:I = 0x3

.field private static mMission:Lcom/dchoc/idead/missions/Mission;

.field private static smReplace:[Ljava/lang/String;


# instance fields
.field private mButtonFacebook:Lcom/dchoc/hud/HUDButton;

.field private mButtonOK:Lcom/dchoc/hud/HUDButton;

.field private mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

.field private mButtonTwitter:Lcom/dchoc/hud/HUDButton;

.field private mBuyStepEvent:Lcom/dchoc/idead/tracking/BuyMissionStepEvent;

.field private mDelimiterRectangle1:Lcom/dchoc/hud/Rectangle;

.field private mDelimiterRectangle2:Lcom/dchoc/hud/Rectangle;

.field private mImageHint:Lcom/dchoc/hud/HUDImage;

.field private mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

.field private mImageObjectiveIcon:[Lcom/dchoc/hud/HUDImage;

.field private mRectangleDescription:Lcom/dchoc/hud/RoundRectangle;

.field private mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

.field private mRectangleTimeRemaining:Lcom/dchoc/hud/RoundRectangle;

.field private mSlotObjectives:Lcom/dchoc/hud/SlotBackground;

.field private mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

.field private mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTimeRemaining:Lcom/dchoc/hud/HUDAutoTextField;

.field private mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/windows/WindowMission;->smReplace:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 12

    const/4 v11, 0x2

    const/4 v10, 0x5

    const/4 v9, 0x3

    const/4 v1, 0x0

    const/4 v8, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x13906

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x108b0

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowMission;->initCollisions()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v8}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    sub-int/2addr v0, v2

    shr-int/lit8 v0, v0, 0x1

    add-int/lit8 v0, v0, -0xa

    iput v0, p0, Lcom/dchoc/windows/WindowMission;->mPosY:I

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x3d

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v2, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleDescription:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleDescription:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleDescription:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x3c

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v2, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v2, v1}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleTimeRemaining:Lcom/dchoc/hud/RoundRectangle;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleTimeRemaining:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v2, v1}, Lcom/dchoc/hud/RoundRectangle;->setGradient(Z)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleTimeRemaining:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mRectangleTimeRemaining:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x32

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v5

    invoke-direct {v2, v3, v0, v4, v5}, Lcom/dchoc/hud/SlotBackground;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mSlotObjectives:Lcom/dchoc/hud/SlotBackground;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mSlotObjectives:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    new-array v0, v9, [Lcom/dchoc/hud/HUDImage;

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveIcon:[Lcom/dchoc/hud/HUDImage;

    new-array v0, v9, [Lcom/dchoc/hud/HUDAutoTextField;

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    new-array v0, v9, [Lcom/dchoc/hud/HUDTarget;

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    new-array v0, v9, [Lcom/dchoc/hud/HUDAutoTextField;

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    new-array v0, v9, [Lcom/dchoc/hud/HUDButton;

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    new-array v0, v9, [Lcom/dchoc/hud/HUDImage;

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

    move v0, v1

    :goto_0
    if-ge v0, v9, :cond_0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, v0, 0xa

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveIcon:[Lcom/dchoc/hud/HUDImage;

    new-instance v4, Lcom/dchoc/hud/HUDImage;

    const/4 v5, 0x0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v7

    shr-int/lit8 v7, v7, 0x1

    add-int/2addr v6, v7

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v7

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v7

    invoke-direct {v4, v5, v6, v2, v1}, Lcom/dchoc/hud/HUDImage;-><init>(Lcom/dchoc/spriteobject/SpriteObject;IIZ)V

    aput-object v4, v3, v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, v0, 0x14

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v4, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v4, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    aput-object v4, v3, v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v2, v2, v0

    invoke-virtual {v2, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, v0, 0x1e

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    new-instance v4, Lcom/dchoc/hud/HUDTarget;

    const v5, 0x138ee

    const v6, 0x13a67

    invoke-direct {v4, v5, v6}, Lcom/dchoc/hud/HUDTarget;-><init>(II)V

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v4, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-direct {v4, v2}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    aput-object v4, v3, v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v2, v2, v0

    invoke-virtual {v2, v1, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, v0, 0x28

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    new-instance v4, Lcom/dchoc/hud/HUDButton;

    add-int/lit8 v5, v0, 0x0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    const v7, 0x10532

    invoke-direct {v4, v5, v6, v2, v7}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    aput-object v4, v3, v0

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, v0, 0x28

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

    new-instance v4, Lcom/dchoc/hud/HUDImage;

    const v5, 0x10bae

    invoke-direct {v4, v5}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    aput-object v4, v3, v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    add-int/2addr v4, v5

    iget-object v5, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

    aget-object v5, v5, v0

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDImage;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    sub-int/2addr v4, v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    add-int/2addr v2, v5

    invoke-virtual {v3, v4, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveIcon:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v3, v0

    invoke-virtual {v2, v3}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_0
    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDImage;

    const v3, 0x10bba

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v0

    invoke-direct {v2, v3, v4, v0}, Lcom/dchoc/hud/HUDImage;-><init>(III)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mImageHint:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mImageHint:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setScaleToFit(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v11}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v10}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    shr-int/lit8 v4, v4, 0x1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v2, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v2, v3, v4, v5, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v2, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x65

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-direct {v1, v2, v3, v4, v0}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMission;->mTextTimeRemaining:Lcom/dchoc/hud/HUDAutoTextField;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextTimeRemaining:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v8, v8}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mTextTimeRemaining:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-direct {v1, v9, v0, v11}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mButtonOK:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x6

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    const/4 v2, 0x4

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

    const v4, 0x13962

    invoke-direct {v1, v2, v3, v0, v4}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMission;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x7

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    add-int/2addr v2, v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v3

    const v3, 0x1393e

    invoke-direct {v1, v10, v2, v0, v3}, Lcom/dchoc/hud/HUDButton;-><init>(IIII)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMission;->mButtonTwitter:Lcom/dchoc/hud/HUDButton;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x6e

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/Rectangle;

    const v2, 0xbdaa74

    invoke-direct {v1, v0, p0, v2}, Lcom/dchoc/hud/Rectangle;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMission;->mDelimiterRectangle1:Lcom/dchoc/hud/Rectangle;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mDelimiterRectangle1:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v1, 0x6f

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    new-instance v1, Lcom/dchoc/hud/Rectangle;

    const v2, 0xbdaa74

    invoke-direct {v1, v0, p0, v2}, Lcom/dchoc/hud/Rectangle;-><init>(Lcom/dchoc/spriteobject/CollisionBox;Lcom/dchoc/hud/HUDObject;I)V

    iput-object v1, p0, Lcom/dchoc/windows/WindowMission;->mDelimiterRectangle2:Lcom/dchoc/hud/Rectangle;

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mObjects:Lcom/dchoc/hud/HUDCollection;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mDelimiterRectangle2:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method

.method private buyObjective(Lcom/dchoc/idead/missions/MissionObjective;)V
    .locals 10

    const/16 v9, 0xb

    const/16 v8, 0x9

    const/4 v2, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->isPurchased()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockCurrency()I

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockPrice()I

    move-result v0

    if-ne v3, v8, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    if-lt v4, v0, :cond_2

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCoins(I)V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Buy "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v6}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v6

    invoke-static {v6}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " MissionObjective - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " Coins"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Level - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "Spend Coins"

    invoke-static {v5, v4}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v6, "Coins"

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v4}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move v0, v2

    :goto_1
    if-eqz v0, :cond_6

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowOutOfCashCoins;

    if-ne v3, v8, :cond_5

    :goto_2
    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowOutOfCashCoins;->setMode(I)V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_0

    :cond_2
    move v0, v1

    goto :goto_1

    :cond_3
    const/4 v4, 0x7

    if-ne v3, v4, :cond_7

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    if-lt v4, v0, :cond_4

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCash(I)V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v4}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Buy "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget-object v6, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v6}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v6

    invoke-static {v6}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " MissionObjective - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " Cash"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Level - "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v5, "Spend Cash"

    invoke-static {v5, v4}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v6, "Cash"

    invoke-virtual {v4, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, ""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v5, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ""

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v0, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6, v4}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move v0, v2

    goto/16 :goto_1

    :cond_4
    move v0, v1

    goto/16 :goto_1

    :cond_5
    move v1, v2

    goto/16 :goto_2

    :cond_6
    invoke-virtual {p1, v1}, Lcom/dchoc/idead/missions/MissionObjective;->setPurchased(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {p0, v0}, Lcom/dchoc/windows/WindowMission;->setMission(Lcom/dchoc/idead/missions/Mission;)V

    goto/16 :goto_0

    :cond_7
    move v0, v2

    goto/16 :goto_1
.end method


# virtual methods
.method public callback(I)V
    .locals 7

    const/16 v2, 0x12

    const/4 v0, 0x3

    const/4 v5, 0x1

    if-ne p1, v0, :cond_1

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    sget-object v0, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    const/16 v1, 0x927

    if-ne v0, v1, :cond_0

    const/16 v0, 0x13

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowNpcDialog;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowNpcDialog;->checkConnectionDialog()Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-ltz p1, :cond_2

    if-ge p1, v0, :cond_2

    sget-object v0, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    add-int/lit8 v1, p1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mBuyStepEvent:Lcom/dchoc/idead/tracking/BuyMissionStepEvent;

    sget-object v2, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockPrice()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getGoal()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getCounter()I

    move-result v6

    sub-int/2addr v5, v6

    invoke-virtual {v1, v2, v3, v4, v5}, Lcom/dchoc/idead/tracking/BuyMissionStepEvent;->trackSpend(IIII)V

    invoke-direct {p0, v0}, Lcom/dchoc/windows/WindowMission;->buyObjective(Lcom/dchoc/idead/missions/MissionObjective;)V

    goto :goto_0

    :cond_2
    const/4 v0, 0x4

    if-ne p1, v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getFacebookPost()[I

    move-result-object v1

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    const/4 v2, 0x0

    aget v2, v1, v2

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    aget v3, v1, v5

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aget v1, v1, v4

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1, v5}, Lcom/dchoc/windows/WindowSocial;->postFacebook(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    goto :goto_0

    :cond_3
    const/4 v0, 0x5

    if-ne p1, v0, :cond_0

    sget-object v0, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getTwitterPost()I

    move-result v1

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->postTwitter(Ljava/lang/String;)V

    goto :goto_0
.end method

.method public setMission(Lcom/dchoc/idead/missions/Mission;)V
    .locals 10

    const/4 v9, 0x5

    const/4 v8, -0x1

    const/4 v7, 0x3

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    sput-object p1, Lcom/dchoc/windows/WindowMission;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getTwitter()Lcom/dchoc/idead/social/SocialTwitter;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mButtonTwitter:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialTwitter;->isAvailable()Z

    move-result v0

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDButton;->setEnabled(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mButtonFacebook:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getFacebookPost()[I

    move-result-object v0

    if-eqz v0, :cond_5

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mButtonTwitter:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getTwitterPost()I

    move-result v0

    if-eq v0, v8, :cond_6

    move v0, v1

    :goto_2
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getFacebookPost()[I

    move-result-object v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getTwitterPost()I

    move-result v0

    if-eq v0, v8, :cond_7

    :cond_1
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, v7}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x3c

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    :goto_3
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v3, 0xbc0

    if-ne v0, v3, :cond_8

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v3

    invoke-static {v9}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mRectangleDescription:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v3

    const/4 v4, 0x4

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->getSplittedText()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-lt v0, v7, :cond_2

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v3

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    :cond_2
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v3, 0xb22

    invoke-static {v9}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/RoundRectangle;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mImageHint:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_3
    :goto_4
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getObjectives()Ljava/util/Vector;

    move-result-object v4

    move v3, v2

    :goto_5
    if-ge v3, v7, :cond_f

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ge v0, v3, :cond_e

    const/4 v0, 0x0

    :goto_6
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v5

    const/16 v6, 0xbc0

    if-ne v5, v6, :cond_4

    const/4 v0, 0x0

    :cond_4
    invoke-virtual {p0, v0, v3}, Lcom/dchoc/windows/WindowMission;->setObjective(Lcom/dchoc/idead/missions/MissionObjective;I)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_5

    :cond_5
    move v0, v2

    goto/16 :goto_1

    :cond_6
    move v0, v2

    goto/16 :goto_2

    :cond_7
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x9

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setSizes(IIII)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    const/16 v3, 0x3e

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v3, v4, v5, v6, v0}, Lcom/dchoc/hud/RoundRectangle;->setSizes(IIII)V

    goto/16 :goto_3

    :cond_8
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getTitleTextID()I

    move-result v3

    invoke-static {v9}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mRectangleDescription:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v3

    const/4 v4, 0x4

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDAutoTextField;->getSplittedText()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-lt v0, v7, :cond_9

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextDescription:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getDescriptionTextID()I

    move-result v3

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    :cond_9
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextComingSoon:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mRectangleHint:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getHintTextID()I

    move-result v0

    if-eq v0, v8, :cond_b

    move v0, v1

    :goto_7
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/RoundRectangle;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getHintTextID()I

    move-result v0

    if-eq v0, v8, :cond_c

    move v0, v1

    :goto_8
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    if-nez v0, :cond_a

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mImageHint:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getHintTextID()I

    move-result v0

    if-eq v0, v8, :cond_d

    move v0, v1

    :goto_9
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    :cond_a
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getHintTextID()I

    move-result v0

    if-eq v0, v8, :cond_3

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextHint:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getHintTextID()I

    move-result v3

    invoke-static {v7}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_4

    :cond_b
    move v0, v2

    goto :goto_7

    :cond_c
    move v0, v2

    goto :goto_8

    :cond_d
    move v0, v2

    goto :goto_9

    :cond_e
    invoke-virtual {v4, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    goto/16 :goto_6

    :cond_f
    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mDelimiterRectangle1:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    const/4 v5, 0x2

    if-lt v0, v5, :cond_11

    move v0, v1

    :goto_a
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/Rectangle;->setVisible(Z)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mDelimiterRectangle2:Lcom/dchoc/hud/Rectangle;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-lt v0, v7, :cond_12

    move v0, v1

    :goto_b
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/Rectangle;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextTimeRemaining:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mRectangleTimeRemaining:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/RoundRectangle;->setVisible(Z)V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v0

    if-eqz v0, :cond_10

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getTimeLeft()I

    move-result v3

    const v5, 0xea60

    div-int/2addr v3, v5

    invoke-static {v3, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->formatTime(IZ)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v3, 0x1d

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextTimeRemaining:Lcom/dchoc/hud/HUDAutoTextField;

    const/4 v5, 0x2

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v5

    invoke-virtual {v3, v0, v5}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    :cond_10
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v3

    add-int/lit8 v3, v3, 0x32

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mSlotObjectives:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    invoke-virtual {v3, v4, v0}, Lcom/dchoc/hud/SlotBackground;->setSize(II)V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getType()I

    move-result v0

    const/16 v3, 0xbc0

    if-ne v0, v3, :cond_13

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mSlotObjectives:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/SlotBackground;->setVisible(Z)V

    :goto_c
    new-instance v0, Lcom/dchoc/idead/tracking/BuyMissionStepEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/BuyMissionStepEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/windows/WindowMission;->mBuyStepEvent:Lcom/dchoc/idead/tracking/BuyMissionStepEvent;

    goto/16 :goto_0

    :cond_11
    move v0, v2

    goto/16 :goto_a

    :cond_12
    move v0, v2

    goto/16 :goto_b

    :cond_13
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mSlotObjectives:Lcom/dchoc/hud/SlotBackground;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/SlotBackground;->setVisible(Z)V

    goto :goto_c
.end method

.method public setObjective(Lcom/dchoc/idead/missions/MissionObjective;I)V
    .locals 7

    const/16 v5, 0xa0b

    const/4 v6, 0x4

    const/4 v1, 0x1

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveIcon:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v0, p2

    if-eqz p1, :cond_0

    move v0, v1

    :goto_0
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v0, p2

    if-eqz p1, :cond_1

    move v0, v1

    :goto_1
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v3, v0, p2

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->isPurchased()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockPrice()I

    move-result v0

    if-lez v0, :cond_2

    move v0, v1

    :goto_2
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDButton;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveComplete:[Lcom/dchoc/hud/HUDImage;

    aget-object v3, v0, p2

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_3

    move v0, v1

    :goto_3
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getType()I

    move-result v0

    if-ne v0, v5, :cond_5

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v0, v0, p2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTarget;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v0, p2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_4

    move v0, v1

    :goto_4
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :goto_5
    if-nez p1, :cond_8

    :goto_6
    return-void

    :cond_0
    move v0, v2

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
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, p2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v3, v0, p2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_6

    move v0, v1

    :goto_7
    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDTarget;->setVisible(Z)V

    goto :goto_5

    :cond_6
    move v0, v2

    goto :goto_7

    :cond_7
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, p2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v0, v0, p2

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDTarget;->setVisible(Z)V

    goto :goto_5

    :cond_8
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mImageObjectiveIcon:[Lcom/dchoc/hud/HUDImage;

    aget-object v0, v0, p2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getIconID()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setImage(I)V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockPrice()I

    move-result v0

    if-lez v0, :cond_9

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v0, v0, p2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockPrice()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDButton;->setText(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockCurrency()I

    move-result v0

    const/16 v3, 0x9

    if-ne v0, v3, :cond_a

    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v0, v0, p2

    const v3, 0x1049f

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    :cond_9
    :goto_8
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getCounter()I

    move-result v0

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getGoal()I

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getType()I

    move-result v4

    if-ne v4, v5, :cond_b

    sub-int v0, v3, v0

    invoke-static {v0, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->formatTime(IZ)Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjectiveText:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, p2

    invoke-virtual {v3, v0, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;I)V

    :goto_9
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, p2, 0x28

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v4

    iget-object v5, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v5, v5, p2

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDTarget;->getHeight()I

    move-result v5

    sub-int/2addr v4, v5

    div-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getUnlockPrice()I

    move-result v4

    if-lez v4, :cond_c

    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v4, v4, p2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v0

    add-int/lit8 v0, v0, -0x5

    iget-object v5, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v5, v5, p2

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDTarget;->getWidth()I

    move-result v5

    sub-int/2addr v0, v5

    invoke-virtual {v4, v0, v3}, Lcom/dchoc/hud/HUDTarget;->setPosition(II)V

    :goto_a
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    add-int/lit8 v3, p2, 0x14

    invoke-virtual {v0, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, p2

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, p2

    invoke-virtual {v3}, Lcom/dchoc/hud/HUDAutoTextField;->getX()I

    move-result v3

    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v4, v4, p2

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDAutoTextField;->getWidth()I

    move-result v4

    add-int/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v4, v4, p2

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDTarget;->getX()I

    move-result v4

    if-ge v4, v3, :cond_d

    sub-int v0, v3, v4

    add-int/lit8 v0, v0, 0x5

    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, p2

    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v4, v4, p2

    invoke-virtual {v4}, Lcom/dchoc/hud/HUDAutoTextField;->getWidth()I

    move-result v4

    sub-int v0, v4, v0

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    :goto_b
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v0, v0, p2

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowMission;->smReplace:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getGoal()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v0, v2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/MissionObjective;->getDescriptionTextID()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowMission;->smReplace:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v1, v1, p2

    invoke-static {v6}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_6

    :cond_a
    iget-object v0, p0, Lcom/dchoc/windows/WindowMission;->mButtonObjectiveBuy:[Lcom/dchoc/hud/HUDButton;

    aget-object v0, v0, p2

    const v3, 0x104a3

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDButton;->setIcon(I)V

    goto/16 :goto_8

    :cond_b
    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v4, v4, p2

    invoke-virtual {v4, v0, v3}, Lcom/dchoc/hud/HUDTarget;->setValues(II)V

    goto/16 :goto_9

    :cond_c
    iget-object v4, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v4, v4, p2

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v0

    add-int/2addr v0, v5

    add-int/lit8 v0, v0, -0x5

    iget-object v5, p0, Lcom/dchoc/windows/WindowMission;->mTargetObjective:[Lcom/dchoc/hud/HUDTarget;

    aget-object v5, v5, p2

    invoke-virtual {v5}, Lcom/dchoc/hud/HUDTarget;->getWidth()I

    move-result v5

    sub-int/2addr v0, v5

    invoke-virtual {v4, v0, v3}, Lcom/dchoc/hud/HUDTarget;->setPosition(II)V

    goto/16 :goto_a

    :cond_d
    iget-object v3, p0, Lcom/dchoc/windows/WindowMission;->mTextObjectiveDescription:[Lcom/dchoc/hud/HUDAutoTextField;

    aget-object v3, v3, p2

    invoke-virtual {v3, v0}, Lcom/dchoc/hud/HUDAutoTextField;->setWidth(I)V

    goto :goto_b
.end method
