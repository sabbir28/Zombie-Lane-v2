.class public Lcom/dchoc/idead/tracking/SessionStartEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>()V
    .locals 2

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p0, v0, v0, v0}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const/16 v0, 0x13

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SessionStartEvent;->setParameter(II)V

    const/16 v0, 0x14

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SessionStartEvent;->setParameter(II)V

    const/16 v0, 0x15

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SessionStartEvent;->setParameter(II)V

    const/16 v0, 0x16

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SessionStartEvent;->setParameter(II)V

    return-void
.end method
