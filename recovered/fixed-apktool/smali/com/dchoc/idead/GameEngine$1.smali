.class Lcom/dchoc/idead/GameEngine$1;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/idead/GameEngine;->createTimerTask()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/idead/GameEngine;


# direct methods
.method constructor <init>(Lcom/dchoc/idead/GameEngine;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/GameEngine$1;->this$0:Lcom/dchoc/idead/GameEngine;

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->isAnyRequestPending()V

    return-void
.end method
