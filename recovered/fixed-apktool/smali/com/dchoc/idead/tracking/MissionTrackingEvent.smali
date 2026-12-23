.class public Lcom/dchoc/idead/tracking/MissionTrackingEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    const/4 v0, 0x1

    const/16 v1, 0xa

    const/4 v2, 0x2

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setParameterCSV(II)V

    return-void
.end method


# virtual methods
.method public trackCompleted()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackEvent()V

    return-void
.end method

.method public trackExpired()V
    .locals 1

    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackEvent()V

    return-void
.end method

.method public trackObjectiveCompleted(I)V
    .locals 2

    const/16 v1, 0x12

    invoke-virtual {p0, v1, p1}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setParameterCSV(II)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackEvent()V

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->removeParameter(I)V

    return-void
.end method

.method public trackStarted()V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/MissionTrackingEvent;->trackEvent()V

    return-void
.end method
