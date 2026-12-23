.class public Lcom/dchoc/idead/social/SocialTwitter;
.super Ljava/lang/Object;


# static fields
.field private static smListener:Lcom/dchoc/idead/social/ISocialListener;


# instance fields
.field private mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/idead/social/SocialTwitter;->smListener:Lcom/dchoc/idead/social/ISocialListener;

    new-instance v0, Lcom/dchoc/idead/tracking/SocialLoginEvent;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialTwitter;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    return-void
.end method


# virtual methods
.method public dummyMethod()V
    .locals 0

    return-void
.end method

.method public isAvailable()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public logicUpdate(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public postToFeed(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialTwitter;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackPostToFeedStarted(I)V

    return-void
.end method

.method public setListener(Lcom/dchoc/idead/social/ISocialListener;)V
    .locals 0

    sput-object p1, Lcom/dchoc/idead/social/SocialTwitter;->smListener:Lcom/dchoc/idead/social/ISocialListener;

    return-void
.end method
