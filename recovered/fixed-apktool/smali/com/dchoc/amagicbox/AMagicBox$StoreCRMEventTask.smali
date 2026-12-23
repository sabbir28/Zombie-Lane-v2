.class Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;
.super Ljava/lang/Object;
.source "AMagicBox.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/AMagicBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "StoreCRMEventTask"
.end annotation


# instance fields
.field private evt:Lcom/dchoc/amagicbox/Event;

.field final synthetic this$0:Lcom/dchoc/amagicbox/AMagicBox;


# direct methods
.method public constructor <init>(Lcom/dchoc/amagicbox/AMagicBox;Lcom/dchoc/amagicbox/Event;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;->evt:Lcom/dchoc/amagicbox/Event;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    :try_start_0
    iget-object v1, p0, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;->this$0:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-static {v1}, Lcom/dchoc/amagicbox/AMagicBox;->access$500(Lcom/dchoc/amagicbox/AMagicBox;)Lcom/dchoc/amagicbox/EventsQueue;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;->evt:Lcom/dchoc/amagicbox/Event;

    invoke-virtual {v1, v2}, Lcom/dchoc/amagicbox/EventsQueue;->enqueue(Lcom/dchoc/amagicbox/Event;)V

    sget-boolean v1, Lcom/dchoc/amagicbox/AMagicBox;->logEnabled:Z

    if-eqz v1, :cond_0

    const-string v1, "aMagicBox"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stored CRM event -> "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/amagicbox/AMagicBox$StoreCRMEventTask;->evt:Lcom/dchoc/amagicbox/Event;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    const-string v1, "aMagicBox"

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0
.end method
