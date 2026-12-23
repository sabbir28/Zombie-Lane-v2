.class public Lcom/dchoc/idead/tracking/WindowEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    const/16 v1, 0x13

    const/16 v2, 0xd

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    return-void
.end method


# virtual methods
.method public trackClose(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/WindowEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/WindowEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/WindowEvent;->trackEvent()V

    return-void
.end method

.method public trackShown(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/WindowEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/WindowEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/WindowEvent;->trackEvent()V

    return-void
.end method

.method public trackSkipped(Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/WindowEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/WindowEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/WindowEvent;->trackEvent()V

    return-void
.end method

.method public trackTab(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/WindowEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/WindowEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0x13

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/WindowEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/WindowEvent;->trackEvent()V

    return-void
.end method
