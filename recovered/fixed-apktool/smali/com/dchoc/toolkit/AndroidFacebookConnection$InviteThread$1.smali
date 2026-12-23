.class Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/widget/WebDialog$OnCompleteListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;


# direct methods
.method constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread$1;->this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Landroid/os/Bundle;Lcom/facebook/FacebookException;)V
    .locals 2

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteDialog : onComplete - request dialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p2, :cond_1

    instance-of v0, p2, Lcom/facebook/FacebookOperationCanceledException;

    if-eqz v0, :cond_0

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteRunnable:Request cancelled"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_0
    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteRunnable:Network Error"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    const-string v0, "request"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteRunnable:Request sent"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteRunnable:Request cancelled"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
