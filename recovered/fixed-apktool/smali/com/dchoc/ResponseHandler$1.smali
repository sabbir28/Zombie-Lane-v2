.class final Lcom/dchoc/ResponseHandler$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/ResponseHandler;->purchaseResponse(Landroid/content/Context;Lcom/dchoc/Consts$PurchaseState;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$developerPayload:Ljava/lang/String;

.field final synthetic val$orderId:Ljava/lang/String;

.field final synthetic val$productId:Ljava/lang/String;

.field final synthetic val$purchaseState:Lcom/dchoc/Consts$PurchaseState;

.field final synthetic val$purchaseTime:J


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/Consts$PurchaseState;JLjava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/ResponseHandler$1;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/dchoc/ResponseHandler$1;->val$orderId:Ljava/lang/String;

    iput-object p3, p0, Lcom/dchoc/ResponseHandler$1;->val$productId:Ljava/lang/String;

    iput-object p4, p0, Lcom/dchoc/ResponseHandler$1;->val$purchaseState:Lcom/dchoc/Consts$PurchaseState;

    iput-wide p5, p0, Lcom/dchoc/ResponseHandler$1;->val$purchaseTime:J

    iput-object p7, p0, Lcom/dchoc/ResponseHandler$1;->val$developerPayload:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    new-instance v0, Lcom/dchoc/PurchaseDatabase;

    iget-object v1, p0, Lcom/dchoc/ResponseHandler$1;->val$context:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/dchoc/PurchaseDatabase;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/dchoc/ResponseHandler$1;->val$orderId:Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/ResponseHandler$1;->val$productId:Ljava/lang/String;

    iget-object v3, p0, Lcom/dchoc/ResponseHandler$1;->val$purchaseState:Lcom/dchoc/Consts$PurchaseState;

    iget-wide v4, p0, Lcom/dchoc/ResponseHandler$1;->val$purchaseTime:J

    iget-object v6, p0, Lcom/dchoc/ResponseHandler$1;->val$developerPayload:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/PurchaseDatabase;->updatePurchase(Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/Consts$PurchaseState;JLjava/lang/String;)I

    move-result v3

    invoke-virtual {v0}, Lcom/dchoc/PurchaseDatabase;->close()V

    const-class v7, Lcom/dchoc/ResponseHandler;

    monitor-enter v7

    :try_start_0
    invoke-static {}, Lcom/dchoc/ResponseHandler;->access$000()Lcom/dchoc/PurchaseObserver;

    move-result-object v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_GOOGLE_ANALYTICS:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->purchaseInfo:Lcom/dchoc/PurchaseObject;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->purchaseInfo:Lcom/dchoc/PurchaseObject;

    iget-object v1, p0, Lcom/dchoc/ResponseHandler$1;->val$orderId:Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/ResponseHandler$1;->val$productId:Ljava/lang/String;

    const/4 v4, 0x1

    invoke-virtual {v0, v1, v2, v4}, Lcom/dchoc/PurchaseObject;->collectPurchaseInfo(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    invoke-static {}, Lcom/dchoc/ResponseHandler;->access$000()Lcom/dchoc/PurchaseObserver;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/ResponseHandler$1;->val$purchaseState:Lcom/dchoc/Consts$PurchaseState;

    iget-object v2, p0, Lcom/dchoc/ResponseHandler$1;->val$productId:Ljava/lang/String;

    iget-wide v4, p0, Lcom/dchoc/ResponseHandler$1;->val$purchaseTime:J

    iget-object v6, p0, Lcom/dchoc/ResponseHandler$1;->val$developerPayload:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lcom/dchoc/PurchaseObserver;->postPurchaseStateChange(Lcom/dchoc/Consts$PurchaseState;Ljava/lang/String;IJLjava/lang/String;)V

    :cond_1
    monitor-exit v7

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
