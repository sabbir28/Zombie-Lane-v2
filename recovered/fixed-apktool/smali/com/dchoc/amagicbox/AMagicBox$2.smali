.class Lcom/dchoc/amagicbox/AMagicBox$2;
.super Ljava/lang/Object;
.source "AMagicBox.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/amagicbox/AMagicBox;->stopFedEnqueueThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/amagicbox/AMagicBox;


# direct methods
.method constructor <init>(Lcom/dchoc/amagicbox/AMagicBox;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/amagicbox/AMagicBox$2;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    sget-boolean v0, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v0, :cond_0

    const-string v0, "aMagicBox"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$2;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMagicBox;->access$200(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/os/HandlerThread;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/HandlerThread;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " is quitting.."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_0
    iget-object v0, p0, Lcom/dchoc/amagicbox/AMagicBox$2;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v0}, Lcom/dchoc/amagicbox/AMagicBox;->access$200(Lcom/dchoc/amagicbox/AMagicBox;)Landroid/os/HandlerThread;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    return-void
.end method
