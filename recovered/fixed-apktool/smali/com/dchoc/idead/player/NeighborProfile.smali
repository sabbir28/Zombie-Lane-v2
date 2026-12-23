.class public Lcom/dchoc/idead/player/NeighborProfile;
.super Lcom/dchoc/idead/player/Profile;


# static fields
.field public static final INITIAL_ACTIONS_CAPACITY:I = 0x5

.field public static final INITIAL_GIFTS_CAPACITY:I = 0x5

.field public static final STATUS_ACCEPTED:I = 0x1

.field public static final STATUS_INVALID:I = -0x1


# instance fields
.field private mAcceptActions:Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;

.field private mActions:Ljava/util/Vector;

.field private mActionsLeft:I

.field private mActionsTime:J

.field private mGifts:Ljava/util/Vector;

.field private mHired:Z

.field private mStatus:I

.field private mWifiFriend:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IIZ)V
    .locals 3

    const/4 v2, 0x5

    const/4 v1, 0x0

    invoke-direct {p0, p1, p4}, Lcom/dchoc/idead/player/Profile;-><init>(Ljava/lang/String;I)V

    iput-object p2, p0, Lcom/dchoc/idead/player/NeighborProfile;->mUserID:Ljava/lang/String;

    iput p3, p0, Lcom/dchoc/idead/player/NeighborProfile;->mStatus:I

    new-instance v0, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mAcceptActions:Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-direct {p0}, Lcom/dchoc/idead/player/NeighborProfile;->loadDefaultGifts()V

    iput-boolean v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mHired:Z

    iput v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    iput v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mLevel:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsTime:J

    iput-boolean p5, p0, Lcom/dchoc/idead/player/NeighborProfile;->mWifiFriend:Z

    return-void
.end method

.method private loadDefaultGifts()V
    .locals 6

    const-wide/16 v3, -0x1

    const/4 v5, 0x1

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getGift0()[I

    move-result-object v0

    const/4 v1, 0x0

    aget v0, v0, v1

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    if-eqz v2, :cond_0

    new-instance v0, Lcom/dchoc/idead/player/NeighborGift;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getGift1()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    if-eqz v2, :cond_1

    new-instance v0, Lcom/dchoc/idead/player/NeighborGift;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getGift2()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v0, Lcom/dchoc/idead/player/NeighborGift;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getGift3()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    if-eqz v2, :cond_3

    new-instance v0, Lcom/dchoc/idead/player/NeighborGift;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_3
    return-void
.end method


# virtual methods
.method public acceptActions(Z)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mAcceptActions:Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->init(Lcom/dchoc/idead/player/NeighborProfile;Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mAcceptActions:Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->execute()V

    goto :goto_0
.end method

.method public addAction(Lcom/dchoc/idead/actions/ActionTarget;)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/actions/ActionTarget;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-eq v0, p0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, p1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public compare(Lcom/dchoc/idead/player/NeighborProfile;)Z
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mUserID:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mUserID:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public compare(Lcom/dchoc/idead/social/SocialFriend;)Z
    .locals 3

    const/4 v0, 0x1

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mFacebookID:Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mFacebookID:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGameCenterID:Ljava/lang/String;

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getGameCenterID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGameCenterID:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getGameCenterID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public decreaseActionsLeft(I)V
    .locals 2

    if-lez p1, :cond_1

    iget v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    if-lt v0, p1, :cond_1

    iget v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsTime:J

    :cond_0
    iget v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    :cond_1
    return-void
.end method

.method public getAction(J)Lcom/dchoc/idead/actions/ActionTarget;
    .locals 5

    const/4 v2, 0x0

    const-wide/16 v0, -0x1

    cmp-long v0, p1, v0

    if-nez v0, :cond_1

    move-object v0, v2

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    move v1, v0

    :goto_1
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getID()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-eqz v3, :cond_0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    goto :goto_0
.end method

.method public getActions()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    return-object v0
.end method

.method public getActionsLeft()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    return v0
.end method

.method public getActionsTime()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsTime:J

    return-wide v0
.end method

.method public getGift(I)Lcom/dchoc/idead/player/NeighborGift;
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/GiftItem;->getID()I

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

.method public getGifts()Ljava/util/Vector;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mStatus:I

    return v0
.end method

.method public hasActions()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasPendingActions()Z
    .locals 4

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->isHired()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getStatus()I

    move-result v0

    if-nez v0, :cond_1

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public isAcceptingActions()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mAcceptActions:Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AcceptNeighborActionsRequest;->isWaitingForResponse()Z

    move-result v0

    return v0
.end method

.method public isHired()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mHired:Z

    return v0
.end method

.method public isWifiFriend()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mWifiFriend:Z

    return v0
.end method

.method public popAction()Lcom/dchoc/idead/actions/ActionTarget;
    .locals 5

    const/4 v2, 0x0

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/actions/ActionTarget;

    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getStatus()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget-object v2, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    :goto_1
    return-object v0

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/idead/actions/ActionTarget;->getStatus()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActions:Ljava/util/Vector;

    invoke-static {v1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(ILjava/util/Vector;)V

    move-object v0, v2

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    move-object v0, v2

    goto :goto_1
.end method

.method public setActionsLeft(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsLeft:I

    return-void
.end method

.method public setActionsTime(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mActionsTime:J

    return-void
.end method

.method public setHired(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mHired:Z

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mStatus:I

    return-void
.end method

.method public setWifiFriend(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mWifiFriend:Z

    return-void
.end method

.method public updateGifts()V
    .locals 7

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->getGift0()[I

    move-result-object v3

    const/4 v1, 0x0

    const/4 v0, 0x0

    :goto_0
    array-length v2, v3

    if-ge v0, v2, :cond_3

    aget v1, v3, v0

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->getGift(I)Lcom/dchoc/idead/player/NeighborGift;

    move-result-object v1

    if-eqz v1, :cond_1

    move-object v6, v1

    :goto_1
    array-length v0, v3

    add-int/lit8 v0, v0, -0x1

    :goto_2
    if-ltz v0, :cond_0

    aget v1, v3, v0

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/GiftItem;->isLockedByLevel()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v2}, Lcom/dchoc/idead/items/GiftItem;->isLockedByMission()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v6}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v0

    if-eq v2, v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/player/NeighborGift;

    const-wide/16 v3, -0x1

    const/4 v5, 0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    iget-object v2, p0, Lcom/dchoc/idead/player/NeighborProfile;->mGifts:Ljava/util/Vector;

    invoke-virtual {v2, v6}, Ljava/util/Vector;->indexOf(Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v1, v0, v2}, Ljava/util/Vector;->setElementAt(Ljava/lang/Object;I)V

    :cond_0
    return-void

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_3
    move-object v6, v1

    goto :goto_1
.end method
