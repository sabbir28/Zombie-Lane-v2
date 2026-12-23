.class public Lcom/dchoc/idead/tracking/VisitingEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/16 v1, 0x19

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    return-void
.end method


# virtual methods
.method public trackCompleted()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackEvent()V

    return-void
.end method

.method public trackError()V
    .locals 1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackEvent()V

    return-void
.end method

.method public trackLoaded()V
    .locals 1

    const/16 v0, 0x21

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackEvent()V

    return-void
.end method

.method public trackStarted(ZLjava/lang/String;)V
    .locals 2

    const/16 v1, 0x23

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->setAction(I)V

    if-eqz p1, :cond_0

    const/16 v0, 0x1a

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->setType(I)V

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/tracking/VisitingEvent;->removeParameter(I)V

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackEvent()V

    return-void

    :cond_0
    const/16 v0, 0x19

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->setType(I)V

    invoke-virtual {p0, v1, p2}, Lcom/dchoc/idead/tracking/VisitingEvent;->setParameter(ILjava/lang/String;)V

    goto :goto_0
.end method
