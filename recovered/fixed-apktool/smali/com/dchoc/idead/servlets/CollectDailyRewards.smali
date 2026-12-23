.class public Lcom/dchoc/idead/servlets/CollectDailyRewards;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_RESPONSE_CODE:Ljava/lang/String; = "response_code"


# instance fields
.field private mDay:I

.field private mResponseCode:I


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "CollectDailyRewards"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "response_code"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mResponseCode:I

    :cond_0
    return-void
.end method

.method public init(I)V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/CollectDailyRewards;->clearParameters()V

    iput p1, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mDay:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mResponseCode:I

    return-void
.end method

.method public processResponse()V
    .locals 2

    invoke-super {p0}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->processResponse()V

    iget-object v0, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mResponse:Lcom/dchoc/toolkit/HTTPResponse;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/HTTPResponse;->getResponseCode()I

    move-result v0

    const/16 v1, 0xc8

    if-ne v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mResponseCode:I

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/servlets/CollectDailyRewards;->mDay:I

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addDailyReward(I)V

    :cond_0
    return-void
.end method
