.class public Lcom/dchoc/idead/servlets/AddNeighborRequest;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_ADDED_NEIGHBOR:Ljava/lang/String; = "added_neighbors"

.field public static final ELEMENT_NEIGHBOR_ID:Ljava/lang/String; = "neighborDcgId"

.field public static final ELEMENT_SUCCESS:Ljava/lang/String; = "success"


# instance fields
.field private mAdded:Z

.field private mAlreadyNeighbor:Z

.field private mNeighborID:Ljava/lang/String;

.field private mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

.field private mSucceed:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v1, 0x0

    const-string v0, "AddNeighborRequest"

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSucceed:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAdded:Z

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "AddNeighborRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 2

    const/4 v1, 0x1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mNeighborID:Ljava/lang/String;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mNeighborID:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v1, :cond_1

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAdded:Z

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAdded:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/social/SocialFriend;->setAdded(Z)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetAccountInformation()V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x1

    const-string v0, "neighborDcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iput-object p3, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mNeighborID:Ljava/lang/String;

    :cond_0
    :goto_0
    const-string v0, "response_code"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "3"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSucceed:Z

    :cond_1
    return-void

    :cond_2
    const-string/jumbo v0, "success"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string/jumbo v0, "true"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSucceed:Z

    goto :goto_0

    :cond_3
    const-string v0, "added_neighbors"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "1"

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAlreadyNeighbor:Z

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/social/SocialFriend;)V
    .locals 3

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->clearParameters()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSocialFriend:Lcom/dchoc/idead/social/SocialFriend;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mNeighborID:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSucceed:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAdded:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAlreadyNeighbor:Z

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFriendCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "1"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_0
    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFriendCode()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFriendCode()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    :goto_1
    const-string v1, "neighbors"

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/idead/servlets/AddNeighborRequest;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "2"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_1
    const-string v1, "6"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getFacebookID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Lcom/dchoc/idead/social/SocialFriend;->getGameCenterID()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    goto :goto_1
.end method

.method public isAdded()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAdded:Z

    return v0
.end method

.method public isAlreadyNeighbor()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mAlreadyNeighbor:Z

    return v0
.end method

.method public isSucceed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AddNeighborRequest;->mSucceed:Z

    return v0
.end method
