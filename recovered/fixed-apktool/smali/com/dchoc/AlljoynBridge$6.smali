.class Lcom/dchoc/AlljoynBridge$6;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/AlljoynBridge;->createRequestConfirmationDialog()Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/AlljoynBridge;

.field final synthetic val$accept:Landroid/widget/Button;


# direct methods
.method constructor <init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/Button;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AlljoynBridge$6;->this$0:Lcom/dchoc/AlljoynBridge;

    iput-object p2, p0, Lcom/dchoc/AlljoynBridge$6;->val$accept:Landroid/widget/Button;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$6;->val$accept:Landroid/widget/Button;

    if-ne p1, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$6;->this$0:Lcom/dchoc/AlljoynBridge;

    invoke-static {v0}, Lcom/dchoc/AlljoynBridge;->access$300(Lcom/dchoc/AlljoynBridge;)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/AlljoynConnection;->sendConfirmationResponse(I)V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$6;->this$0:Lcom/dchoc/AlljoynBridge;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->setConnectionState(I)V

    :cond_0
    return-void
.end method
