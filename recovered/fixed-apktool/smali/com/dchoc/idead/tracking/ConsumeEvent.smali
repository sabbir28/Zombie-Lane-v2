.class public Lcom/dchoc/idead/tracking/ConsumeEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x2

    const/16 v1, 0x11

    const/4 v2, 0x3

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    return-void
.end method


# virtual methods
.method public trackConsume(II)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/ConsumeEvent;->setParameterCSV(II)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/ConsumeEvent;->setParameterCSV(II)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/ConsumeEvent;->trackEvent()V

    return-void
.end method
