.class Lcom/dchoc/DCiDead$FriendCodeHandler$3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$FriendCodeHandler;->enterFriendCode()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead$FriendCodeHandler;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$FriendCodeHandler;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler$3;->this$0:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler$3;->this$0:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-static {v0}, Lcom/dchoc/DCiDead$FriendCodeHandler;->access$1400(Lcom/dchoc/DCiDead$FriendCodeHandler;)Landroid/widget/EditText;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/hud/HUDConnectivity;->update(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler$3;->this$0:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-static {v0}, Lcom/dchoc/DCiDead$FriendCodeHandler;->access$1500(Lcom/dchoc/DCiDead$FriendCodeHandler;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->dismiss()V

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler$3;->this$0:Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-static {v0}, Lcom/dchoc/DCiDead$FriendCodeHandler;->access$1500(Lcom/dchoc/DCiDead$FriendCodeHandler;)Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->cancel()V

    return-void
.end method
