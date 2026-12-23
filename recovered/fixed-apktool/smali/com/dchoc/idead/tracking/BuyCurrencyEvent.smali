.class public Lcom/dchoc/idead/tracking/BuyCurrencyEvent;
.super Lcom/dchoc/idead/tracking/Event;


# static fields
.field private static final CASH_STRING:Ljava/lang/String; = "cash"

.field private static final COINS_STRING:Ljava/lang/String; = "coins"

.field public static final CURRENCY_CASH:I = 0x0

.field public static final CURRENCY_COINS:I = 0x1


# instance fields
.field private mCurrency:Ljava/lang/String;

.field private mPrice:I

.field private mProductType:I


# direct methods
.method public constructor <init>(Ljava/lang/String;III)V
    .locals 4

    const/16 v3, 0x12

    const/4 v0, 0x2

    const/4 v1, 0x5

    const/4 v2, 0x3

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(ILjava/lang/String;)V

    iput p2, p0, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->mProductType:I

    if-nez p2, :cond_0

    const-string v0, "cash"

    invoke-virtual {p0, v3, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0xd

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setType(I)V

    const/16 v0, 0x20

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    const/16 v0, 0x21

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    :goto_0
    const/16 v0, 0x22

    div-int/lit8 v1, p4, 0xa

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    iput p4, p0, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->mPrice:I

    return-void

    :cond_0
    const-string v0, "coins"

    invoke-virtual {p0, v3, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(ILjava/lang/String;)V

    const/16 v0, 0xe

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setType(I)V

    const/16 v0, 0x1e

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    const/16 v0, 0x1f

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    goto :goto_0
.end method

.method private updateBalance()V
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->mProductType:I

    if-nez v0, :cond_0

    const/16 v0, 0x21

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    :goto_0
    return-void

    :cond_0
    const/16 v0, 0x1f

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setParameter(II)V

    goto :goto_0
.end method


# virtual methods
.method public trackCancelled()V
    .locals 1

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackEvent()V

    return-void
.end method

.method public trackCompleted()V
    .locals 1

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setAction(I)V

    invoke-direct {p0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->updateBalance()V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackEvent()V

    return-void
.end method

.method public trackError()V
    .locals 1

    const/16 v0, 0xa

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackEvent()V

    return-void
.end method

.method public trackStarted()V
    .locals 1

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/BuyCurrencyEvent;->trackEvent()V

    return-void
.end method
