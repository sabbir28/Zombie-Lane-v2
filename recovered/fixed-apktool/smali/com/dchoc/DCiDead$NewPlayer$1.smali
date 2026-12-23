.class Lcom/dchoc/DCiDead$NewPlayer$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$NewPlayer;->handleMessage(Landroid/os/Message;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead$NewPlayer;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$NewPlayer;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$NewPlayer$1;->this$0:Lcom/dchoc/DCiDead$NewPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
