.class public Lcom/dchoc/idead/missions/Achievement;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_TARGET_CAPACITY:I = 0x4

.field public static final LEVEL_BRONZE:I = 0x3f

.field public static final LEVEL_GOLD:I = 0x41

.field public static final LEVEL_PLATINIUM:I = 0x42

.field public static final LEVEL_SILVER:I = 0x40


# instance fields
.field private mCompletedDescriptionTextID:I

.field private mDescriptionTextID:I

.field private mID:I

.field private mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

.field private mIconAnimationID:I

.field private mObjectives:Ljava/util/Vector;

.field private mTitleTextID:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/Vector;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/missions/Achievement;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method

.method private reportObjectiveProgress(Lcom/dchoc/idead/missions/AchievementObjective;)V
    .locals 3

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getGameCenter()Lcom/dchoc/idead/social/SocialGameCenter;

    move-result-object v0

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/AchievementObjective;->getID()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/social/SocialGameCenter;->reportAchievementCompleted(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/AchievementObjective;->getID()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/AchievementObjective;->getPercentage()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/social/SocialGameCenter;->reportAchievemenProgress(IF)V

    goto :goto_0
.end method


# virtual methods
.method public addObjective(Lcom/dchoc/idead/missions/AchievementObjective;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    return-void
.end method

.method public getCompletedDescriptionTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Achievement;->mCompletedDescriptionTextID:I

    return v0
.end method

.method public getCurrentObjective()Lcom/dchoc/idead/missions/AchievementObjective;
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Achievement;->getLevel()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :pswitch_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    goto :goto_0

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x3f
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public getDescriptionTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Achievement;->mDescriptionTextID:I

    return v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Achievement;->mID:I

    return v0
.end method

.method public getIconAnimation()Lcom/dchoc/spriteobject/SpriteObject;
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Achievement;->loadIconAnimation()V

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    return-object v0
.end method

.method public getLevel()I
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x42

    :goto_0
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x41

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0x40

    goto :goto_0

    :cond_2
    const/16 v0, 0x3f

    goto :goto_0
.end method

.method public getObjective(I)Lcom/dchoc/idead/missions/AchievementObjective;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getID()I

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

.method public getObjectives()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    return-object v0
.end method

.method public getTitleTextID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Achievement;->mTitleTextID:I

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

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v1}, Ljava/util/Vector;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readShort()S

    move-result v1

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/missions/Achievement;->getObjective(I)Lcom/dchoc/idead/missions/AchievementObjective;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/dchoc/idead/missions/AchievementObjective;->load(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Achievement;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Achievement;->mTitleTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Achievement;->mDescriptionTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Achievement;->mCompletedDescriptionTextID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Achievement;->mIconAnimationID:I

    return-void
.end method

.method public loadIconAnimation()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/Achievement;->mIconAnimationID:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/Achievement;->mIconAnimationID:I

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->load(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mIconAnimation:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    return-void
.end method

.method public save(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeByte(I)V

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getID()I

    move-result v2

    invoke-virtual {p1, v2}, Lcom/dchoc/toolkit/DChocByteArray;->writeShort(I)V

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/missions/AchievementObjective;->save(Lcom/dchoc/toolkit/DChocByteArray;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    return-void
.end method

.method public updateCounters(IIII)V
    .locals 8

    const/16 v7, 0x9ed

    const/4 v6, 0x1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v0

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getLevelToUnlockAchievements()I

    move-result v1

    if-ge v0, v1, :cond_1

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/missions/Achievement;->mObjectives:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/AchievementObjective;

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->isGoalReached()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/dchoc/idead/missions/AchievementObjective;->updateCounter(IIII)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->addRewards()V

    new-instance v2, Lcom/dchoc/idead/events/TimedEvent;

    const/16 v3, 0x64

    const/16 v4, 0x9a4

    const/4 v5, 0x0

    invoke-direct {v2, v3, v4, v5}, Lcom/dchoc/idead/events/TimedEvent;-><init>(II[I)V

    invoke-virtual {v2, p0}, Lcom/dchoc/idead/events/TimedEvent;->setAchievement(Lcom/dchoc/idead/missions/Achievement;)V

    invoke-static {v2}, Lcom/dchoc/idead/events/EventManager;->addEvent(Lcom/dchoc/idead/events/TimedEvent;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/AchievementObjective;->getID()I

    move-result v2

    invoke-static {v7, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    const/16 v2, 0x50

    invoke-static {v7, v2, v6}, Lcom/dchoc/idead/missions/MissionManager;->updateCounter(III)V

    :cond_2
    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/idead/missions/AchievementObjective;->isValidUpdate(III)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-direct {p0, v0}, Lcom/dchoc/idead/missions/Achievement;->reportObjectiveProgress(Lcom/dchoc/idead/missions/AchievementObjective;)V

    :cond_3
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method
