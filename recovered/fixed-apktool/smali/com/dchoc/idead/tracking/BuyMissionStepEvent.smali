.class public Lcom/dchoc/idead/tracking/BuyMissionStepEvent;
.super Lcom/dchoc/idead/tracking/SpendEvent;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lcom/dchoc/idead/tracking/SpendEvent;-><init>(I)V

    const/16 v0, 0xc

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyMissionStepEvent;->setAction(I)V

    return-void
.end method
