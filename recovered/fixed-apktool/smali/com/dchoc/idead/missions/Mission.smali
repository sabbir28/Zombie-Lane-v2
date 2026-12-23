.class public Lcom/dchoc/idead/missions/Mission;
.super Ljava/lang/Object;


# static fields
.field public static final ID_INVALID:I = -0x1

.field public static final INITIAL_OBJECTIVES_CAPACITY:I = 0x3

.field public static final STATE_ACCEPTED:I = 0x2

.field public static final STATE_INACTIVE:I = 0x0

.field public static final STATE_REWARDS_COLLECTED:I = 0x3

.field public static final STATE_WAITING_TO_BE_ACCEPTED:I = 0x1

.field public static final TYPE_COMING_MISSION:I = 0xbc0

.field public static final TYPE_HIDDEN_MISSION:I = 0x8ee

.field public static final TYPE_INVALID:I = -0x1

.field public static final TYPE_MISSION:I = 0x8f4

.field public static final TYPE_TIP:I = 0x95f

.field public static final TYPE_TUTORIAL:I = 0x8f0


# instance fields
.field private mAcceptanceTime:J

.field protected mCanRetry:Z

.field protected mCompleted:Z

.field protected mCompletedTextID:I

.field protected mDebriefTextID:I

.field protected mDescriptionTextID:I

.field private mDuration:J

.field private mExpirationEventType:I

.field private mFacebookPost:[I

.field protected mHidden:Z

.field protected mHintTextID:I

.field protected mID:I

.field protected mIconAnimationID:I

.field private mIntroEventParameters:[I

.field private mIntroEventType:I

.field protected mIntroIconAnimationID:I

.field private mLastUpdateCounter:J

.field private mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

.field protected mNew:Z

.field protected mObjectiveCompleted:Z

.field protected mObjectives:Ljava/util/Vector;

.field protected mRequiredLevel:I

.field private mRequiredMissions:[I

.field private mRewardCoins:I

.field private mRewardItems:[[I

.field private mRewardXp:I

.field protected mState:I

.field protected mTitleTextID:I

.field private mTwitterPost:I

.field protected mType:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const/4 v3, 0x0

    const/4 v2, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    iput-boolean v3, p0, Lcom/dchoc/idead/missions/Mission;->mHidden:Z

    iput-boolean v3, p0, Lcom/dchoc/idead/missions/Mission;->mCompleted:Z

    iput-boolean v3, p0, Lcom/dchoc/idead/missions/Mission;->mCanRetry:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mNew:Z

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mTitleTextID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mDescriptionTextID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mCompletedTextID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mHintTextID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mDebriefTextID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mIconAnimationID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mIntroIconAnimationID:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventType:I

    iput v2, p0, Lcom/dchoc/idead/missions/Mission;->mExpirationEventType:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mLastUpdateCounter:J

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/missions/Mission;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    const/16 v1, 0x8f4

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    const/16 v1, 0xbc0

    if-ne v0, v1, :cond_2

    :cond_0
    new-instance v0, Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    const/16 v1, 0x95f

    if-ne v0, v1, :cond_1

    new-instance v0, Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    const/16 v1, 0x12

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setType(I)V

    goto :goto_0
.end method

.method private consumeObjectives()V
    .locals 6

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isConsumed()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isPurchased()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getValue()I

    move-result v2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getGoal()I

    move-result v0

    const/16 v3, 0x9

    if-ne v2, v3, :cond_1

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCoins(I)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v5, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Mission Consumed - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Coins"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Spend Coins"

    invoke-static {v3, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_0

    :cond_1
    const/4 v3, 0x7

    if-ne v2, v3, :cond_2

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeCash(I)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v5, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Mission Consumed - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Cash"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Spend Cash"

    invoke-static {v3, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_2
    const/16 v3, 0xd

    if-ne v2, v3, :cond_3

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeFood(I)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v5, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Mission Consumed - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " Food"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Spend Food"

    invoke-static {v3, v2}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Food"

    invoke-virtual {v2, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v0, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Spend Food"

    invoke-virtual {v0, v3, v4, v2}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_3
    const/16 v3, 0xb

    if-ne v2, v3, :cond_4

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->removeStone(I)V

    goto/16 :goto_1

    :cond_4
    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v3

    invoke-virtual {v3, v2, v0}, Lcom/dchoc/idead/player/Inventory;->removeItem(Lcom/dchoc/idead/items/Item;I)V

    goto/16 :goto_1

    :cond_5
    return-void
.end method

.method private resetObjectives()V
    .locals 4

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isResetCounter()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->resetCounter()V

    :cond_0
    invoke-virtual {v0, v2}, Lcom/dchoc/idead/missions/MissionObjective;->logicUpdate(I)I

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method private resetSetups()V
    .locals 5

    invoke-direct {p0}, Lcom/dchoc/idead/missions/Mission;->resetObjectives()V

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getMissionSetups()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getMissionID()I

    move-result v3

    iget v4, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    if-ne v3, v4, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->reset()V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public accept()Z
    .locals 3

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventType:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    if-eq v1, v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/missions/Mission;->changeState(I)V

    goto :goto_0
.end method

.method public activate()V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/missions/Mission;->changeState(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/missions/Mission;->changeState(I)V

    goto :goto_0
.end method

.method public addObjective(Lcom/dchoc/idead/missions/MissionObjective;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public changeState(I)V
    .locals 6

    const/16 v3, 0xa90

    const/4 v5, 0x1

    const/4 v0, 0x0

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    if-ne v1, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    invoke-static {p0}, Lcom/dchoc/idead/missions/MissionManager;->removeActiveMission(Lcom/dchoc/idead/missions/Mission;)V

    :cond_1
    packed-switch p1, :pswitch_data_0

    :cond_2
    :goto_1
    iput p1, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/dchoc/idead/missions/MissionManager;->addActiveMission(Lcom/dchoc/idead/missions/Mission;)V

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_3

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/GameEngine;->addRob()V

    :cond_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lcom/dchoc/idead/missions/Mission;->mAcceptanceTime:J

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    invoke-static {v3, v1, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v1, 0x50

    invoke-static {v3, v1, v5}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    invoke-direct {p0}, Lcom/dchoc/idead/missions/Mission;->resetObjectives()V

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getMissionSetups()Ljava/util/Vector;

    move-result-object v2

    move v1, v0

    :goto_2
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionSetup;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->getMissionID()I

    move-result v3

    iget v4, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    if-ne v3, v4, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionSetup;->execute()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->addDelayedMissionSetup(Lcom/dchoc/idead/missions/MissionSetup;)V

    :cond_4
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_2

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackStarted()V

    :cond_6
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    sget-object v1, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Mission Started"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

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

    const-string v2, "Game"

    const-string v3, "Mission Started"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :pswitch_1
    invoke-direct {p0}, Lcom/dchoc/idead/missions/Mission;->consumeObjectives()V

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mRewardCoins:I

    if-lez v1, :cond_7

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mRewardCoins:I

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->addCoins(I)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v4, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Mission Rewards - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, p0, Lcom/dchoc/idead/missions/Mission;->mRewardCoins:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " Coins"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v2, "Earn Coins"

    invoke-static {v2, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v3, "Coins"

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/dchoc/idead/missions/Mission;->mRewardCoins:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->GAME_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_7
    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mRewardXp:I

    if-lez v1, :cond_8

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mRewardXp:I

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->addXp(I)V

    :cond_8
    iget-object v1, p0, Lcom/dchoc/idead/missions/Mission;->mRewardItems:[[I

    if-eqz v1, :cond_9

    move v1, v0

    :goto_3
    iget-object v2, p0, Lcom/dchoc/idead/missions/Mission;->mRewardItems:[[I

    array-length v2, v2

    if-ge v1, v2, :cond_9

    iget-object v2, p0, Lcom/dchoc/idead/missions/Mission;->mRewardItems:[[I

    aget-object v2, v2, v1

    aget v2, v2, v0

    invoke-static {v2}, Lcom/dchoc/idead/items/ItemManager;->getItem(I)Lcom/dchoc/idead/items/Item;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/idead/missions/Mission;->mRewardItems:[[I

    aget-object v4, v4, v1

    aget v4, v4, v5

    invoke-virtual {v3, v2, v4}, Lcom/dchoc/idead/player/Inventory;->addItem(Lcom/dchoc/idead/items/Item;I)Lcom/dchoc/idead/player/InventoryItem;

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_9
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackCompleted()V

    :cond_a
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    sget-object v1, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Mission Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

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

    const-string v2, "Game"

    const-string v3, "Mission Completed"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    const/16 v0, 0x8f5

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    iget v1, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/tapjoy/TapjoyConnect;->getTapjoyConnectInstance()Lcom/tapjoy/TapjoyConnect;

    move-result-object v0

    const-string v1, "0412638f-081c-4b88-9dee-48f9d455b832"

    invoke-virtual {v0, v1}, Lcom/tapjoy/TapjoyConnect;->actionComplete(Ljava/lang/String;)V

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public checkForCompletedObjectives()V
    .locals 8

    const/4 v4, 0x1

    const/4 v2, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mCompleted:Z

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput-boolean v2, p0, Lcom/dchoc/idead/missions/Mission;->mObjectiveCompleted:Z

    move v1, v2

    move v3, v4

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_5

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isCompleted()Z

    move-result v5

    if-nez v5, :cond_2

    move v3, v2

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isJustCompleted()Z

    move-result v5

    if-eqz v5, :cond_4

    iput-boolean v4, p0, Lcom/dchoc/idead/missions/Mission;->mObjectiveCompleted:Z

    const v5, 0x7f040015

    invoke-static {v5}, Lcom/dchoc/iphonewrappers/iWrapper;->playSoundFx(I)V

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->resetJustComplted()V

    iget-object v5, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v6

    invoke-virtual {v5, v6}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackObjectiveCompleted(I)V

    :cond_3
    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->clear()V

    sget-object v6, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v7, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v6, v6, v7

    sget-object v7, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v0

    aget-object v0, v7, v0

    invoke-virtual {v5, v6, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Mission Objective Completed"

    invoke-static {v0, v5}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v6, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v6}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Level:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v5, v6}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v5, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v6, "Game"

    const-string v7, "Mission Objective Completed"

    invoke-virtual {v5, v6, v7, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_4
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto/16 :goto_1

    :cond_5
    iput-boolean v3, p0, Lcom/dchoc/idead/missions/Mission;->mCompleted:Z

    goto/16 :goto_0
.end method

.method public collectRewards()V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/missions/Mission;->changeState(I)V

    :cond_0
    return-void
.end method

.method public executeExpirationEvent()V
    .locals 4

    new-instance v0, Lcom/dchoc/idead/events/TimedEvent;

    const/4 v1, 0x0

    iget v2, p0, Lcom/dchoc/idead/missions/Mission;->mExpirationEventType:I

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v0}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mMissionEvent:Lcom/dchoc/idead/tracking/MissionTrackingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackExpired()V

    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    sget-object v1, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    iget v2, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    aget-object v1, v1, v2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Mission Expired"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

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

    const-string v2, "Game"

    const-string v3, "Mission Expired"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    return-void
.end method

.method public executeIntroEvent()V
    .locals 4

    new-instance v0, Lcom/dchoc/idead/events/TimedEvent;

    const/4 v1, 0x0

    iget v2, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventType:I

    iget-object v3, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventParameters:[I

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[ILcom/dchoc/idead/missions/Mission;)V

    invoke-static {v0}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    return-void
.end method

.method public executeOutroEvents()V
    .locals 7

    const/4 v6, -0x1

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getMissionEvents()Ljava/util/Vector;

    move-result-object v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionEvent;->getMissionID()I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionEvent;->getMissionType()I

    move-result v4

    if-eq v4, v6, :cond_0

    iget v5, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    if-eq v4, v5, :cond_1

    :cond_0
    if-eq v3, v6, :cond_2

    iget v4, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    if-ne v3, v4, :cond_2

    :cond_1
    invoke-virtual {v0, p0}, Lcom/dchoc/idead/missions/MissionEvent;->execute(Lcom/dchoc/idead/missions/Mission;)V

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_3
    return-void
.end method

.method public expirationEventFinished()V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/idead/missions/Mission;->resetSetups()V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/missions/Mission;->changeState(I)V

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->setUpdateNewMissions()V

    goto :goto_0
.end method

.method public getAcceptanceTime()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mAcceptanceTime:J

    return-wide v0
.end method

.method public getCompletedID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mCompletedTextID:I

    return v0
.end method

.method public getDescriptionTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mDescriptionTextID:I

    return v0
.end method

.method public getDuration()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    return-wide v0
.end method

.method public getFacebookPost()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mFacebookPost:[I

    return-object v0
.end method

.method public getHintTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mHintTextID:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    return v0
.end method

.method public getIconID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mIconAnimationID:I

    return v0
.end method

.method public getIntroIconID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mIntroIconAnimationID:I

    return v0
.end method

.method public getObjective(I)Lcom/dchoc/idead/missions/MissionObjective;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v2

    if-ne v2, p1, :cond_0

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

.method public getObjectiveByType(II)Lcom/dchoc/idead/missions/MissionObjective;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getType()I

    move-result v2

    if-ne v2, p1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getValue()I

    move-result v2

    if-eq v2, p2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getValue()I

    move-result v2

    const/4 v3, -0x1

    if-ne v2, v3, :cond_1

    :cond_0
    :goto_1
    return-object v0

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public getObjectiveUpdatedTime()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mLastUpdateCounter:J

    return-wide v0
.end method

.method public getObjectives()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    return-object v0
.end method

.method public getRequiredLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mRequiredLevel:I

    return v0
.end method

.method public getRequiredMissions()[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mRequiredMissions:[I

    return-object v0
.end method

.method public getRewardCoins()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mRewardCoins:I

    return v0
.end method

.method public getRewardItems()[[I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mRewardItems:[[I

    return-object v0
.end method

.method public getRewardXp()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mRewardXp:I

    return v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    return v0
.end method

.method public getTimeLeft()I
    .locals 4

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    iget-wide v2, p0, Lcom/dchoc/idead/missions/Mission;->mAcceptanceTime:J

    invoke-static {v2, v3}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v2

    sub-long/2addr v0, v2

    long-to-int v0, v0

    return v0
.end method

.method public getTitleTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mTitleTextID:I

    return v0
.end method

.method public getTwitterPost()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mTwitterPost:I

    return v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    return v0
.end method

.method public hasDuration()Z
    .locals 4

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasIntroEvent()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventType:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public introEventFinished()V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->accept()Z

    goto :goto_0
.end method

.method public isCompleted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mCompleted:Z

    return v0
.end method

.method public isNew()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mNew:Z

    return v0
.end method

.method public isObjectiveCompleted()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectiveCompleted:Z

    return v0
.end method

.method public load(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readByte()B

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mNew:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mCompleted:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectiveCompleted:Z

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mAcceptanceTime:J

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/missions/Mission;->getObjective(I)Lcom/dchoc/idead/missions/MissionObjective;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/dchoc/idead/missions/MissionObjective;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mLastUpdateCounter:J

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->checkForCompletedObjectives()V

    :cond_2
    return-void
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mTitleTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mHintTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mDescriptionTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mCompletedTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mRewardXp:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mRewardCoins:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readValueList(Lcom/dchoc/toolkit/DChocByteArray;)[[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mRewardItems:[[I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mRequiredMissions:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mRequiredLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mFacebookPost:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mTwitterPost:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    int-to-long v0, v0

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    const-wide/32 v2, 0xea60

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mDuration:J

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mCanRetry:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mIconAnimationID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventType:I

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readIntArray(Lcom/dchoc/toolkit/DChocByteArray;)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mIntroEventParameters:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mIntroIconAnimationID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Mission;->mExpirationEventType:I

    return-void
.end method

.method public logicUpdate(I)I
    .locals 4

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isGoalReached()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/missions/MissionObjective;->logicUpdate(I)I

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->checkForCompletedObjectives()V

    return v2
.end method

.method public resetNew()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mNew:Z

    return-void
.end method

.method public resetObjectiveCompleted()V
    .locals 1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectiveCompleted:Z

    return-void
.end method

.method public save(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 3

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    iget v0, p0, Lcom/dchoc/idead/missions/Mission;->mState:I

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mNew:Z

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mCompleted:Z

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    iget-boolean v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectiveCompleted:Z

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeBoolean(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mAcceptanceTime:J

    invoke-static {v0, v1, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->getID()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/missions/MissionObjective;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    iget-wide v0, p0, Lcom/dchoc/idead/missions/Mission;->mLastUpdateCounter:J

    invoke-static {v0, v1, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    :cond_2
    return-void
.end method

.method public updateCounters(IIII)V
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/missions/Mission;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/MissionObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isGoalReached()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/MissionObjective;->isResetCounter()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/dchoc/idead/missions/MissionObjective;->updateCounter(IIII)Z

    move-result v2

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/dchoc/idead/missions/Mission;->mType:I

    const/16 v3, 0x8f0

    if-ne v2, v3, :cond_0

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->tutorialObjectiveCompleted(Lcom/dchoc/idead/missions/MissionObjective;)V

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/idead/missions/MissionObjective;->isValidUpdate(III)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/dchoc/idead/missions/Mission;->mLastUpdateCounter:J

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    return-void
.end method
