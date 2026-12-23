.class Lcom/dchoc/DCiDead$AlljoynHandler$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$AlljoynHandler;->createTextBox()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead$AlljoynHandler;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$AlljoynHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$AlljoynHandler$3;->this$0:Lcom/dchoc/DCiDead$AlljoynHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler$3;->this$0:Lcom/dchoc/DCiDead$AlljoynHandler;

    invoke-static {v0}, Lcom/dchoc/DCiDead$AlljoynHandler;->access$1100(Lcom/dchoc/DCiDead$AlljoynHandler;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->access$1002(Ljava/lang/String;)Ljava/lang/String;

    const-string v0, "AJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "name entered "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/DCiDead;->access$1000()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/DCiDead;->access$1000()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/DCiDead;->access$1200()V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler$3;->this$0:Lcom/dchoc/DCiDead$AlljoynHandler;

    invoke-static {v0}, Lcom/dchoc/DCiDead$AlljoynHandler;->access$1300(Lcom/dchoc/DCiDead$AlljoynHandler;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler$3;->this$0:Lcom/dchoc/DCiDead$AlljoynHandler;

    invoke-static {v0}, Lcom/dchoc/DCiDead$AlljoynHandler;->access$1300(Lcom/dchoc/DCiDead$AlljoynHandler;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    :cond_0
    return-void
.end method
