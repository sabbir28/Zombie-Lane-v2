.class Lcom/dchoc/DCiDead$4;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead;->initializePaymentManager()V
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

    iput-object p1, p0, Lcom/dchoc/DCiDead$4;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 2

    const-string v0, "JR"

    const-string v1, "**** ---- **** Initializing PayPal Library"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    iget-object v0, p0, Lcom/dchoc/DCiDead$4;->this$0:Lcom/dchoc/DCiDead;

    invoke-static {v0}, Lcom/dchoc/DCiDead;->access$000(Lcom/dchoc/DCiDead;)V

    return-void
.end method
