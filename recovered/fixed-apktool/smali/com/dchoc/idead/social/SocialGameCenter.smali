.class public Lcom/dchoc/idead/social/SocialGameCenter;
.super Ljava/lang/Object;


# static fields
.field private static final CSV_ACHIEVEMENT:I = 0x0

.field private static final GC_ACHIEVEMENT:I = 0x1

.field private static final GC_SKU_MAPPING:[[I

.field public static final INITIAL_FRIENDS_CAPACITY:I = 0x10

.field private static final INVALID_ACHIEVEMENT:I = -0x1

.field private static smAppFriends:Ljava/util/Vector;

.field private static smListener:Lcom/dchoc/idead/social/ISocialListener;


# instance fields
.field private mBindPlatformAccount:Z

.field private mLoginTracked:Z

.field private mName:Ljava/lang/String;

.field private mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

.field private mUpdatePlayerName:Z

.field private mUserID:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x2

    const/16 v0, 0x28

    new-array v0, v0, [[I

    const/4 v1, 0x0

    new-array v2, v3, [I

    fill-array-data v2, :array_0

    aput-object v2, v0, v1

    const/4 v1, 0x1

    new-array v2, v3, [I

    fill-array-data v2, :array_1

    aput-object v2, v0, v1

    new-array v1, v3, [I

    fill-array-data v1, :array_2

    aput-object v1, v0, v3

    const/4 v1, 0x3

    new-array v2, v3, [I

    fill-array-data v2, :array_3

    aput-object v2, v0, v1

    const/4 v1, 0x4

    new-array v2, v3, [I

    fill-array-data v2, :array_4

    aput-object v2, v0, v1

    const/4 v1, 0x5

    new-array v2, v3, [I

    fill-array-data v2, :array_5

    aput-object v2, v0, v1

    const/4 v1, 0x6

    new-array v2, v3, [I

    fill-array-data v2, :array_6

    aput-object v2, v0, v1

    const/4 v1, 0x7

    new-array v2, v3, [I

    fill-array-data v2, :array_7

    aput-object v2, v0, v1

    const/16 v1, 0x8

    new-array v2, v3, [I

    fill-array-data v2, :array_8

    aput-object v2, v0, v1

    const/16 v1, 0x9

    new-array v2, v3, [I

    fill-array-data v2, :array_9

    aput-object v2, v0, v1

    const/16 v1, 0xa

    new-array v2, v3, [I

    fill-array-data v2, :array_a

    aput-object v2, v0, v1

    const/16 v1, 0xb

    new-array v2, v3, [I

    fill-array-data v2, :array_b

    aput-object v2, v0, v1

    const/16 v1, 0xc

    new-array v2, v3, [I

    fill-array-data v2, :array_c

    aput-object v2, v0, v1

    const/16 v1, 0xd

    new-array v2, v3, [I

    fill-array-data v2, :array_d

    aput-object v2, v0, v1

    const/16 v1, 0xe

    new-array v2, v3, [I

    fill-array-data v2, :array_e

    aput-object v2, v0, v1

    const/16 v1, 0xf

    new-array v2, v3, [I

    fill-array-data v2, :array_f

    aput-object v2, v0, v1

    const/16 v1, 0x10

    new-array v2, v3, [I

    fill-array-data v2, :array_10

    aput-object v2, v0, v1

    const/16 v1, 0x11

    new-array v2, v3, [I

    fill-array-data v2, :array_11

    aput-object v2, v0, v1

    const/16 v1, 0x12

    new-array v2, v3, [I

    fill-array-data v2, :array_12

    aput-object v2, v0, v1

    const/16 v1, 0x13

    new-array v2, v3, [I

    fill-array-data v2, :array_13

    aput-object v2, v0, v1

    const/16 v1, 0x14

    new-array v2, v3, [I

    fill-array-data v2, :array_14

    aput-object v2, v0, v1

    const/16 v1, 0x15

    new-array v2, v3, [I

    fill-array-data v2, :array_15

    aput-object v2, v0, v1

    const/16 v1, 0x16

    new-array v2, v3, [I

    fill-array-data v2, :array_16

    aput-object v2, v0, v1

    const/16 v1, 0x17

    new-array v2, v3, [I

    fill-array-data v2, :array_17

    aput-object v2, v0, v1

    const/16 v1, 0x18

    new-array v2, v3, [I

    fill-array-data v2, :array_18

    aput-object v2, v0, v1

    const/16 v1, 0x19

    new-array v2, v3, [I

    fill-array-data v2, :array_19

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    new-array v2, v3, [I

    fill-array-data v2, :array_1a

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    new-array v2, v3, [I

    fill-array-data v2, :array_1b

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    new-array v2, v3, [I

    fill-array-data v2, :array_1c

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    new-array v2, v3, [I

    fill-array-data v2, :array_1d

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    new-array v2, v3, [I

    fill-array-data v2, :array_1e

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    new-array v2, v3, [I

    fill-array-data v2, :array_1f

    aput-object v2, v0, v1

    const/16 v1, 0x20

    new-array v2, v3, [I

    fill-array-data v2, :array_20

    aput-object v2, v0, v1

    const/16 v1, 0x21

    new-array v2, v3, [I

    fill-array-data v2, :array_21

    aput-object v2, v0, v1

    const/16 v1, 0x22

    new-array v2, v3, [I

    fill-array-data v2, :array_22

    aput-object v2, v0, v1

    const/16 v1, 0x23

    new-array v2, v3, [I

    fill-array-data v2, :array_23

    aput-object v2, v0, v1

    const/16 v1, 0x24

    new-array v2, v3, [I

    fill-array-data v2, :array_24

    aput-object v2, v0, v1

    const/16 v1, 0x25

    new-array v2, v3, [I

    fill-array-data v2, :array_25

    aput-object v2, v0, v1

    const/16 v1, 0x26

    new-array v2, v3, [I

    fill-array-data v2, :array_26

    aput-object v2, v0, v1

    const/16 v1, 0x27

    new-array v2, v3, [I

    fill-array-data v2, :array_27

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/social/SocialGameCenter;->GC_SKU_MAPPING:[[I

    return-void

    nop

    :array_0
    .array-data 4
        0x4d
        0x51
    .end array-data

    :array_1
    .array-data 4
        0x51
        0x55
    .end array-data

    :array_2
    .array-data 4
        0x52
        0x56
    .end array-data

    :array_3
    .array-data 4
        0x53
        0x57
    .end array-data

    :array_4
    .array-data 4
        0x54
        0x58
    .end array-data

    :array_5
    .array-data 4
        0x56
        0x5a
    .end array-data

    :array_6
    .array-data 4
        0x57
        0x5b
    .end array-data

    :array_7
    .array-data 4
        0x58
        0x5c
    .end array-data

    :array_8
    .array-data 4
        0x59
        0x5d
    .end array-data

    :array_9
    .array-data 4
        0x5b
        0x5f
    .end array-data

    :array_a
    .array-data 4
        0x5c
        0x60
    .end array-data

    :array_b
    .array-data 4
        0x5d
        0x61
    .end array-data

    :array_c
    .array-data 4
        0x5e
        0x62
    .end array-data

    :array_d
    .array-data 4
        0x60
        0x64
    .end array-data

    :array_e
    .array-data 4
        0x61
        0x65
    .end array-data

    :array_f
    .array-data 4
        0x62
        0x66
    .end array-data

    :array_10
    .array-data 4
        0x63
        0x67
    .end array-data

    :array_11
    .array-data 4
        0x66
        0x6a
    .end array-data

    :array_12
    .array-data 4
        0x67
        0x6b
    .end array-data

    :array_13
    .array-data 4
        0x68
        0x6c
    .end array-data

    :array_14
    .array-data 4
        0x69
        0x6d
    .end array-data

    :array_15
    .array-data 4
        0x6c
        0x70
    .end array-data

    :array_16
    .array-data 4
        0x6d
        0x71
    .end array-data

    :array_17
    .array-data 4
        0x6e
        0x72
    .end array-data

    :array_18
    .array-data 4
        0x6f
        0x73
    .end array-data

    :array_19
    .array-data 4
        0x72
        0x76
    .end array-data

    :array_1a
    .array-data 4
        0x73
        0x77
    .end array-data

    :array_1b
    .array-data 4
        0x74
        0x78
    .end array-data

    :array_1c
    .array-data 4
        0x75
        0x79
    .end array-data

    :array_1d
    .array-data 4
        0x77
        0x7a
    .end array-data

    :array_1e
    .array-data 4
        0x78
        0x7b
    .end array-data

    :array_1f
    .array-data 4
        0x79
        0x7c
    .end array-data

    :array_20
    .array-data 4
        0x7a
        0x7e
    .end array-data

    :array_21
    .array-data 4
        0x7c
        0x80
    .end array-data

    :array_22
    .array-data 4
        0x7d
        0x81
    .end array-data

    :array_23
    .array-data 4
        0x7e
        0x82
    .end array-data

    :array_24
    .array-data 4
        0x7f
        0x83
    .end array-data

    :array_25
    .array-data 4
        0x82
        0x86
    .end array-data

    :array_26
    .array-data 4
        0x83
        0x87
    .end array-data

    :array_27
    .array-data 4
        0x84
        0x88
    .end array-data
.end method

.method public constructor <init>()V
    .locals 5

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v3, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mLoginTracked:Z

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x10

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/social/SocialGameCenter;->smAppFriends:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->createManager()V

    sput-object v2, Lcom/dchoc/idead/social/SocialGameCenter;->smListener:Lcom/dchoc/idead/social/ISocialListener;

    iput-object v2, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mName:Ljava/lang/String;

    iput-object v2, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUserID:Ljava/lang/String;

    iput-boolean v4, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mBindPlatformAccount:Z

    iput-boolean v4, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUpdatePlayerName:Z

    new-instance v0, Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-direct {v0, v3}, Lcom/dchoc/idead/tracking/SocialLoginEvent;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    return-void
.end method

.method private createManager()V
    .locals 0

    return-void
.end method

.method private getGCSku(I)I
    .locals 3

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/idead/social/SocialGameCenter;->GC_SKU_MAPPING:[[I

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/idead/social/SocialGameCenter;->GC_SKU_MAPPING:[[I

    aget-object v2, v2, v0

    aget v2, v2, v1

    if-ne v2, p1, :cond_0

    sget-object v1, Lcom/dchoc/idead/social/SocialGameCenter;->GC_SKU_MAPPING:[[I

    aget-object v0, v1, v0

    const/4 v1, 0x1

    aget v0, v0, v1

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    goto :goto_1
.end method


# virtual methods
.method public connect()V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mName:Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUserID:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/social/SocialGameCenter;->smListener:Lcom/dchoc/idead/social/ISocialListener;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/social/SocialGameCenter;->smListener:Lcom/dchoc/idead/social/ISocialListener;

    invoke-interface {v0, v1, v1}, Lcom/dchoc/idead/social/ISocialListener;->connect(II)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackStarted()V

    goto :goto_0
.end method

.method public dummyMethod()V
    .locals 0

    return-void
.end method

.method public getFriends()V
    .locals 1

    sget-object v0, Lcom/dchoc/idead/social/SocialGameCenter;->smAppFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mName:Ljava/lang/String;

    if-nez v0, :cond_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getUserID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUserID:Ljava/lang/String;

    if-nez v0, :cond_0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUserID:Ljava/lang/String;

    return-object v0
.end method

.method public isAvailable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isConnected()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public logicUpdate(I)I
    .locals 5

    const/4 v4, 0x0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mBindPlatformAccount:Z

    if-eqz v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/servlets/BindPlatformAccount;

    const-string v1, "6"

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/idead/servlets/BindPlatformAccount;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/BindPlatformAccount;->execute()V

    iput-boolean v4, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mBindPlatformAccount:Z

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUpdatePlayerName:Z

    if-eqz v0, :cond_3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->getName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    if-eqz v1, :cond_2

    const-string v3, "Player"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "Neighbor"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/Profile;->setName(Ljava/lang/String;)V

    :cond_2
    iput-boolean v4, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mUpdatePlayerName:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mLoginTracked:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialGameCenter;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackCompleted(Ljava/lang/String;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialGameCenter;->mLoginTracked:Z

    :cond_3
    return v4
.end method

.method public reportAchievemenProgress(IF)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/dchoc/idead/social/SocialGameCenter;->getGCSku(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :cond_0
    return-void
.end method

.method public reportAchievementCompleted(I)V
    .locals 1

    const/high16 v0, 0x42c80000    # 100.0f

    invoke-virtual {p0, p1, v0}, Lcom/dchoc/idead/social/SocialGameCenter;->reportAchievemenProgress(IF)V

    return-void
.end method

.method public reportScore(Ljava/lang/String;I)V
    .locals 0

    return-void
.end method

.method public setListener(Lcom/dchoc/idead/social/ISocialListener;)V
    .locals 0

    sput-object p1, Lcom/dchoc/idead/social/SocialGameCenter;->smListener:Lcom/dchoc/idead/social/ISocialListener;

    return-void
.end method
