.class Lcom/dchoc/DCiDead$24;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead;->initHandler()V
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

    iput-object p1, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 6

    const/4 v5, 0x4

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0}, Lcom/dchoc/DCiDead;->removeExistingDialog()V

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0, v2}, Lcom/dchoc/DCiDead;->access$802(Lcom/dchoc/DCiDead;I)I

    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0, v2}, Lcom/dchoc/DCiDead;->showDialog(I)V

    goto :goto_0

    :pswitch_2
    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0, v1}, Lcom/dchoc/DCiDead;->access$802(Lcom/dchoc/DCiDead;I)I

    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0, v1}, Lcom/dchoc/DCiDead;->showDialog(I)V

    goto :goto_0

    :pswitch_3
    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0, v4}, Lcom/dchoc/DCiDead;->access$802(Lcom/dchoc/DCiDead;I)I

    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0, v4}, Lcom/dchoc/DCiDead;->showDialog(I)V

    goto :goto_0

    :pswitch_4
    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0, v3}, Lcom/dchoc/DCiDead;->access$802(Lcom/dchoc/DCiDead;I)I

    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0, v3}, Lcom/dchoc/DCiDead;->showDialog(I)V

    goto :goto_0

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0, v5}, Lcom/dchoc/DCiDead;->access$802(Lcom/dchoc/DCiDead;I)I

    iget-object v0, p0, Lcom/dchoc/DCiDead$24;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0, v5}, Lcom/dchoc/DCiDead;->showDialog(I)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_0
        :pswitch_3
        :pswitch_0
        :pswitch_4
        :pswitch_0
        :pswitch_5
    .end packed-switch
.end method
