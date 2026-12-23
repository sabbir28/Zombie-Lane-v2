.class public Lcom/dchoc/idead/servlets/AddNeighborsRequest;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_NEIGHBOR_ID:Ljava/lang/String; = "neighborDcgId"

.field public static final ELEMENT_SUCCESS:Ljava/lang/String; = "success"

.field public static final INITIAL_FRIENDS_CAPACITY:I = 0x10


# instance fields
.field private mNeighborIDs:Ljava/util/Vector;

.field private mSocialFriends:Ljava/util/Vector;

.field private mSucceed:Z


# direct methods
.method public constructor <init>()V
    .locals 3

    const/16 v2, 0x10

    const/4 v1, 0x0

    const-string v0, "AddNeighborRequest"

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSucceed:Z

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSocialFriends:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v2}, Ljava/util/Vector;-><init>(I)V

    iput-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mNeighborIDs:Ljava/util/Vector;

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 6

    const/4 v3, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSucceed:Z

    if-eqz v0, :cond_4

    move v2, v3

    :goto_0
    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mNeighborIDs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mNeighborIDs:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mNeighborIDs:Ljava/util/Vector;

    add-int/lit8 v4, v2, 0x1

    invoke-virtual {v1, v4}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    move v4, v2

    :goto_1
    iget-object v2, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSocialFriends:Ljava/util/Vector;

    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v3, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSocialFriends:Ljava/util/Vector;

    invoke-virtual {v2, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/dchoc/idead/social/SocialFriend;

    const-string v5, "2"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :cond_0
    :goto_2
    add-int/lit8 v2, v4, 0x1

    move v4, v2

    goto :goto_1

    :cond_1
    const-string v5, "6"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFriend;->getGameCenterID()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_2
    add-int/lit8 v0, v4, 0x2

    move v2, v0

    goto :goto_0

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetAccountInformation()V

    :cond_4
    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "neighborDcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string/jumbo v0, "success"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string/jumbo v0, "true"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSucceed:Z

    goto :goto_0
.end method

.method public init(Ljava/util/Vector;)V
    .locals 4

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->clearParameters()V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mNeighborIDs:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSocialFriends:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSucceed:Z

    move v0, v1

    :goto_1
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v2

    if-ge v0, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSocialFriends:Ljava/util/Vector;

    invoke-virtual {p1, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_2
    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    :goto_2
    invoke-virtual {p1}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_6

    invoke-virtual {p1, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/social/SocialFriend;

    const/4 v2, 0x1

    if-lt v1, v2, :cond_3

    const-string/jumbo v2, "|"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :cond_3
    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_4

    const-string v2, "2"

    :goto_3
    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v2, ","

    invoke-virtual {v3, v2}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v0

    :goto_4
    invoke-virtual {v3, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4
    const-string v2, "6"

    goto :goto_3

    :cond_5
    invoke-virtual {v0}, Lcom/dchoc/idead/social/SocialFriend;->getGameCenterID()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_6
    const-string v0, "neighbors"

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public isSucceed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborsRequest;->mSucceed:Z

    return v0
.end method
