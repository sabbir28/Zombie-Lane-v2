.class Lcom/dchoc/DCiDead$20;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/Utils/IabHelper$OnIabSetupFinishedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead;->initLibrary()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$20;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIabSetupFinished(Lcom/dchoc/Utils/IabResult;)V
    .locals 3

    const-string v0, "PJ"

    const-string v1, "Setup finished."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->isSuccess()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "**** result Error: Problem setting up in-app billing: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "Setup successful. Querying inventory."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->googleSetupSuccessful:Z

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v1, Lcom/dchoc/DCiDead;->mGotInventoryListener:Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener;

    invoke-virtual {v0, v1}, Lcom/dchoc/Utils/IabHelper;->queryInventoryAsync(Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener;)V

    goto :goto_0
.end method
