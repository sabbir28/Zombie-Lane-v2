.class public Lcom/dchoc/ResponseHandler;
.super Ljava/lang/Object;


# static fields
.field private static final TAG:Ljava/lang/String; = "AJ_ResponseHandler"

.field private static sPurchaseObserver:Lcom/dchoc/PurchaseObserver;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/dchoc/PurchaseObserver;
    .locals 1

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    return-object v0
.end method

.method public static buyPageIntentResponse(Landroid/app/PendingIntent;Landroid/content/Intent;)V
    .locals 1

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/PurchaseObserver;->startBuyPageActivity(Landroid/app/PendingIntent;Landroid/content/Intent;)V

    goto :goto_0
.end method

.method public static checkBillingSupportedResponse(Z)V
    .locals 1

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    invoke-virtual {v0, p0}, Lcom/dchoc/PurchaseObserver;->onBillingSupported(Z)V

    :cond_0
    return-void
.end method

.method public static purchaseResponse(Landroid/content/Context;Lcom/dchoc/Consts$PurchaseState;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
    .locals 9

    new-instance v8, Ljava/lang/Thread;

    new-instance v0, Lcom/dchoc/ResponseHandler$1;

    move-object v1, p0

    move-object v2, p3

    move-object v3, p2

    move-object v4, p1

    move-wide v5, p4

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lcom/dchoc/ResponseHandler$1;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/Consts$PurchaseState;JLjava/lang/String;)V

    invoke-direct {v8, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v8}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static declared-synchronized register(Lcom/dchoc/PurchaseObserver;)V
    .locals 2

    const-class v0, Lcom/dchoc/ResponseHandler;

    monitor-enter v0

    :try_start_0
    sput-object p0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1
.end method

.method public static responseCodeReceived(Landroid/content/Context;Lcom/dchoc/BillingService$RequestPurchase;Lcom/dchoc/Consts$ResponseCode;)V
    .locals 1

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/PurchaseObserver;->onRequestPurchaseResponse(Lcom/dchoc/BillingService$RequestPurchase;Lcom/dchoc/Consts$ResponseCode;)V

    :cond_0
    return-void
.end method

.method public static responseCodeReceived(Landroid/content/Context;Lcom/dchoc/BillingService$RestoreTransactions;Lcom/dchoc/Consts$ResponseCode;)V
    .locals 1

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/PurchaseObserver;->onRestoreTransactionsResponse(Lcom/dchoc/BillingService$RestoreTransactions;Lcom/dchoc/Consts$ResponseCode;)V

    :cond_0
    return-void
.end method

.method public static declared-synchronized unregister(Lcom/dchoc/PurchaseObserver;)V
    .locals 3

    const-class v1, Lcom/dchoc/ResponseHandler;

    monitor-enter v1

    :try_start_0
    const-string v0, "AJ_ResponseHandler"

    const-string v2, "register"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/ResponseHandler;->sPurchaseObserver:Lcom/dchoc/PurchaseObserver;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
