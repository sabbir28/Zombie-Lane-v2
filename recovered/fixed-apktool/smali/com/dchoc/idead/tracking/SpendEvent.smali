.class public Lcom/dchoc/idead/tracking/SpendEvent;
.super Lcom/dchoc/idead/tracking/Event;


# instance fields
.field private mType:I


# direct methods
.method public constructor <init>(I)V
    .locals 2

    const/4 v0, 0x2

    const/4 v1, 0x3

    invoke-direct {p0, v0, p1, v1}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    iput p1, p0, Lcom/dchoc/idead/tracking/SpendEvent;->mType:I

    return-void
.end method


# virtual methods
.method public trackSpend(IIII)V
    .locals 2

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/SpendEvent;->setParameterCSV(II)V

    const/16 v0, 0x12

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/SpendEvent;->setParameterCSV(II)V

    iget v0, p0, Lcom/dchoc/idead/tracking/SpendEvent;->mType:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/SpendEvent;->trackEvent()V

    return-void

    :pswitch_0
    const/16 v0, 0x21

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SpendEvent;->setParameter(II)V

    const/16 v0, 0x20

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/tracking/SpendEvent;->setParameter(II)V

    goto :goto_0

    :pswitch_1
    const/16 v0, 0x1f

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/SpendEvent;->setParameter(II)V

    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/tracking/SpendEvent;->setParameter(II)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
