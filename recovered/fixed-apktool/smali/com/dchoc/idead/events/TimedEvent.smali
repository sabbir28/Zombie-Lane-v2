.class public Lcom/dchoc/idead/events/TimedEvent;
.super Ljava/lang/Object;


# static fields
.field public static final EVENT_FIND_NEW_MISSIONS:I = 0x9a1

.field public static final EVENT_INVALID:I = -0x1

.field public static final EVENT_OPEN_CENTER_CAMERA:I = 0xb4e

.field public static final EVENT_OPEN_CONNECTIVITY_REMINDER:I = 0xb40

.field public static final EVENT_OPEN_CRAFTING_ADVICE:I = 0xb43

.field public static final EVENT_OPEN_ITEM_RECEIVED:I = 0x9a6

.field public static final EVENT_OPEN_NPC_TEXTBOX:I = 0x8f6

.field public static final EVENT_OPEN_OUT_OF_ENERGY:I = 0x9a5

.field public static final EVENT_OPEN_OUT_OF_ENERGY_WITH_BAR:I = 0xb41

.field public static final EVENT_OPEN_SCROLL_ZOOM:I = 0xb42

.field public static final EVENT_OPEN_SETTINGS:I = 0x9a7

.field public static final EVENT_OPEN_SPEECH_BUBBLE:I = 0xaae

.field public static final EVENT_OPEN_TIMED_MISSION_CONFIRMATION:I = 0x909

.field public static final EVENT_SHOW_ACHIEVEMENT_COMPLETION:I = 0x9a4

.field public static final EVENT_SHOW_DAILY_REWARD:I = 0x2e

.field public static final EVENT_SHOW_LEVEL_UP:I = 0x2d

.field public static final EVENT_SHOW_LIFE_STRIP:I = 0x9a8

.field public static final EVENT_SHOW_MISSION_COMPLETION:I = 0x9a2

.field public static final EVENT_SHOW_MISSION_EXPIRED:I = 0x90a

.field public static final EVENT_UNLOCK_AVATAR_DOG:I = 0x9aa

.field public static final EVENT_UNLOCK_AVATAR_SPOUSE:I = 0x9a9


# instance fields
.field private mAchievement:Lcom/dchoc/idead/missions/Achievement;

.field private mActive:Z

.field private mDelay:I

.field private mElapsedTime:I

.field private mExecuted:Z

.field private mMission:Lcom/dchoc/idead/missions/Mission;

.field private mParameters:[I

.field private mType:I


# direct methods
.method public constructor <init>(II[I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0, p1, p2, p3}, Lcom/dchoc/idead/events/TimedEvent;->init(II[I)V

    return-void
.end method

.method public constructor <init>(II[ILcom/dchoc/idead/missions/Mission;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p4, p0, Lcom/dchoc/idead/events/TimedEvent;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-direct {p0, p1, p2, p3}, Lcom/dchoc/idead/events/TimedEvent;->init(II[I)V

    return-void
.end method

.method private init(II[I)V
    .locals 1

    const/4 v0, 0x0

    iput p1, p0, Lcom/dchoc/idead/events/TimedEvent;->mDelay:I

    iput p2, p0, Lcom/dchoc/idead/events/TimedEvent;->mType:I

    iput-object p3, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    iput-boolean v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mActive:Z

    iput-boolean v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mExecuted:Z

    iput v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mElapsedTime:I

    return-void
.end method


# virtual methods
.method protected execute()V
    .locals 8

    const/4 v2, 0x6

    const/4 v7, 0x4

    const/4 v4, 0x2

    const/4 v6, 0x1

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mType:I

    sparse-switch v0, :sswitch_data_0

    :goto_0
    return-void

    :sswitch_0
    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->setUpdateNewMissions()V

    :cond_0
    :goto_1
    :sswitch_1
    iput-boolean v6, p0, Lcom/dchoc/idead/events/TimedEvent;->mExecuted:Z

    goto :goto_0

    :sswitch_2
    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowMissionComplete;

    const/16 v1, 0x1e

    invoke-static {v1}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v1

    check-cast v1, Lcom/dchoc/windows/WindowMissionComplete;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowMissionComplete;->isClosed()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/events/TimedEvent;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowMissionComplete;->setMission(Lcom/dchoc/idead/missions/Mission;)V

    invoke-static {v4}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mMission:Lcom/dchoc/idead/missions/Mission;

    invoke-virtual {v1, v0}, Lcom/dchoc/windows/WindowMissionComplete;->setMission(Lcom/dchoc/idead/missions/Mission;)V

    const/16 v0, 0x1e

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_1

    :sswitch_3
    const/16 v0, 0x11

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowAchievementAward;

    iget-object v1, p0, Lcom/dchoc/idead/events/TimedEvent;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowAchievementAward;->setOptions(Lcom/dchoc/idead/missions/Achievement;)V

    const/16 v0, 0x11

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_1

    :sswitch_4
    iget-object v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v0, v0, v6

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v2, v1

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mMission:Lcom/dchoc/idead/missions/Mission;

    const/4 v3, -0x1

    const/4 v4, -0x1

    invoke-static {v0, v1, v2, v3, v4}, Lcom/dchoc/hud/WindowManager;->openNPCMonolog(Ljava/lang/String;ILcom/dchoc/idead/missions/Mission;II)V

    goto :goto_1

    :sswitch_5
    const/16 v0, 0xd

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowTimedMission;

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mMission:Lcom/dchoc/idead/missions/Mission;

    iget v3, p0, Lcom/dchoc/idead/events/TimedEvent;->mType:I

    const/16 v4, 0x90a

    if-ne v3, v4, :cond_2

    move v1, v6

    :cond_2
    invoke-virtual {v0, v2, v1}, Lcom/dchoc/windows/WindowTimedMission;->setMission(Lcom/dchoc/idead/missions/Mission;Z)V

    const/16 v0, 0xd

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_1

    :sswitch_6
    const/16 v0, 0xe

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowNewItem;

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    array-length v2, v2

    if-ne v2, v4, :cond_3

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v2, v1

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v2, v2, v6

    invoke-static {v1, v2}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowNewItem;->setItem(Lcom/dchoc/idead/items/Item;)V

    :goto_2
    const/16 v0, 0xe

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_1

    :cond_3
    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v2, v1

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowNewItem;->setItem(Lcom/dchoc/idead/items/Item;)V

    goto :goto_2

    :sswitch_7
    const/4 v0, 0x5

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto/16 :goto_1

    :sswitch_8
    const/16 v0, 0x10

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowLifestrip;

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    array-length v2, v2

    const/4 v3, 0x5

    if-ne v2, v3, :cond_4

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v2, v1

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v2, v2, v6

    iget-object v3, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v3, v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    iget-object v5, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v5, v5, v7

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/windows/WindowLifestrip;->setOptions(IIIII)V

    :goto_3
    const/16 v0, 0x10

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_1

    :cond_4
    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v2, v1

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v2, v2, v6

    iget-object v3, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v3, v3, v4

    iget-object v4, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/dchoc/windows/WindowLifestrip;->setOptions(IIII)V

    goto :goto_3

    :sswitch_9
    const/16 v0, 0x29

    invoke-static {v0, v6}, Lcom/dchoc/idead/player/PlayerProfile;->addAvatar(IZ)V

    goto/16 :goto_1

    :sswitch_a
    const/16 v0, 0x2b

    invoke-static {v0, v6}, Lcom/dchoc/idead/player/PlayerProfile;->addAvatar(IZ)V

    goto/16 :goto_1

    :sswitch_b
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {v7}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowDailyBonus;

    iget-object v2, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v2, v1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowDailyBonus;->setProgress(I)V

    invoke-static {v7}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto/16 :goto_1

    :sswitch_c
    iget-object v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v0, v0, v1

    add-int/lit8 v1, v0, 0x1

    invoke-static {v1}, Lcom/dchoc/windows/WindowLevelUpUpgrade;->isUpgrade(I)Z

    move-result v0

    if-eqz v0, :cond_5

    const/4 v0, 0x7

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowLevelUpUpgrade;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowLevelUpUpgrade;->init(I)V

    const/4 v0, 0x7

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    :goto_4
    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->setUpdateNewMissions()V

    goto/16 :goto_1

    :cond_5
    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowLevelUp;

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowLevelUp;->init(I)V

    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    goto :goto_4

    :sswitch_d
    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getPlayer()Lcom/dchoc/idead/characters/PlayerCharacter;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v1, v3, v1

    iget-object v3, p0, Lcom/dchoc/idead/events/TimedEvent;->mParameters:[I

    aget v3, v3, v6

    invoke-virtual {v0, v2, v1, v3}, Lcom/dchoc/hud/HUDGame;->showSpeechBubble(Lcom/dchoc/idead/isometric/IsometricObject;II)V

    goto/16 :goto_1

    :sswitch_e
    const/4 v0, 0x7

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto/16 :goto_1

    :sswitch_f
    const/16 v0, 0x8

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto/16 :goto_1

    :sswitch_10
    invoke-static {v2}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto/16 :goto_1

    :sswitch_11
    const/16 v0, 0xa

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto/16 :goto_1

    :sswitch_12
    const/16 v0, 0x9

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto/16 :goto_1

    :sswitch_data_0
    .sparse-switch
        0x2d -> :sswitch_c
        0x2e -> :sswitch_b
        0x8f6 -> :sswitch_4
        0x909 -> :sswitch_5
        0x90a -> :sswitch_5
        0x9a1 -> :sswitch_0
        0x9a2 -> :sswitch_2
        0x9a4 -> :sswitch_3
        0x9a5 -> :sswitch_7
        0x9a6 -> :sswitch_6
        0x9a7 -> :sswitch_1
        0x9a8 -> :sswitch_8
        0x9a9 -> :sswitch_9
        0x9aa -> :sswitch_a
        0xaae -> :sswitch_d
        0xb40 -> :sswitch_e
        0xb41 -> :sswitch_f
        0xb42 -> :sswitch_10
        0xb43 -> :sswitch_11
        0xb4e -> :sswitch_12
    .end sparse-switch
.end method

.method public getDelay()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mDelay:I

    return v0
.end method

.method public getTimeLeft()I
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mDelay:I

    iget v1, p0, Lcom/dchoc/idead/events/TimedEvent;->mElapsedTime:I

    sub-int/2addr v0, v1

    return v0
.end method

.method public isActive()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mActive:Z

    return v0
.end method

.method public isExecuted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mExecuted:Z

    return v0
.end method

.method public logicUpdate(I)I
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mActive:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mElapsedTime:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mElapsedTime:I

    iget-boolean v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mExecuted:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/events/TimedEvent;->mElapsedTime:I

    iget v1, p0, Lcom/dchoc/idead/events/TimedEvent;->mDelay:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x2

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setAchievement(Lcom/dchoc/idead/missions/Achievement;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/events/TimedEvent;->mAchievement:Lcom/dchoc/idead/missions/Achievement;

    return-void
.end method

.method public setActive(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/events/TimedEvent;->mActive:Z

    return-void
.end method
