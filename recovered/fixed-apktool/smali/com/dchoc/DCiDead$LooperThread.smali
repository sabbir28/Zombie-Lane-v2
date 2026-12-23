.class Lcom/dchoc/DCiDead$LooperThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LooperThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead;


# direct methods
.method private constructor <init>(Lcom/dchoc/DCiDead;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$LooperThread;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "GoogleInAppPurchase$LooperThread.run"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Landroid/os/Looper;->prepare()V

    iget-object v0, p0, Lcom/dchoc/DCiDead$LooperThread;->this$0:Lcom/dchoc/DCiDead;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, v0, Lcom/dchoc/DCiDead;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/dchoc/DCiDead$LooperThread;->this$0:Lcom/dchoc/DCiDead;

    new-instance v1, Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;

    iget-object v2, p0, Lcom/dchoc/DCiDead$LooperThread;->this$0:Lcom/dchoc/DCiDead;

    iget-object v3, p0, Lcom/dchoc/DCiDead$LooperThread;->this$0:Lcom/dchoc/DCiDead;

    iget-object v3, v3, Lcom/dchoc/DCiDead;->mHandler:Landroid/os/Handler;

    invoke-direct {v1, v2, v3}, Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;-><init>(Lcom/dchoc/DCiDead;Landroid/os/Handler;)V

    iput-object v1, v0, Lcom/dchoc/DCiDead;->mGoogleInAppPurchaseObserver:Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;

    iget-object v0, p0, Lcom/dchoc/DCiDead$LooperThread;->this$0:Lcom/dchoc/DCiDead;

    iget-object v0, v0, Lcom/dchoc/DCiDead;->mGoogleInAppPurchaseObserver:Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;

    invoke-static {v0}, Lcom/dchoc/ResponseHandler;->register(Lcom/dchoc/PurchaseObserver;)V

    new-instance v0, Lcom/dchoc/BillingService;

    invoke-direct {v0}, Lcom/dchoc/BillingService;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mBillingService:Lcom/dchoc/BillingService;

    sget-object v0, Lcom/dchoc/DCiDead;->mBillingService:Lcom/dchoc/BillingService;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/BillingService;->setContext(Landroid/content/Context;)V

    sget-object v0, Lcom/dchoc/DCiDead;->mBillingService:Lcom/dchoc/BillingService;

    invoke-virtual {v0}, Lcom/dchoc/BillingService;->checkBillingSupported()Z

    move-result v0

    sput-boolean v0, Lcom/dchoc/DCiDead;->isMarketBillingSupported:Z

    :try_start_0
    invoke-static {}, Landroid/os/Looper;->loop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method
