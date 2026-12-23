.class public Lcom/dchoc/idead/objects/LootReward;
.super Ljava/lang/Object;


# static fields
.field private static final LOOT_SOUNDS:[I

.field public static final TYPES_COUNT:I = 0x7

.field public static final TYPE_COINS:I = 0x0

.field public static final TYPE_ENERGY:I = 0x4

.field public static final TYPE_FOOD:I = 0x2

.field public static final TYPE_GIFT:I = 0x5

.field public static final TYPE_INVALID:I = -0x1

.field public static final TYPE_ITEM:I = 0x6

.field public static final TYPE_STONE:I = 0x1

.field public static final TYPE_XP:I = 0x3


# instance fields
.field private mAmount:I

.field private mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field mBaseX:F

.field mBaseY:F

.field private mBounceY:F

.field private mCollected:Z

.field private mElapsedTime:I

.field protected mHighlighted:Z

.field private mItem:Lcom/dchoc/idead/items/CollectibleItem;

.field private mOffsetX:F

.field private mOffsetY:F

.field private mPosition:Lcom/dchoc/math/Vec2;

.field private mRewardAdded:Z

.field private mScene:Lcom/dchoc/idead/isometric/IsometricScene;

.field private mType:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x7

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/objects/LootReward;->LOOT_SOUNDS:[I

    return-void

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x7f04001d
        0x7f04001d
    .end array-data
.end method

.method public constructor <init>(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    new-instance v0, Lcom/dchoc/math/Vec2;

    invoke-direct {v0}, Lcom/dchoc/math/Vec2;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mHighlighted:Z

    return-void
.end method


# virtual methods
.method public addReward()V
    .locals 10

    const/16 v9, 0x1d

    const/4 v1, 0x0

    const/4 v8, 0x1

    const/16 v7, 0x9b0

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mRewardAdded:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/16 v0, 0x50

    invoke-static {v7, v0, v8}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mType:I

    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_1
    :pswitch_0
    iput-boolean v8, p0, Lcom/dchoc/idead/objects/LootReward;->mRewardAdded:Z

    goto :goto_0

    :pswitch_1
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addCoins(I)V

    const/16 v0, 0x9

    iget v1, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v7, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto :goto_1

    :pswitch_2
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addXp(I)V

    goto :goto_1

    :pswitch_3
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addFood(I)V

    const/16 v0, 0xd

    iget v1, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v7, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto :goto_1

    :pswitch_4
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addStone(I)V

    const/16 v0, 0xb

    iget v1, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v7, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto :goto_1

    :pswitch_5
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v0, v8}, Lcom/dchoc/idead/player/PlayerProfile;->addEnergy(IZ)V

    goto :goto_1

    :pswitch_6
    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CollectibleItem;->getType()I

    move-result v0

    const/16 v2, 0x2f

    if-ne v0, v2, :cond_4

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getCollectionByCollectible(Lcom/dchoc/idead/items/CollectibleItem;)Lcom/dchoc/idead/items/Collection;

    move-result-object v3

    if-eqz v3, :cond_5

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->numberOfCompletedCollections(Lcom/dchoc/idead/items/Collection;)I

    move-result v0

    :goto_2
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v4

    iget-object v5, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    iget v6, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-virtual {v4, v5, v6}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    iget-object v4, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v4}, Lcom/dchoc/idead/items/CollectibleItem;->getID()I

    move-result v4

    iget v5, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v7, v4, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-virtual {v2}, Lcom/dchoc/idead/items/CollectibleItem;->getSubType()I

    move-result v2

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v7, v2, v4}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    if-eqz v3, :cond_2

    invoke-static {v3}, Lcom/dchoc/idead/items/ItemManager;->numberOfCompletedCollections(Lcom/dchoc/idead/items/Collection;)I

    move-result v1

    :cond_2
    if-eqz v3, :cond_1

    if-le v1, v0, :cond_3

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowTradeCollection;

    invoke-virtual {v0, v3}, Lcom/dchoc/windows/WindowTradeCollection;->setCollection(Lcom/dchoc/idead/items/Collection;)V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_1

    :cond_3
    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getCollectionBar()Lcom/dchoc/hud/HUDCollectionBar;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDCollectionBar;->newCollectiblePickedUp(Lcom/dchoc/idead/items/CollectibleItem;)V

    goto/16 :goto_1

    :cond_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    iget v2, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/CollectibleItem;->getID()I

    move-result v0

    iget v1, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    invoke-static {v7, v0, v1}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    goto/16 :goto_1

    :cond_5
    move v0, v1

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_5
        :pswitch_0
        :pswitch_6
    .end packed-switch
.end method

.method public doDraw(Lcom/dchoc/idead/isometric/Camera;)V
    .locals 7

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    const/16 v1, 0x2ee

    if-lt v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScreenScaleX()F

    move-result v0

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getScreenScaleY()F

    move-result v1

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getInitialZoom()F

    move-result v2

    iget-object v3, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getInitialZoom()F

    move-result v3

    invoke-static {v2, v3}, Lcom/dchoc/opengl/OGL;->setScreenScale(FF)V

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v2}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v2

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v3

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v3}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v3

    invoke-virtual {p1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v4

    sub-float/2addr v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v4}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v4

    mul-float/2addr v3, v4

    iget-boolean v4, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-eqz v4, :cond_1

    const/high16 v4, 0x3f800000    # 1.0f

    iget v5, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    int-to-float v5, v5

    const v6, 0x443b8000    # 750.0f

    div-float/2addr v5, v6

    sub-float/2addr v4, v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    invoke-static {v4, v4}, Lcom/dchoc/opengl/OGL;->setScale(FF)V

    :cond_1
    iget-object v4, p0, Lcom/dchoc/idead/objects/LootReward;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v4, :cond_3

    iget-boolean v4, p0, Lcom/dchoc/idead/objects/LootReward;->mHighlighted:Z

    if-eqz v4, :cond_2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const v4, -0x449f9fa0

    invoke-static {v4}, Lcom/dchoc/opengl/OGL;->setColorModification(I)V

    :cond_2
    iget-object v4, p0, Lcom/dchoc/idead/objects/LootReward;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v4, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(FF)V

    iget-boolean v4, p0, Lcom/dchoc/idead/objects/LootReward;->mHighlighted:Z

    if-eqz v4, :cond_3

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v4

    if-nez v4, :cond_4

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCollectingRewards()Z

    move-result v4

    if-eqz v4, :cond_4

    float-to-int v2, v2

    float-to-int v3, v3

    const/4 v4, 0x2

    invoke-static {v2, v3, v4}, Lcom/dchoc/idead/tutorial/TutorialFlow;->drawArrow(III)V

    :cond_4
    iget-boolean v2, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-eqz v2, :cond_5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_5
    invoke-static {v0, v1}, Lcom/dchoc/opengl/OGL;->setScreenScale(FF)V

    goto/16 :goto_0
.end method

.method public getAmount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    return v0
.end method

.method public getAnimation()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getItem()Lcom/dchoc/idead/items/Item;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    return-object v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mType:I

    return v0
.end method

.method public getX()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    return v0
.end method

.method public getY()F
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    return v0
.end method

.method public init(FFLcom/dchoc/math/Rect2;Lcom/dchoc/spriteobject/SpriteObject;IILcom/dchoc/idead/items/CollectibleItem;)V
    .locals 3

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/math/Vec2;->set(FF)V

    iput p1, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseX:F

    iput p2, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseY:F

    iput-object p4, p0, Lcom/dchoc/idead/objects/LootReward;->mAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    iput p5, p0, Lcom/dchoc/idead/objects/LootReward;->mType:I

    iput p6, p0, Lcom/dchoc/idead/objects/LootReward;->mAmount:I

    iput-object p7, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    iput-boolean v1, p0, Lcom/dchoc/idead/objects/LootReward;->mRewardAdded:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    const/16 v0, 0x2bc

    const/16 v1, 0x3e8

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomInt(II)I

    move-result v0

    neg-int v0, v0

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    invoke-virtual {p3}, Lcom/dchoc/math/Rect2;->getX()F

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomFloat()F

    move-result v1

    invoke-virtual {p3}, Lcom/dchoc/math/Rect2;->getWidth()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetX:F

    invoke-virtual {p3}, Lcom/dchoc/math/Rect2;->getY()F

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomFloat()F

    move-result v1

    invoke-virtual {p3}, Lcom/dchoc/math/Rect2;->getHeight()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetY:F

    const/high16 v0, 0x42960000    # 75.0f

    const/high16 v1, 0x43160000    # 150.0f

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/ToolkitHelpers;->getRandomFloat(FF)F

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mBounceY:F

    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mType:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootReward;->addReward()V

    :cond_0
    return-void
.end method

.method public isCollected()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    return v0
.end method

.method public isRewardAdded()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mRewardAdded:Z

    return v0
.end method

.method public logicUpdate(I)I
    .locals 7

    const/4 v0, 0x1

    const/high16 v1, 0x3f800000    # 1.0f

    iget v2, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    add-int/2addr v2, p1

    iput v2, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    iget-boolean v2, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-eqz v2, :cond_1

    iget v2, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    const/16 v3, 0x2ee

    if-lt v2, v3, :cond_1

    iget-boolean v1, p0, Lcom/dchoc/idead/objects/LootReward;->mRewardAdded:Z

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootReward;->addReward()V

    :cond_0
    sget-object v1, Lcom/dchoc/idead/objects/LootReward;->LOOT_SOUNDS:[I

    iget v2, p0, Lcom/dchoc/idead/objects/LootReward;->mType:I

    aget v1, v1, v2

    invoke-static {v1}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    :goto_0
    return v0

    :cond_1
    iget v2, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    const/16 v3, 0x2710

    if-lt v2, v3, :cond_2

    iget-boolean v2, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-nez v2, :cond_2

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0, v0, v0}, Lcom/dchoc/idead/objects/LootReward;->setCollected(ZZ)V

    :cond_2
    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootReward;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getScale()F

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v3

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetX:F

    div-float v5, v1, v2

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseX:F

    sub-float/2addr v3, v4

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v0

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetY:F

    div-float/2addr v1, v2

    mul-float/2addr v1, v4

    add-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseY:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    int-to-float v1, v1

    const v2, 0x443b8000    # 750.0f

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseX:F

    mul-float/2addr v3, v1

    add-float/2addr v3, v4

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseY:F

    mul-float/2addr v0, v1

    add-float/2addr v0, v4

    invoke-virtual {v2, v3, v0}, Lcom/dchoc/math/Vec2;->set(FF)V

    :goto_1
    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    if-ltz v0, :cond_4

    move v0, v1

    :goto_2
    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v0

    float-to-double v3, v2

    div-float/2addr v2, v1

    float-to-double v5, v2

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    sub-double v2, v3, v5

    double-to-float v2, v2

    mul-float v3, v2, v2

    sub-float/2addr v3, v2

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mBounceY:F

    mul-float/2addr v3, v4

    add-float/2addr v1, v2

    div-float v1, v3, v1

    iget-object v2, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    iget v3, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseX:F

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetX:F

    mul-float/2addr v4, v0

    add-float/2addr v3, v4

    iget v4, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseY:F

    iget v5, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetY:F

    mul-float/2addr v0, v5

    add-float/2addr v0, v4

    add-float/2addr v0, v1

    invoke-virtual {v2, v3, v0}, Lcom/dchoc/math/Vec2;->set(FF)V

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    int-to-float v0, v0

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    sub-float v0, v1, v0

    goto :goto_2
.end method

.method public setCollected(ZZ)V
    .locals 4

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mCollected:Z

    if-eqz v0, :cond_2

    const/16 v0, 0x2710

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getX()F

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseX:F

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mPosition:Lcom/dchoc/math/Vec2;

    invoke-virtual {v0}, Lcom/dchoc/math/Vec2;->getY()F

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mBaseY:F

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    int-to-float v1, v0

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/idead/objects/LootReward;->mType:I

    packed-switch v3, :pswitch_data_0

    :goto_0
    :pswitch_0
    if-nez p2, :cond_0

    :cond_0
    iput v1, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetX:F

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mOffsetY:F

    if-nez p2, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/idead/objects/LootReward;->mRewardAdded:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/objects/LootReward;->mItem:Lcom/dchoc/idead/items/CollectibleItem;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/objects/LootReward;->addReward()V

    :cond_1
    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/objects/LootReward;->mElapsedTime:I

    :cond_2
    return-void

    :pswitch_1
    invoke-virtual {v2}, Lcom/dchoc/hud/HUDGame;->getXPProgressbar()Lcom/dchoc/hud/HUDProgressbarExperience;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDProgressbarExperience;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDProgressbarExperience;->getY()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :pswitch_2
    invoke-virtual {v2}, Lcom/dchoc/hud/HUDGame;->getCoinsCounter()Lcom/dchoc/hud/HUDCounter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCounter;->getDestinationPositionForLootX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCounter;->getDestinationPositionForLootY()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :pswitch_3
    invoke-virtual {v2}, Lcom/dchoc/hud/HUDGame;->getFoodCounter()Lcom/dchoc/hud/HUDCounter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCounter;->getDestinationPositionForLootX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCounter;->getDestinationPositionForLootY()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :pswitch_4
    invoke-virtual {v2}, Lcom/dchoc/hud/HUDGame;->getBricksCounter()Lcom/dchoc/hud/HUDCounter;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCounter;->getDestinationPositionForLootX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDCounter;->getDestinationPositionForLootY()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :pswitch_5
    invoke-virtual {v2}, Lcom/dchoc/hud/HUDGame;->getFoldable()Lcom/dchoc/hud/HUDFoldable;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDFoldable;->isOpened()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDFoldable;->getInventoryButton()Lcom/dchoc/hud/HUDButton;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/hud/HUDFoldable;->getMenuButton()Lcom/dchoc/hud/HUDButton;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->getX()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDButton;->getY()I

    move-result v0

    int-to-float v0, v0

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_4
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method

.method public setHighlighted(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/objects/LootReward;->mHighlighted:Z

    return-void
.end method
