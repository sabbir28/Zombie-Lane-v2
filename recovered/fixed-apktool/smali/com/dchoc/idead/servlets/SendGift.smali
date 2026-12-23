.class public Lcom/dchoc/idead/servlets/SendGift;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_SUCCESS:Ljava/lang/String; = "success"


# instance fields
.field private mGift:Lcom/dchoc/idead/player/NeighborGift;

.field private mSucceed:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "SendGift"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 3

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mSucceed:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/player/NeighborGift;->setCountdown(J)V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->setGetTimers()V

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string/jumbo v0, "success"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mSucceed:Z

    :cond_0
    return-void
.end method

.method public init(Lcom/dchoc/idead/player/NeighborGift;)V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/SendGift;->clearParameters()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/SendGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mSucceed:Z

    iget-object v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/SendGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v1

    const-string v2, "neighbors"

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v2, v0}, Lcom/dchoc/idead/servlets/SendGift;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "gift"

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/SendGift;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public isSucceed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/SendGift;->mSucceed:Z

    return v0
.end method
