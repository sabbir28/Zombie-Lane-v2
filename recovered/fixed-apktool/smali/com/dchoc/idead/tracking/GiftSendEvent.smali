.class public Lcom/dchoc/idead/tracking/GiftSendEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 3

    const/4 v0, 0x3

    const/16 v1, 0x8

    const/4 v2, 0x5

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/GiftSendEvent;->setParameterCSV(II)V

    if-eqz p2, :cond_0

    const/16 v0, 0x23

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/GiftSendEvent;->setParameter(ILjava/lang/String;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public trackAccept(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/16 v0, 0x1e

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/GiftSendEvent;->setAction(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/GiftSendEvent;->trackEvent()V

    return-void

    :cond_0
    const/16 v0, 0x1f

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/GiftSendEvent;->setAction(I)V

    goto :goto_0
.end method

.method public trackSend()V
    .locals 1

    const/4 v0, 0x5

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/GiftSendEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/GiftSendEvent;->trackEvent()V

    return-void
.end method
