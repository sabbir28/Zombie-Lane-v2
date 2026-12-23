.class final Lcom/dchoc/DCiDead$6;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 2

    iget v0, p1, Landroid/os/Message;->arg1:I

    const/16 v1, 0x12d

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/DCiDead;->access$100()V

    :cond_0
    const/16 v1, 0xc8

    if-lt v0, v1, :cond_1

    const/16 v1, 0x12c

    if-gt v0, v1, :cond_1

    add-int/lit16 v1, v0, -0xc8

    invoke-static {v1}, Lcom/dchoc/DCiDead;->access$200(I)V

    :cond_1
    const/16 v1, 0xc7

    if-ne v0, v1, :cond_2

    invoke-static {}, Lcom/dchoc/DCiDead;->access$300()V

    :cond_2
    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    invoke-static {}, Lcom/dchoc/DCiDead;->access$400()V

    :cond_3
    if-nez v0, :cond_4

    invoke-static {}, Lcom/dchoc/DCiDead;->access$500()V

    :cond_4
    return-void
.end method
