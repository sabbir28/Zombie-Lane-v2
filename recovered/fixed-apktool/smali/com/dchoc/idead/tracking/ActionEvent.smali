.class public Lcom/dchoc/idead/tracking/ActionEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    const/4 v0, 0x2

    const/16 v1, 0x15

    const/4 v2, -0x1

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    return-void
.end method


# virtual methods
.method public setParams(III)V
    .locals 1

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/tracking/ActionEvent;->setAction(I)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/ActionEvent;->setParameterCSV(II)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/tracking/ActionEvent;->setParameterCSV(II)V

    return-void
.end method

.method public trackAction(Z)V
    .locals 1

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/ActionEvent;->setGroup(I)V

    const/16 v0, 0x18

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/ActionEvent;->setType(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/ActionEvent;->trackEvent()V

    return-void

    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/ActionEvent;->setGroup(I)V

    const/16 v0, 0x15

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/ActionEvent;->setType(I)V

    goto :goto_0
.end method
