.class Lcom/dchoc/DCiDead$3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead;->logicUpdate(I)V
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

    iput-object p1, p0, Lcom/dchoc/DCiDead$3;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead$3;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0}, Lcom/dchoc/DCiDead;->runGetPaymentStatus()V

    return-void
.end method
