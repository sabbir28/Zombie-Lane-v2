.class public Lcom/dchoc/idead/tracking/HireEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x3

    const/16 v1, 0x9

    const/4 v2, 0x6

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    return-void
.end method


# virtual methods
.method public trackHire(Ljava/lang/String;II)V
    .locals 1

    const/16 v0, 0x23

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/HireEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/HireEvent;->setParameterCSV(II)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/HireEvent;->setParameterCSV(II)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/HireEvent;->trackEvent()V

    return-void
.end method
