.class Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;->onPurchaseStateChange(Lcom/dchoc/Consts$PurchaseState;Ljava/lang/String;IJLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver$2;->this$1:Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setEvent(I)V

    invoke-static {v1}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setCurrentRequestState(I)V

    sput-boolean v1, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    return-void
.end method
