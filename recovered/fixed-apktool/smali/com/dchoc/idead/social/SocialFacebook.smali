.class public Lcom/dchoc/idead/social/SocialFacebook;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IFacebookResponseListener;


# static fields
.field public static final INITIAL_FRIENDS_CAPACITY:I = 0x20

.field public static final STATE_CONNECT:I = 0x1

.field public static final STATE_GET_APP_FRIENDS:I = 0x3

.field public static final STATE_GET_FRIENDS:I = 0x2

.field public static final STATE_NONE:I = 0x0

.field public static final STATE_POST_TO_FEED:I = 0x4

.field private static smEmptyConnection:Lcom/dchoc/toolkit/EmptyFacebookConnection;


# instance fields
.field private mBindPlatformAccount:Z

.field private mConnected:Z

.field private mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

.field private mListener:Lcom/dchoc/idead/social/ISocialListener;

.field private mPost:I

.field private mPostToFeedResponse:Lcom/dchoc/toolkit/FacebookPostToFeedResponse;

.field private mTargetUserId:Ljava/lang/String;

.field private mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

.field private mUserProfile:Lcom/dchoc/toolkit/UserProfile;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnected:Z

    iput-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    iput-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    iput-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    iput-boolean v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mBindPlatformAccount:Z

    new-instance v0, Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-direct {v0, v2}, Lcom/dchoc/idead/tracking/SocialLoginEvent;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    return-void
.end method

.method private getResponseType(Lcom/dchoc/toolkit/FacebookResponse;)I
    .locals 2

    const/4 v0, 0x1

    instance-of v1, p1, Lcom/dchoc/toolkit/FacebookAppFriendResponse;

    if-eqz v1, :cond_1

    const/4 v0, 0x3

    :cond_0
    :goto_0
    return v0

    :cond_1
    instance-of v1, p1, Lcom/dchoc/toolkit/FacebookFriendResponse;

    if-eqz v1, :cond_2

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    instance-of v1, p1, Lcom/dchoc/toolkit/FacebookPostToFeedResponse;

    if-eqz v1, :cond_0

    const/4 v0, 0x4

    goto :goto_0
.end method

.method private readFriends([Lcom/dchoc/toolkit/UserProfile;Ljava/util/Vector;)Ljava/util/Vector;
    .locals 3

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "readFriends - SocialFacebook : userProfiles.length"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    array-length v2, p1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p1, :cond_0

    const-string v0, "PJ"

    const-string v1, "readFriends - SocialFacebook : userProfiles is not null"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    new-instance v1, Lcom/dchoc/idead/social/SocialFriend;

    aget-object v2, p1, v0

    invoke-direct {v1, v2}, Lcom/dchoc/idead/social/SocialFriend;-><init>(Lcom/dchoc/toolkit/UserProfile;)V

    invoke-virtual {p2, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object p2
.end method

.method private updateUserProfle(Lcom/dchoc/toolkit/UserProfile;)V
    .locals 2

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    iput-object p1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/UserProfile;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Profile;->setName(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/UserProfile;->getPictureUrl()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Profile;->setPictureUrl(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/UserProfile;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/Profile;->setFacebookID(Ljava/lang/String;)V

    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mBindPlatformAccount:Z

    goto :goto_0
.end method


# virtual methods
.method public connect()V
    .locals 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnected:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    const-string v0, "1"

    const-string v0, "1"

    const-string v0, "PJ"

    const-string v1, "connect - SocialFacbook"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "213153175460510"

    const-string v1, "853edd8c02bf665dae3934ab8d47ad79"

    new-instance v1, Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {v1, v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;-><init>(Ljava/lang/String;)V

    iput-object v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v0, p0}, Lcom/dchoc/toolkit/IFacebookConnection;->setFacebookResponseListener(Lcom/dchoc/toolkit/IFacebookResponseListener;)V

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v0}, Lcom/dchoc/toolkit/IFacebookConnection;->login()V

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackStarted()V

    return-void
.end method

.method public getAppFriends()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v0}, Lcom/dchoc/toolkit/IFacebookConnection;->getAppFriends()V

    :cond_0
    return-void
.end method

.method public getFriends()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v0}, Lcom/dchoc/toolkit/IFacebookConnection;->getFriends()V

    :cond_0
    return-void
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/UserProfile;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getUserID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/UserProfile;->getId()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isConnected()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnected:Z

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

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialFacebook;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mBindPlatformAccount:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    if-eqz v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/servlets/BindPlatformAccount;

    const-string v1, "2"

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/UserProfile;->getId()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/social/SocialFacebook;->mUserProfile:Lcom/dchoc/toolkit/UserProfile;

    invoke-virtual {v3}, Lcom/dchoc/toolkit/UserProfile;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/idead/servlets/BindPlatformAccount;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/BindPlatformAccount;->execute()V

    iput-boolean v4, p0, Lcom/dchoc/idead/social/SocialFacebook;->mBindPlatformAccount:Z

    :cond_0
    return v4
.end method

.method public postToFeed(Lcom/dchoc/toolkit/FacebookPost;I)V
    .locals 4

    if-nez p1, :cond_0

    :goto_0
    return-void

    :cond_0
    const-string v0, "PJ"

    const-string v1, "SocialFacebook :: postToFeed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v0, p1}, Lcom/dchoc/toolkit/IFacebookConnection;->postToFeed(Lcom/dchoc/toolkit/FacebookPost;)V

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v0, p2}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackPostToFeedStarted(I)V

    iput p2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mPost:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    if-nez p2, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Friend Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Invite Friend Started"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :goto_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    if-nez p2, :cond_2

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Invite Friend Started"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->INVITE:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Mission FB Post Started"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_1

    :cond_2
    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Mission FB Post Started"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->FEED:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0
.end method

.method public postToInivite(Lcom/dchoc/toolkit/FacebookPost;ILjava/lang/String;)V
    .locals 4

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "PJ"

    const-string v1, "SocialFacebook :: postToInvite"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v0, p1, p3}, Lcom/dchoc/toolkit/IFacebookConnection;->postToInvite(Lcom/dchoc/toolkit/FacebookPost;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v0, p2}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackPostToFeedStarted(I)V

    iput p2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mPost:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    if-nez p2, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Friend Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Invite Friend Started"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    if-nez p2, :cond_0

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Invite Friend Started"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->INVITE:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0
.end method

.method public responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V
    .locals 7

    const/16 v4, 0x20

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookResponse;->getResponseState()I

    move-result v0

    if-eqz v0, :cond_b

    move v0, v1

    :goto_0
    invoke-direct {p0, p1}, Lcom/dchoc/idead/social/SocialFacebook;->getResponseType(Lcom/dchoc/toolkit/FacebookResponse;)I

    move-result v3

    packed-switch v3, :pswitch_data_0

    :cond_0
    :goto_1
    return-void

    :pswitch_0
    if-nez v0, :cond_1

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v2}, Lcom/dchoc/toolkit/IFacebookConnection;->getCurrentUser()Lcom/dchoc/toolkit/UserProfile;

    move-result-object v2

    invoke-direct {p0, v2}, Lcom/dchoc/idead/social/SocialFacebook;->updateUserProfle(Lcom/dchoc/toolkit/UserProfile;)V

    iput-boolean v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnected:Z

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    iget-object v3, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v3}, Lcom/dchoc/toolkit/IFacebookConnection;->getCurrentUser()Lcom/dchoc/toolkit/UserProfile;

    move-result-object v3

    invoke-virtual {v3}, Lcom/dchoc/toolkit/UserProfile;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackCompleted(Ljava/lang/String;)V

    :goto_2
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    invoke-interface {v2, v0, v1}, Lcom/dchoc/idead/social/ISocialListener;->connect(II)V

    goto :goto_1

    :cond_1
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackError()V

    goto :goto_2

    :pswitch_1
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3, v4}, Ljava/util/Vector;-><init>(I)V

    if-nez v0, :cond_3

    check-cast p1, Lcom/dchoc/toolkit/FacebookFriendResponse;

    iget-object v4, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v4}, Lcom/dchoc/toolkit/IFacebookConnection;->getCurrentUser()Lcom/dchoc/toolkit/UserProfile;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/dchoc/idead/social/SocialFacebook;->updateUserProfle(Lcom/dchoc/toolkit/UserProfile;)V

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookFriendResponse;->getFriends()[Lcom/dchoc/toolkit/UserProfile;

    move-result-object v4

    invoke-direct {p0, v4, v3}, Lcom/dchoc/idead/social/SocialFacebook;->readFriends([Lcom/dchoc/toolkit/UserProfile;Ljava/util/Vector;)Ljava/util/Vector;

    iput-boolean v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnected:Z

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v2

    const-string v4, "PJ"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "socialFacebook : get friends : friends length :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    iget-object v4, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v4, v2}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackFriends(I)V

    :cond_3
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    invoke-interface {v2, v0, v3, v1}, Lcom/dchoc/idead/social/ISocialListener;->getFriends(ILjava/util/Vector;I)V

    goto :goto_1

    :pswitch_2
    new-instance v3, Ljava/util/Vector;

    invoke-direct {v3, v4}, Ljava/util/Vector;-><init>(I)V

    if-nez v0, :cond_5

    check-cast p1, Lcom/dchoc/toolkit/FacebookAppFriendResponse;

    iget-object v4, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnection:Lcom/dchoc/toolkit/IFacebookConnection;

    invoke-interface {v4}, Lcom/dchoc/toolkit/IFacebookConnection;->getCurrentUser()Lcom/dchoc/toolkit/UserProfile;

    move-result-object v4

    invoke-direct {p0, v4}, Lcom/dchoc/idead/social/SocialFacebook;->updateUserProfle(Lcom/dchoc/toolkit/UserProfile;)V

    const-string v4, "PJ"

    const-string v5, "SocialFacebook :: Response :: STATE_GET_APP_FRIENDS"

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookAppFriendResponse;->getFriends()[Lcom/dchoc/toolkit/UserProfile;

    move-result-object v4

    invoke-direct {p0, v4, v3}, Lcom/dchoc/idead/social/SocialFacebook;->readFriends([Lcom/dchoc/toolkit/UserProfile;Ljava/util/Vector;)Ljava/util/Vector;

    iput-boolean v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mConnected:Z

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v2

    const-string v4, "PJ"

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v6, "socialFacebook : get app friends : friends length :"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v3}, Ljava/util/Vector;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_4
    iget-object v4, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v4, v2}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackAppFriends(I)V

    :goto_3
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    invoke-interface {v2, v0, v3, v1}, Lcom/dchoc/idead/social/ISocialListener;->getAppFriends(ILjava/util/Vector;I)V

    goto/16 :goto_1

    :cond_5
    const-string v2, "PJ"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Failed to get app friends "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {p1}, Lcom/dchoc/toolkit/FacebookResponse;->getResponseString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3

    :pswitch_3
    if-nez v0, :cond_8

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackPostToFeedCompleted()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mPost:I

    if-nez v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Friend Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Invite Friend Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :goto_4
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mPost:I

    if-nez v1, :cond_7

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Invite Friend Completed"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Recipient PUid"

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->INVITE:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Mission FB Post Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_4

    :cond_7
    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Mission FB Post Completed"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Recipient PUid"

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

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->FEED:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_8
    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTracking:Lcom/dchoc/idead/tracking/SocialLoginEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/SocialLoginEvent;->trackPostToFeedError()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mPost:I

    if-nez v1, :cond_9

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Friend Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Invite Friend Error"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :goto_5
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    iget v1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mPost:I

    if-nez v1, :cond_a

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

    const-string v2, "Error"

    const-string v3, "Invite Friend Error"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_9
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "User Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFacebook;->mTargetUserId:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Mission FB Post Error"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_5

    :cond_a
    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->toString()Ljava/lang/String;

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

    const-string v2, "Error"

    const-string v3, "Mission FB Post Error"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_1

    :cond_b
    move v0, v2

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public setListener(Lcom/dchoc/idead/social/ISocialListener;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/social/SocialFacebook;->mListener:Lcom/dchoc/idead/social/ISocialListener;

    return-void
.end method
