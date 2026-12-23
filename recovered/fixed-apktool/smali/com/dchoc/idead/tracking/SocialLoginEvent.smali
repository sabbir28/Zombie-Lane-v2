.class public Lcom/dchoc/idead/tracking/SocialLoginEvent;
.super Lcom/dchoc/idead/tracking/Event;


# static fields
.field private static final POST_TYPES:[Ljava/lang/String;

.field public static final POST_TYPE_INVITE:I = 0x0

.field public static final POST_TYPE_MISSION:I = 0x1

.field public static final SNS_FACEBOOK:I = 0x1

.field public static final SNS_GAMECENTER:I = 0x0

.field private static final SNS_NAMES:[Ljava/lang/String;

.field public static final SNS_TWITTER:I = 0x2


# instance fields
.field private mPost:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Game Center"

    aput-object v1, v0, v2

    const-string v1, "Facebook"

    aput-object v1, v0, v3

    const-string v1, "Twitter"

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->SNS_NAMES:[Ljava/lang/String;

    new-array v0, v4, [Ljava/lang/String;

    const-string v1, "Invite"

    aput-object v1, v0, v2

    const-string v1, "Mission"

    aput-object v1, v0, v3

    sput-object v0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->POST_TYPES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 3

    const/4 v0, 0x3

    const/16 v1, 0x16

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->mPost:Ljava/lang/String;

    const/16 v0, 0x11

    sget-object v1, Lcom/dchoc/idead/tracking/SocialLoginEvent;->SNS_NAMES:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(ILjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public trackAppFriends(I)V
    .locals 2

    const/16 v1, 0x12

    const/16 v0, 0x1b

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    invoke-virtual {p0, v1, p1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(II)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    invoke-virtual {p0, v1, p1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(II)V

    return-void
.end method

.method public trackCompleted(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    if-eqz p1, :cond_0

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(ILjava/lang/String;)V

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackError()V
    .locals 1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackEvent()V
    .locals 1

    invoke-super {p0}, Lcom/dchoc/idead/tracking/Event;->trackEvent()V

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->removeParameter(I)V

    const/16 v0, 0x1d

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    const/16 v0, 0x16

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setType(I)V

    return-void
.end method

.method public trackFriends(I)V
    .locals 1

    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(II)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackPostToFeedCancelled()V
    .locals 2

    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setType(I)V

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    const/16 v0, 0x12

    iget-object v1, p0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->mPost:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackPostToFeedCompleted()V
    .locals 2

    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setType(I)V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    const/16 v0, 0x12

    iget-object v1, p0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->mPost:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackPostToFeedError()V
    .locals 2

    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setType(I)V

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    const/16 v0, 0x12

    iget-object v1, p0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->mPost:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackPostToFeedStarted(I)V
    .locals 2

    sget-object v0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->POST_TYPES:[Ljava/lang/String;

    aget-object v0, v0, p1

    iput-object v0, p0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->mPost:Ljava/lang/String;

    const/16 v0, 0x17

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setType(I)V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    const/16 v0, 0x12

    iget-object v1, p0, Lcom/dchoc/idead/tracking/SocialLoginEvent;->mPost:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setParameter(ILjava/lang/String;)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method

.method public trackStarted()V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackEvent()V

    return-void
.end method
