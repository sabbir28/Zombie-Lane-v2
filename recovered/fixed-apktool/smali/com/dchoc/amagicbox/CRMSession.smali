.class public Lcom/dchoc/amagicbox/CRMSession;
.super Ljava/lang/Object;
.source "CRMSession.java"


# instance fields
.field private appFriends:I

.field private appNeighbors:I

.field private friends:I

.field params:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lcom/dchoc/amagicbox/Constants$EventParameter;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(IIILjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(III",
            "Ljava/util/Map",
            "<",
            "Lcom/dchoc/amagicbox/Constants$EventParameter;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-ltz p1, :cond_1

    :goto_0
    iput p1, p0, Lcom/dchoc/amagicbox/CRMSession;->friends:I

    if-ltz p2, :cond_2

    :goto_1
    iput p2, p0, Lcom/dchoc/amagicbox/CRMSession;->appFriends:I

    iget v1, p0, Lcom/dchoc/amagicbox/CRMSession;->appNeighbors:I

    if-ltz v1, :cond_0

    iget v0, p0, Lcom/dchoc/amagicbox/CRMSession;->appNeighbors:I

    :cond_0
    iput v0, p0, Lcom/dchoc/amagicbox/CRMSession;->appNeighbors:I

    iput-object p4, p0, Lcom/dchoc/amagicbox/CRMSession;->params:Ljava/util/Map;

    return-void

    :cond_1
    move p1, v0

    goto :goto_0

    :cond_2
    move p2, v0

    goto :goto_1
.end method


# virtual methods
.method public getAppFriends()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/CRMSession;->appFriends:I

    return v0
.end method

.method public getAppNeighbors()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/CRMSession;->appNeighbors:I

    return v0
.end method

.method public getFriends()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/CRMSession;->friends:I

    return v0
.end method

.method public getParams()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Lcom/dchoc/amagicbox/Constants$EventParameter;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/dchoc/amagicbox/CRMSession;->params:Ljava/util/Map;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "CRMSession [friends="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/amagicbox/CRMSession;->friends:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", appFriends="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/amagicbox/CRMSession;->appFriends:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", appNeighbors="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/amagicbox/CRMSession;->appNeighbors:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", params="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/amagicbox/CRMSession;->params:Ljava/util/Map;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
