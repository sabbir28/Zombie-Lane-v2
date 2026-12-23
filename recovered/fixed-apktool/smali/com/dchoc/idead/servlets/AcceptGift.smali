.class public Lcom/dchoc/idead/servlets/AcceptGift;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_SUCCESS:Ljava/lang/String; = "success"


# instance fields
.field private mAccept:Z

.field private mGift:Lcom/dchoc/idead/player/NeighborGift;

.field private mSucceed:Z


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "AcceptGift"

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
    .locals 2

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mSucceed:Z

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mAccept:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {v1, v0}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x3

    goto :goto_0
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string/jumbo v0, "success"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mSucceed:Z

    :cond_0
    return-void

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public init(Lcom/dchoc/idead/player/NeighborGift;Z)V
    .locals 3

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/AcceptGift;->clearParameters()V

    iput-object p1, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    iput-boolean p2, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mAccept:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mSucceed:Z

    iget-object v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborGift;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mGift:Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v1}, Lcom/dchoc/idead/player/NeighborGift;->getGiftItem()Lcom/dchoc/idead/items/GiftItem;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;

    const-string v1, ","

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    const-string v0, "gifts"

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/AcceptGift;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    if-nez p2, :cond_0

    const-string v0, "cancel"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/AcceptGift;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public isSucceed()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/AcceptGift;->mSucceed:Z

    return v0
.end method
