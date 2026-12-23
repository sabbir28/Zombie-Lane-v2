.class Lcom/dchoc/AlljoynBridge$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

.field final synthetic val$channelList:Landroid/widget/ListView;


# direct methods
.method constructor <init>(Lcom/dchoc/AlljoynBridge;Landroid/widget/ListView;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AlljoynBridge$2;->this$0:Lcom/dchoc/AlljoynBridge;

    iput-object p2, p0, Lcom/dchoc/AlljoynBridge$2;->val$channelList:Landroid/widget/ListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView",
            "<*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$2;->val$channelList:Landroid/widget/ListView;

    invoke-virtual {v0, p3}, Landroid/widget/ListView;->getItemAtPosition(I)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/AlljoynBridge$2;->this$0:Lcom/dchoc/AlljoynBridge;

    invoke-virtual {v1, v0}, Lcom/dchoc/AlljoynBridge;->useSetChannelName(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$2;->this$0:Lcom/dchoc/AlljoynBridge;

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->useJoinChannel()V

    iget-object v0, p0, Lcom/dchoc/AlljoynBridge$2;->this$0:Lcom/dchoc/AlljoynBridge;

    invoke-static {v0}, Lcom/dchoc/AlljoynBridge;->access$100(Lcom/dchoc/AlljoynBridge;)V

    return-void
.end method
