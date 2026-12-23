.class public Lcom/dchoc/idead/social/SocialFriend;
.super Ljava/lang/Object;


# static fields
.field public static final INVALID_FRIENDCODE:I = -0x1


# instance fields
.field private mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

.field private mAdded:Z

.field private mFacebookID:Ljava/lang/String;

.field private mFriendCode:Ljava/lang/String;

.field private mGameCenterID:Ljava/lang/String;

.field private mName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/UserProfile;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/UserProfile;->getName()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mName:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/toolkit/UserProfile;->getId()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    new-instance v0, Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAdded:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mName:Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    new-instance v0, Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAdded:Z

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    iput-object p1, p0, Lcom/dchoc/idead/social/SocialFriend;->mName:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    iput-object p2, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    new-instance v0, Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAdded:Z

    return-void
.end method


# virtual methods
.method public compare(Lcom/dchoc/idead/social/SocialFriend;)Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p1, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    iget-object v3, p1, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move v0, v1

    goto :goto_0

    :cond_2
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, p1, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    iget-object v3, p1, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v0, v1

    goto :goto_0

    :cond_3
    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    const-string v3, ""

    if-eq v2, v3, :cond_0

    iget-object v2, p1, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    iget-object v3, p1, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    goto :goto_0
.end method

.method public getFacebookID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    return-object v0
.end method

.method public getFriendCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    return-object v0
.end method

.method public getGameCenterID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public invite()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/social/SocialFriend;->isInviting()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->init(Lcom/dchoc/idead/social/SocialFriend;)V

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->execute()V

    goto :goto_0
.end method

.method public isAdded()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAdded:Z

    return v0
.end method

.method public isAlreadyNeighbor()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isResponseRecieved()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isAlreadyNeighbor()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFromFacebook()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFacebookID:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFromFriendcode()Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mFriendCode:Ljava/lang/String;

    const-string v1, ""

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isFromGameCenter()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mGameCenterID:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInviteAdded()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isResponseRecieved()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInviteFailed()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isResponseRecieved()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isSucceed()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isInviting()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/social/SocialFriend;->mAddNeighbor:Lcom/dchoc/idead/servlets/AddNeighborRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->isWaitingForResponse()Z

    move-result v0

    return v0
.end method

.method public setAdded(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/social/SocialFriend;->mAdded:Z

    return-void
.end method
