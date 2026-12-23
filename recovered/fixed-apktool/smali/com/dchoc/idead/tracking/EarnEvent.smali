.class public Lcom/dchoc/idead/tracking/EarnEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x2

    const/4 v1, 0x4

    const/16 v2, 0x14

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    return-void
.end method


# virtual methods
.method public trackEarn(III)V
    .locals 2

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/EarnEvent;->setParameterCSV(II)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/EarnEvent;->setParameterCSV(II)V

    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/tracking/EarnEvent;->setParameter(II)V

    const/16 v0, 0x1f

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/EarnEvent;->setParameter(II)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/EarnEvent;->trackEvent()V

    return-void
.end method
