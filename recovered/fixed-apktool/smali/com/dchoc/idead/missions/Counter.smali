.class public Lcom/dchoc/idead/missions/Counter;
.super Ljava/lang/Object;


# static fields
.field public static final SUBTYPE_CRAFTED:I = 0xa65

.field public static final SUBTYPE_HIRE:I = 0x76

.field public static final SUBTYPE_INVALID:I = -0x1

.field public static final SUBTYPE_NEIGHBOR:I = 0x786

.field public static final SUBTYPE_SPOUSE:I = 0x29

.field public static final SUBTYPE_TUTOR:I = 0x9d2

.field public static final TYPE_ACCEPT_MISSION:I = 0xa90

.field public static final TYPE_ALER_ZOMBIE:I = 0xb9b

.field public static final TYPE_BUY:I = 0x9d6

.field public static final TYPE_BUY_OR_PICKUP:I = 0xa16

.field public static final TYPE_CENTER_CAMERA:I = 0xaad

.field public static final TYPE_CLEAN_UP:I = 0x8f3

.field public static final TYPE_CLEAR:I = 0x70

.field public static final TYPE_CLEAR_AT:I = 0x9d1

.field public static final TYPE_CLEAR_WITH:I = 0x9f9

.field public static final TYPE_COLLECT:I = 0x9bb

.field public static final TYPE_COMPLETE:I = 0x9d8

.field public static final TYPE_COMPLETE_ACHIEVEMENT:I = 0x9ed

.field public static final TYPE_CONNECTIVITY:I = 0xb45

.field public static final TYPE_CONNECTIVITY_REMINDER:I = 0xb47

.field public static final TYPE_CONSTRUCT:I = 0x9bd

.field public static final TYPE_CONSUME:I = 0x64

.field public static final TYPE_CRAFT:I = 0x9de

.field public static final TYPE_CUSTOMIZE:I = 0x925

.field public static final TYPE_ENERGY_FROM_ITEM:I = 0xb93

.field public static final TYPE_FARM:I = 0x80

.field public static final TYPE_HARVEST:I = 0x9c2

.field public static final TYPE_HARVEST_AT:I = 0x9cb

.field public static final TYPE_HARVEST_WITH:I = 0xa01

.field public static final TYPE_HAVE:I = 0x9d4

.field public static final TYPE_HAVE_SUBTYPE:I = 0xa52

.field public static final TYPE_HIRE:I = 0x76

.field public static final TYPE_HIT_BY_ZOMBIE:I = 0xa9a

.field public static final TYPE_HIT_ZOMBIE:I = 0x9b9

.field public static final TYPE_INVALID:I = -0x1

.field public static final TYPE_KILL_ZOMBIE:I = 0x5f

.field public static final TYPE_KILL_ZOMBIE_AT:I = 0xa21

.field public static final TYPE_KILL_ZOMBIE_AT_NEIGHBOT_WITH:I = 0xa62

.field public static final TYPE_KILL_ZOMBIE_WITH:I = 0x4e

.field public static final TYPE_KILL_ZOMBIE_WITH_CRAFTED:I = 0x5a

.field public static final TYPE_MOVE:I = 0x9c4

.field public static final TYPE_OPEN_MISSION:I = 0xb4f

.field public static final TYPE_OUT_OF:I = 0x9ac

.field public static final TYPE_PICK_UP:I = 0x9b0

.field public static final TYPE_PICK_UP_COMBO:I = 0x9b2

.field public static final TYPE_REPAIR:I = 0x9bf

.field public static final TYPE_REPAIR_AT:I = 0xa25

.field public static final TYPE_REPAIR_WITH:I = 0x9e5

.field public static final TYPE_SELL_ADULT:I = 0x9c8

.field public static final TYPE_TRADE_COLLECTION:I = 0x9f2

.field public static final TYPE_UPGRADE:I = 0x9e0

.field public static final TYPE_VISIT:I = 0x7b

.field public static final TYPE_WAIT:I = 0xa0b

.field public static final UPDATE_TIME:I = 0x1f4

.field public static final VALUE_ANY:I = 0x50

.field public static final VALUE_NONE:I = -0x1


# instance fields
.field protected mCounter:I

.field protected mGoal:I

.field protected mStartTime:J

.field protected mSubType:I

.field protected mType:I

.field private mUpdateTimer:I

.field protected mValue:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, -0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mSubType:I

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    iput v1, p0, Lcom/dchoc/idead/missions/Counter;->mGoal:I

    iput v1, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    const/16 v0, 0x1f4

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mUpdateTimer:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    return-void
.end method


# virtual methods
.method public getCounter()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    return v0
.end method

.method public getGoal()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mGoal:I

    return v0
.end method

.method public getPercentage()F
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    int-to-float v0, v0

    iget v1, p0, Lcom/dchoc/idead/missions/Counter;->mGoal:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    return v0
.end method

.method public getStartTime()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    return-wide v0
.end method

.method public getType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    return v0
.end method

.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    return v0
.end method

.method public isGoalReached()Z
    .locals 4

    const/4 v1, 0x0

    const/4 v0, 0x1

    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mGoal:I

    if-gtz v2, :cond_2

    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    if-lt v2, v0, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    move v0, v1

    goto :goto_0

    :cond_2
    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    iget v3, p0, Lcom/dchoc/idead/missions/Counter;->mGoal:I

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-ge v2, v3, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public isValidUpdate(III)Z
    .locals 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v3, 0xa16

    if-ne v2, v3, :cond_3

    const/16 v2, 0x9d6

    if-eq p1, v2, :cond_0

    const/16 v2, 0x9b0

    if-ne p1, v2, :cond_3

    :cond_0
    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mSubType:I

    if-ne v2, p2, :cond_2

    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    if-ne v2, p3, :cond_2

    :cond_1
    :goto_0
    return v0

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-ne v2, p1, :cond_4

    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mSubType:I

    if-ne v2, p2, :cond_4

    iget v2, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    if-eq v2, p3, :cond_1

    :cond_4
    move v0, v1

    goto :goto_0
.end method

.method public load(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v1, 0xa0b

    if-ne v0, v1, :cond_0

    invoke-static {p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->readLong(Lcom/dchoc/toolkit/DChocByteArray;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    :cond_0
    return-void
.end method

.method public logicUpdate(I)I
    .locals 8

    const/4 v3, 0x7

    const/4 v2, 0x1

    const/16 v6, 0xa52

    const/16 v5, 0x9d4

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-eq v0, v5, :cond_1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-eq v0, v6, :cond_1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v4, 0xa0b

    if-eq v0, v4, :cond_1

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v4, 0x925

    if-eq v0, v4, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mUpdateTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mUpdateTimer:I

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mUpdateTimer:I

    const/16 v4, 0x1f4

    if-lt v0, v4, :cond_f

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-eq v0, v5, :cond_2

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-ne v0, v6, :cond_9

    :cond_2
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    if-ne v0, v3, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v0

    :goto_1
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Counter;->getCounter()I

    move-result v4

    if-eq v4, v0, :cond_d

    :goto_2
    invoke-virtual {p0, v0}, Lcom/dchoc/idead/missions/Counter;->setCounter(I)V

    iput v1, p0, Lcom/dchoc/idead/missions/Counter;->mUpdateTimer:I

    :goto_3
    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Counter;->isGoalReached()Z

    move-result v0

    if-eqz v0, :cond_c

    move v1, v3

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    const/16 v4, 0x9

    if-ne v0, v4, :cond_4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v0

    goto :goto_1

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    const/16 v4, 0xd

    if-ne v0, v4, :cond_5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFood()I

    move-result v0

    goto :goto_1

    :cond_5
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    const/16 v4, 0xb

    if-ne v0, v4, :cond_6

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getStone()I

    move-result v0

    goto :goto_1

    :cond_6
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    const/16 v4, 0x6b

    if-ne v0, v4, :cond_7

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getEnergy()I

    move-result v0

    goto :goto_1

    :cond_7
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getInventory()Lcom/dchoc/idead/player/Inventory;

    move-result-object v0

    iget v4, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-ne v4, v5, :cond_8

    iget v4, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/Inventory;->getItemCount(I)I

    move-result v0

    goto :goto_1

    :cond_8
    iget v4, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    if-ne v4, v6, :cond_e

    iget v4, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/Inventory;->getItemWithSubTypeCount(I)I

    move-result v0

    goto :goto_1

    :cond_9
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v4, 0xa0b

    if-ne v0, v4, :cond_b

    iget-wide v4, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_a

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v4

    iput-wide v4, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    :cond_a
    iget-wide v4, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    invoke-static {v4, v5}, Lcom/dchoc/idead/Timing;->getTimestampDelta(J)J

    move-result-wide v4

    long-to-int v0, v4

    const v4, 0xea60

    div-int/2addr v0, v4

    goto :goto_1

    :cond_b
    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v4, 0x925

    if-ne v0, v4, :cond_e

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getActiveAvatar()Lcom/dchoc/idead/player/AvatarDescription;

    move-result-object v0

    if-eqz v0, :cond_e

    iget v4, p0, Lcom/dchoc/idead/missions/Counter;->mValue:I

    invoke-virtual {v0, v4}, Lcom/dchoc/idead/player/AvatarDescription;->isEquippedWithGroup(I)Z

    move-result v0

    if-eqz v0, :cond_e

    move v0, v2

    goto/16 :goto_1

    :cond_c
    if-eqz v2, :cond_0

    const/16 v1, 0x8

    goto/16 :goto_0

    :cond_d
    move v2, v1

    goto/16 :goto_2

    :cond_e
    move v0, v1

    goto/16 :goto_1

    :cond_f
    move v2, v1

    goto/16 :goto_3
.end method

.method public resetCounter()V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    return-void
.end method

.method public save(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    invoke-virtual {p1, v0}, Lcom/dchoc/toolkit/DChocByteArray;->writeInt(I)V

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mType:I

    const/16 v1, 0xa0b

    if-ne v0, v1, :cond_0

    iget-wide v0, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    invoke-static {v0, v1, p1}, Lcom/dchoc/toolkit/ToolkitHelpers;->writeLong(JLcom/dchoc/toolkit/DChocByteArray;)V

    :cond_0
    return-void
.end method

.method public setCounter(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    return-void
.end method

.method public setStartTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/missions/Counter;->mStartTime:J

    return-void
.end method

.method public updateCounter(IIII)Z
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/dchoc/idead/missions/Counter;->isValidUpdate(III)Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    add-int/2addr v0, p4

    iput v0, p0, Lcom/dchoc/idead/missions/Counter;->mCounter:I

    invoke-virtual {p0}, Lcom/dchoc/idead/missions/Counter;->isGoalReached()Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
