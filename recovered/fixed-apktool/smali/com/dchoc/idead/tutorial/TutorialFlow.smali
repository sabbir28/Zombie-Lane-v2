.class public Lcom/dchoc/idead/tutorial/TutorialFlow;
.super Ljava/lang/Object;


# static fields
.field public static final ARROW_ANIMATIONS_IDS:[I

.field public static final ARROW_COLLECTABLES:I = 0x2

.field public static final ARROW_NPC:I = 0x3

.field public static final ARROW_OBJECT:I = 0x1

.field public static final ARROW_ZOMBIE:I = 0x0

.field public static final STATE_COMPLETED:I = 0x7

.field public static final STATE_GET_COLLECTIBLES:I = 0x3

.field public static final STATE_GET_COMBO:I = 0x4

.field public static final STATE_GET_WEAPON:I = 0x5

.field public static final STATE_GIVE_WEAPON:I = 0x6

.field public static final STATE_INVALID:I = -0x1

.field public static final STATE_KILL_ZOMBIES:I = 0x2

.field public static final STATE_PICK_SHOVEL:I = 0x1

.field public static final STATE_TALK_TO_ROB:I

.field public static final TUTORIAL_STEPS:[Ljava/lang/String;

.field private static smArrowAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

.field private static smEvent:Lcom/dchoc/idead/tracking/TutorialTrackingEvent;

.field private static smLastMission:Lcom/dchoc/idead/missions/Mission;

.field private static smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private static smScene:Lcom/dchoc/idead/isometric/IsometricScene;

.field private static smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

.field private static smState:I

.field private static smTutorialFlagCenterCamera:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x4

    const/4 v3, 0x1

    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Talk_to_rob"

    aput-object v2, v0, v1

    const-string v1, "Pick_Shovel"

    aput-object v1, v0, v3

    const/4 v1, 0x2

    const-string v2, "Kill_Zombies"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "Get_Collectibles"

    aput-object v2, v0, v1

    const-string v1, "Get_Combo"

    aput-object v1, v0, v4

    const/4 v1, 0x5

    const-string v2, "Get_Weapon"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Give_Weapon"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Tutorial_Completed"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->TUTORIAL_STEPS:[Ljava/lang/String;

    new-array v0, v4, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->ARROW_ANIMATIONS_IDS:[I

    sput v3, Lcom/dchoc/idead/tutorial/TutorialFlow;->smTutorialFlagCenterCamera:I

    return-void

    :array_0
    .array-data 4
        0x11f86
        0x11f8e
        0x11f96
        0x11f92
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static changeState(I)V
    .locals 12

    const/4 v11, -0x1

    const/4 v4, 0x3

    const/4 v5, 0x0

    const/4 v9, 0x2

    const/4 v2, 0x0

    packed-switch p0, :pswitch_data_0

    move-object v0, v5

    move-object v1, v5

    move-object v6, v5

    :goto_0
    if-eqz v1, :cond_0

    sget-object v3, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v4

    invoke-virtual {v3, v1, v4}, Lcom/dchoc/idead/isometric/IsometricScene;->centerToTile(Lcom/dchoc/idead/isometric/IsometricTile;F)V

    :cond_0
    if-eqz v0, :cond_1

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    :cond_1
    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0, p0}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v7

    if-eqz v6, :cond_3

    if-eqz v7, :cond_3

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenX()F

    move-result v0

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v1

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v8, v0

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenY()F

    move-result v0

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v1

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v1, v0

    const/4 v0, 0x6

    if-ne p0, v0, :cond_6

    const/16 v0, 0xb3a

    move v4, v0

    :goto_1
    const/16 v0, 0x64

    const/16 v3, 0x32

    if-ne p0, v9, :cond_7

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    :cond_2
    :goto_2
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v9

    const/16 v10, 0x1e0

    if-gt v9, v10, :cond_8

    move v0, v2

    :goto_3
    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getX()I

    move-result v3

    add-int/2addr v3, v8

    sub-int v2, v3, v2

    invoke-virtual {v7}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v3

    add-int/2addr v1, v3

    sub-int v0, v1, v0

    invoke-static {v6, v4, v5, v2, v0}, Lcom/dchoc/hud/WindowManager;->openNPCMonolog(Ljava/lang/String;ILcom/dchoc/idead/missions/Mission;II)V

    :cond_3
    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    if-eq v0, v11, :cond_4

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smEvent:Lcom/dchoc/idead/tracking/TutorialTrackingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->trackCompleted()V

    :cond_4
    if-eq p0, v11, :cond_5

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smEvent:Lcom/dchoc/idead/tracking/TutorialTrackingEvent;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->setStep(I)V

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smEvent:Lcom/dchoc/idead/tracking/TutorialTrackingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->trackStarted()V

    :cond_5
    sput p0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    return-void

    :pswitch_0
    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v1, 0x34b

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/isometric/IsometricObject;->setAlerted(Z)V

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v1, 0x348

    invoke-virtual {v0, v9, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v1, 0x349

    invoke-virtual {v0, v9, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v1, 0x34a

    invoke-virtual {v0, v9, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/characters/ZombieCharacter;

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getX()F

    move-result v1

    sget-object v3, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v3}, Lcom/dchoc/idead/isometric/IsometricObject;->getY()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/idead/characters/ZombieCharacter;->turnTo(FF)V

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v1, 0x1c

    const/16 v3, 0x18

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v1

    invoke-virtual {v1, v2}, Lcom/dchoc/hud/HUDMissions;->setVisible(Z)V

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    const-string v1, "Tutorial Started"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    const-string v1, "Tutorial Step Talk To Rob"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Started"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Step Talk To Rob"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v1, v0

    move-object v6, v5

    move-object v0, v5

    goto/16 :goto_0

    :pswitch_1
    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/isometric/IsometricObject;->setAlerted(Z)V

    const/16 v0, 0x4da

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v3, 0x346

    invoke-virtual {v0, v4, v3}, Lcom/dchoc/idead/isometric/IsometricScene;->findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    const-string v3, "Tutorial Step Pick Shovel"

    invoke-static {v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v6, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v4, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v4, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v6, "Tutorial"

    const-string v7, "Tutorial Step Pick Shovel"

    invoke-virtual {v4, v6, v7, v3}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v6, v1

    move-object v1, v5

    goto/16 :goto_0

    :pswitch_2
    const/16 v0, 0x4db

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v1, 0x34b

    invoke-virtual {v0, v4, v1}, Lcom/dchoc/idead/isometric/IsometricScene;->findObject(II)Lcom/dchoc/idead/isometric/IsometricObject;

    move-result-object v0

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/16 v4, 0x1d

    const/16 v6, 0x18

    invoke-virtual {v1, v4, v6}, Lcom/dchoc/idead/isometric/IsometricScene;->getTile(II)Lcom/dchoc/idead/isometric/IsometricTile;

    move-result-object v1

    const-string v4, "Tutorial Step Kill Zombies"

    invoke-static {v4}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v6, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v7, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v7}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v6, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v7, "Tutorial"

    const-string v8, "Tutorial Step Kill Zombies"

    invoke-virtual {v6, v7, v8, v4}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v6, v3

    goto/16 :goto_0

    :pswitch_3
    const/16 v0, 0x4dc

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tutorial Step Get Collectibles"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Step Get Collectibles"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v1, v5

    move-object v6, v0

    move-object v0, v5

    goto/16 :goto_0

    :pswitch_4
    const/16 v0, 0xa

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tutorial Step Get Combo"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Step Get Combo"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v1, v5

    move-object v6, v0

    move-object v0, v5

    goto/16 :goto_0

    :pswitch_5
    const/16 v0, 0x4dd

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tutorial Step Get Weapon"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Step Get Weapon"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v1, v5

    move-object v6, v0

    move-object v0, v5

    goto/16 :goto_0

    :pswitch_6
    const/16 v0, 0x5b2

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Tutorial Step Give Weapon"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    const-string v1, "Tutorial Completed"

    invoke-static {v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Step Give Weapon"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Tutorial"

    const-string v6, "Tutorial Completed"

    invoke-virtual {v3, v4, v6, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v1, v5

    move-object v6, v0

    move-object v0, v5

    goto/16 :goto_0

    :cond_6
    const/16 v0, 0x327

    move v4, v0

    goto/16 :goto_1

    :cond_7
    const/4 v9, 0x1

    if-ne p0, v9, :cond_2

    const/16 v0, -0x64

    goto/16 :goto_2

    :cond_8
    move v2, v0

    move v0, v3

    goto/16 :goto_3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
        :pswitch_6
    .end packed-switch
.end method

.method public static drawArrow(III)V
    .locals 2

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smArrowAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p2

    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->getTimer()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->setElapsedTime(I)V

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smArrowAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

    aget-object v0, v0, p2

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    return-void
.end method

.method public static drawSpotlight()V
    .locals 3

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenX()F

    move-result v0

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/Camera;->getX()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v1

    mul-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int v0, v0

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricObject;->getScreenY()F

    move-result v1

    sget-object v2, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getCamera()Lcom/dchoc/idead/isometric/Camera;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/Camera;->getY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getInitialZoom()F

    move-result v2

    mul-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-int v1, v1

    sget-object v2, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v2, v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    :cond_0
    return-void
.end method

.method public static getState()I
    .locals 1

    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    return v0
.end method

.method public static getTutorialFlagCenterCamera()I
    .locals 1

    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smTutorialFlagCenterCamera:I

    return v0
.end method

.method public static init(Lcom/dchoc/idead/isometric/IsometricScene;)V
    .locals 2

    const/4 v1, 0x0

    sput-object p0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    sput-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightObject:Lcom/dchoc/idead/isometric/IsometricObject;

    sput-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->smRobObject:Lcom/dchoc/idead/isometric/IsometricObject;

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smLastMission:Lcom/dchoc/idead/missions/Mission;

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->ARROW_ANIMATIONS_IDS:[I

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared([I)[Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smArrowAnimation:[Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10be2

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smSpotlightAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smEvent:Lcom/dchoc/idead/tracking/TutorialTrackingEvent;

    return-void
.end method

.method public static isCenterCameraActive()Z
    .locals 4

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    const/16 v2, 0x97a

    invoke-static {v2}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getTouchIdleTimer()I

    move-result v2

    const/16 v3, 0x7d0

    if-lt v2, v3, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getOutsideViewpointTimer()I

    move-result v1

    const/16 v2, 0x1388

    if-lt v1, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v1

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static isCollectingRewards()Z
    .locals 2

    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isCompleted()Z
    .locals 1

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smLastMission:Lcom/dchoc/idead/missions/Mission;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smLastMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isLastMissionCompleted()Z
    .locals 1

    sget-object v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smLastMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    return v0
.end method

.method public static logicUpdate(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static setTutorialFlagCenterCamera(I)V
    .locals 0

    sput p0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smTutorialFlagCenterCamera:I

    return-void
.end method

.method public static tutorialMissionActivated(Lcom/dchoc/idead/missions/Mission;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    const/16 v1, 0x8ef

    if-ne v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    const/16 v1, 0x8f1

    if-ne v0, v1, :cond_2

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x5

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    goto :goto_0
.end method

.method public static tutorialMissionCompleted(Lcom/dchoc/idead/missions/Mission;)V
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    const/16 v1, 0x8f1

    if-ne v0, v1, :cond_1

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    if-ne v0, v2, :cond_0

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getMissions()Lcom/dchoc/hud/HUDMissions;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/dchoc/hud/HUDMissions;->setVisible(Z)V

    goto :goto_0
.end method

.method public static tutorialObjectiveCompleted(Lcom/dchoc/idead/missions/MissionObjective;)V
    .locals 3

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v0

    const/16 v1, 0x9b1

    if-ne v0, v1, :cond_0

    sget v0, Lcom/dchoc/idead/tutorial/TutorialFlow;->smState:I

    if-eq v0, v2, :cond_0

    invoke-static {v2}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    :cond_0
    return-void
.end method
