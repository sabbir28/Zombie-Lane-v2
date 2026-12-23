.class public Lcom/dchoc/idead/tracking/TutorialTrackingEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>(I)V
    .locals 3

    const/4 v0, 0x1

    const/16 v1, 0xc

    const/16 v2, 0x8

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->setStep(I)V

    return-void
.end method


# virtual methods
.method public setStep(I)V
    .locals 2

    const/16 v0, 0x11

    sget-object v1, Lcom/dchoc/idead/tutorial/TutorialFlow;->TUTORIAL_STEPS:[Ljava/lang/String;

    aget-object v1, v1, p1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->setParameter(II)V

    return-void
.end method

.method public trackCompleted()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->trackEvent()V

    return-void
.end method

.method public trackStarted()V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/TutorialTrackingEvent;->trackEvent()V

    return-void
.end method
