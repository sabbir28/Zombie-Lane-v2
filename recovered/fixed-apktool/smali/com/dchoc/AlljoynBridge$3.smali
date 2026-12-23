.class Lcom/dchoc/AlljoynBridge$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/AlljoynBridge;->createPlayerListDialog()Landroid/app/Dialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/AlljoynBridge;


# direct methods
.method constructor <init>(Lcom/dchoc/AlljoynBridge;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AlljoynBridge$3;->this$0:Lcom/dchoc/AlljoynBridge;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$3;->this$0:Lcom/dchoc/AlljoynBridge;

    invoke-static {v0}, Lcom/dchoc/AlljoynBridge;->access$100(Lcom/dchoc/AlljoynBridge;)V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$3;->this$0:Lcom/dchoc/AlljoynBridge;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->setConnectionState(I)V

    return-void
.end method
