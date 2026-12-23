.class public final Lcom/dchoc/windows/WindowAchievementAward;
.super Lcom/dchoc/windows/Window;


# static fields
.field private static final REWARD_NAMES:[I

.field private static smAchievement:Lcom/dchoc/idead/missions/Achievement;

.field private static smAchievementIcon:Lcom/dchoc/hud/HUDImage;

.field private static smAchievementTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smBackground:Lcom/dchoc/hud/RoundRectangle;

.field private static smButtonOk:Lcom/dchoc/hud/HUDButton;

.field private static smRewardCoins:Lcom/dchoc/hud/HUDImage;

.field private static smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

.field private static smRewardXp:Lcom/dchoc/hud/HUDImage;

.field private static smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smRewardsPlatinum:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smRewardsTitle:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

.field private static smShieldBig:Lcom/dchoc/hud/HUDImage;

.field private static smShieldSmall:Lcom/dchoc/hud/HUDImage;

.field private static smTitle:Lcom/dchoc/hud/HUDAutoTextField;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x4

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->REWARD_NAMES:[I

    return-void

    nop

    :array_0
    .array-data 4
        0xa79
        0xa7a
        0xa7b
        0xa7c
    .end array-data
.end method

.method public constructor <init>()V
    .locals 8

    const/4 v7, 0x0

    const/16 v6, 0x1f

    const/16 v5, 0x1e

    const/4 v4, 0x6

    const/4 v3, 0x1

    invoke-direct {p0}, Lcom/dchoc/windows/Window;-><init>()V

    const v0, 0x1390a

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x13b76

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {p0}, Lcom/dchoc/windows/WindowAchievementAward;->initCollisions()V

    new-instance v0, Lcom/dchoc/hud/RoundRectangle;

    invoke-direct {v0, v7}, Lcom/dchoc/hud/RoundRectangle;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smBackground:Lcom/dchoc/hud/RoundRectangle;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smBackground:Lcom/dchoc/hud/RoundRectangle;

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/RoundRectangle;->setSizes(Lcom/dchoc/spriteobject/CollisionBox;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {p0, v3}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0xa72

    const/4 v2, 0x5

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x14

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setSplitUsingWidth(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x15

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x16

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsTitle:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x70

    const/4 v2, 0x4

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x29

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v1, 0x2a

    invoke-virtual {p0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDAutoTextField;-><init>(Lcom/dchoc/spriteobject/CollisionBox;)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsPlatinum:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v0, Lcom/dchoc/hud/HUDButton;

    const v1, 0xcb20

    const/16 v2, 0xa

    invoke-virtual {p0, v2}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    const/4 v3, 0x3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/hud/HUDButton;-><init>(ILcom/dchoc/spriteobject/CollisionBox;I)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    const/16 v1, 0x36

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDButton;->setText(I)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13bf9

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldSmall:Lcom/dchoc/hud/HUDImage;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldSmall:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldSmall:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x13bfd

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldBig:Lcom/dchoc/hud/HUDImage;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldBig:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {p0, v4}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldBig:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v7}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x1347e

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardCoins:Lcom/dchoc/hud/HUDImage;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardCoins:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {p0, v5}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    const v1, 0x10bfc

    invoke-direct {v0, v1}, Lcom/dchoc/hud/HUDImage;-><init>(I)V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardXp:Lcom/dchoc/hud/HUDImage;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardXp:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v1

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v1, v2

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    invoke-virtual {p0, v6}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDImage;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    new-instance v0, Lcom/dchoc/hud/HUDImage;

    invoke-direct {v0}, Lcom/dchoc/hud/HUDImage;-><init>()V

    sput-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smBackground:Lcom/dchoc/hud/RoundRectangle;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsTitle:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsPlatinum:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smButtonOk:Lcom/dchoc/hud/HUDButton;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smShieldBig:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smShieldSmall:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardCoins:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    iget-object v0, p0, Lcom/dchoc/windows/WindowAchievementAward;->mObjects:Lcom/dchoc/hud/HUDCollection;

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardXp:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollection;->addObject(Lcom/dchoc/hud/HUDObject;)V

    return-void
.end method


# virtual methods
.method public setOptions(Lcom/dchoc/idead/missions/Achievement;)V
    .locals 10

    const/4 v8, 0x6

    const/16 v9, 0x20

    const/4 v4, 0x3

    const/4 v3, 0x1

    const/4 v2, 0x0

    sput-object p1, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getCurrentObjective()Lcom/dchoc/idead/missions/AchievementObjective;

    move-result-object v5

    const/4 v0, -0x1

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    move v1, v0

    :goto_0
    const/4 v0, -0x1

    if-ne v1, v0, :cond_2

    :cond_0
    :goto_1
    return-void

    :pswitch_0
    move v1, v2

    goto :goto_0

    :pswitch_1
    move v1, v3

    goto :goto_0

    :pswitch_2
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_1

    move v1, v4

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    move v1, v0

    goto :goto_0

    :cond_2
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementTitle:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v6}, Lcom/dchoc/idead/missions/Achievement;->getTitleTextID()I

    move-result v6

    invoke-virtual {v0, v6, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(II)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->REWARD_NAMES:[I

    aget v6, v6, v1

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v0

    const/16 v6, 0x42

    if-ne v0, v6, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldSmall:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldBig:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardCoins:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardXp:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsPlatinum:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    :goto_2
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v6}, Lcom/dchoc/idead/missions/Achievement;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {p0, v8}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v6

    invoke-virtual {p0, v8}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v7

    div-int/lit8 v7, v7, 0x2

    add-int/2addr v6, v7

    invoke-virtual {p0, v8}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v7

    invoke-virtual {p0, v8}, Lcom/dchoc/windows/WindowAchievementAward;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v8

    invoke-virtual {v8}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v8

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v7, v8

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v0

    packed-switch v0, :pswitch_data_1

    :goto_3
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v0

    const/16 v6, 0x42

    if-ne v0, v6, :cond_7

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v5}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v0

    aget-object v0, v0, v2

    aget v0, v0, v2

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/dchoc/hud/HUDImage;->setImage(Lcom/dchoc/spriteobject/SpriteObject;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getSubType()I

    move-result v1

    const/16 v3, 0x844

    if-ne v1, v3, :cond_5

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    iget-object v5, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v3, v5

    sget-object v5, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v5, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sub-int/2addr v3, v5

    iget-object v5, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v2

    sub-int v2, v5, v2

    invoke-virtual {v1, v3, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    iget-object v2, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setClipRectangle(Lcom/dchoc/spriteobject/CollisionBox;)V

    :goto_4
    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsPlatinum:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    goto/16 :goto_1

    :cond_3
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldSmall:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smShieldBig:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardCoins:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardXp:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsPlatinum:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setVisible(Z)V

    goto/16 :goto_2

    :pswitch_3
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v6, 0x82e

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    goto/16 :goto_3

    :pswitch_4
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v6, 0x82f

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    goto/16 :goto_3

    :pswitch_5
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v6, 0x831

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v0, v4}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    goto/16 :goto_3

    :cond_4
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAwardType:Lcom/dchoc/hud/HUDAutoTextField;

    const/16 v6, 0x830

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/hud/HUDAutoTextField;->setText(ILcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievementIcon:Lcom/dchoc/hud/HUDImage;

    const/4 v6, 0x2

    invoke-virtual {v0, v6}, Lcom/dchoc/hud/HUDImage;->setAnimationFrame(I)V

    goto/16 :goto_3

    :cond_5
    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v1

    if-eqz v1, :cond_6

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    iget-object v3, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    iget-object v5, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v3, v5

    sget-object v5, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v5, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v5

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sub-int/2addr v3, v5

    iget-object v5, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v5

    iget-object v6, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v6, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    add-int/2addr v5, v6

    sget-object v6, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v6, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v6

    invoke-virtual {v6}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v6

    sget-object v7, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    invoke-virtual {v7, v2}, Lcom/dchoc/hud/HUDImage;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/2addr v2, v6

    sub-int v2, v5, v2

    invoke-virtual {v1, v3, v2}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    :goto_5
    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDImage;->setClipRectangle(Lcom/dchoc/spriteobject/CollisionBox;)V

    goto/16 :goto_4

    :cond_6
    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardPlatinum:Lcom/dchoc/hud/HUDImage;

    iget-object v2, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v2

    iget-object v3, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    iget-object v5, p0, Lcom/dchoc/windows/WindowAchievementAward;->mCollisions:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v5, v9}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v5

    invoke-virtual {v5}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    add-int/2addr v3, v5

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/hud/HUDImage;->setPosition(II)V

    goto :goto_5

    :cond_7
    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Achievement;->getObjectives()Ljava/util/Vector;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v1

    aget-object v1, v1, v2

    aget v1, v1, v2

    const/16 v5, 0x9

    if-ne v1, v5, :cond_8

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "+ "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v6

    aget-object v6, v6, v2

    aget v6, v6, v3

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x682

    invoke-static {v6}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsCoins:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v1, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    :cond_8
    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v1

    aget-object v1, v1, v3

    aget v1, v1, v2

    const/16 v2, 0x82f

    if-ne v1, v2, :cond_0

    sget-object v1, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "+ "

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getRewards()[[I

    move-result-object v0

    aget-object v0, v0, v3

    aget v0, v0, v3

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v2, 0x683

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/dchoc/hud/HUDAutoTextField;->setText(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/windows/WindowAchievementAward;->smRewardsXp:Lcom/dchoc/hud/HUDAutoTextField;

    invoke-virtual {v0, v3, v3}, Lcom/dchoc/hud/HUDAutoTextField;->setCentered(ZZ)V

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x40
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x40
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method
