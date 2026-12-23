.class Lcom/dchoc/Utils/IabHelper$2$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/Utils/IabHelper$2;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/dchoc/Utils/IabHelper$2;

.field final synthetic val$inv_f:Lcom/dchoc/Utils/Inventory;

.field final synthetic val$result_f:Lcom/dchoc/Utils/IabResult;


# direct methods
.method constructor <init>(Lcom/dchoc/Utils/IabHelper$2;Lcom/dchoc/Utils/IabResult;Lcom/dchoc/Utils/Inventory;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/Utils/IabHelper$2$1;->this$1:Lcom/dchoc/Utils/IabHelper$2;

    iput-object p2, p0, Lcom/dchoc/Utils/IabHelper$2$1;->val$result_f:Lcom/dchoc/Utils/IabResult;

    iput-object p3, p0, Lcom/dchoc/Utils/IabHelper$2$1;->val$inv_f:Lcom/dchoc/Utils/Inventory;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/Utils/IabHelper$2$1;->this$1:Lcom/dchoc/Utils/IabHelper$2;

    iget-object v0, v0, Lcom/dchoc/Utils/IabHelper$2;->val$listener:Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener;

    iget-object v1, p0, Lcom/dchoc/Utils/IabHelper$2$1;->val$result_f:Lcom/dchoc/Utils/IabResult;

    iget-object v2, p0, Lcom/dchoc/Utils/IabHelper$2$1;->val$inv_f:Lcom/dchoc/Utils/Inventory;

    invoke-interface {v0, v1, v2}, Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener;->onQueryInventoryFinished(Lcom/dchoc/Utils/IabResult;Lcom/dchoc/Utils/Inventory;)V

    return-void
.end method
