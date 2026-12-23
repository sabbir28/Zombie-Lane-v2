.class public Lcom/dchoc/idead/tracking/MenuOpenedEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0xb

    const/16 v2, 0x9

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/MenuOpenedEvent;->setParameter(ILjava/lang/String;)V

    return-void
.end method
