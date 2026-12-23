.class Lcom/dchoc/DCiDead$NetworkHandler$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$NetworkHandler;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead$NetworkHandler;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$NetworkHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$NetworkHandler$1;->this$0:Lcom/dchoc/DCiDead$NetworkHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setEvent(I)V

    invoke-static {v1}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setCurrentRequestState(I)V

    sput-boolean v1, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    return-void
.end method
