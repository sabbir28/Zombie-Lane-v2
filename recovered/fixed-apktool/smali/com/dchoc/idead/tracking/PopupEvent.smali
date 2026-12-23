.class public Lcom/dchoc/idead/tracking/PopupEvent;
.super Lcom/dchoc/idead/tracking/WindowEvent;


# static fields
.field public static final POPOUP_OO_AMMO:I = 0x1

.field public static final POPOUP_OO_BOUGHT_CASH:I = 0x4

.field public static final POPOUP_OO_BOUGHT_COINS:I = 0x5

.field public static final POPOUP_OO_CASH:I = 0x3

.field public static final POPOUP_OO_COINS:I = 0x2

.field public static final POPOUP_OO_ENERGY:I

.field private static final POPUP_NAMES:[Ljava/lang/String;


# instance fields
.field private mPopup:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "OutOfEnergy"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "OutOfAmmo"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "OutOfCoins"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "OutOfCash"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "BoughtCash"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "BoughCoins"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/tracking/PopupEvent;->POPUP_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/idead/tracking/WindowEvent;-><init>()V

    iput p1, p0, Lcom/dchoc/idead/tracking/PopupEvent;->mPopup:I

    return-void
.end method


# virtual methods
.method public trackBuy()V
    .locals 1

    const/16 v0, 0xf

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/PopupEvent;->setAction(I)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/PopupEvent;->trackEvent()V

    return-void
.end method

.method public trackBuyProduct(I)V
    .locals 1

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/PopupEvent;->setParameterCSV(II)V

    invoke-virtual {p0}, Lcom/dchoc/idead/tracking/PopupEvent;->trackBuy()V

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/PopupEvent;->removeParameter(I)V

    return-void
.end method

.method public trackShown()V
    .locals 2

    sget-object v0, Lcom/dchoc/idead/tracking/PopupEvent;->POPUP_NAMES:[Ljava/lang/String;

    iget v1, p0, Lcom/dchoc/idead/tracking/PopupEvent;->mPopup:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/PopupEvent;->trackShown(Ljava/lang/String;)V

    return-void
.end method

.method public trackSkipped()V
    .locals 2

    sget-object v0, Lcom/dchoc/idead/tracking/PopupEvent;->POPUP_NAMES:[Ljava/lang/String;

    iget v1, p0, Lcom/dchoc/idead/tracking/PopupEvent;->mPopup:I

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/tracking/PopupEvent;->trackShown(Ljava/lang/String;)V

    return-void
.end method
