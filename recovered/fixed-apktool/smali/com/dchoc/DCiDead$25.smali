.class Lcom/dchoc/DCiDead$25;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead;->invokeAndWait(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead;

.field final synthetic val$runnable:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead;Ljava/lang/Runnable;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$25;->this$0:Lcom/dchoc/DCiDead;

    iput-object p2, p0, Lcom/dchoc/DCiDead$25;->val$runnable:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/DCiDead$25;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0}, Lcom/dchoc/DCiDead;->access$900(Lcom/dchoc/DCiDead;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/DCiDead$25;->val$runnable:Ljava/lang/Runnable;

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    iget-object v0, p0, Lcom/dchoc/DCiDead$25;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0}, Lcom/dchoc/DCiDead;->access$900(Lcom/dchoc/DCiDead;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
