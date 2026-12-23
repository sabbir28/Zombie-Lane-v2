.class final Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/android/Facebook$DialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "LoginDialogListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method private constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 5

    const/4 v0, -0x1

    new-instance v1, Lcom/dchoc/toolkit/FacebookLoginResponse;

    new-instance v2, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v3, "me"

    const-string v4, "login"

    invoke-direct {v2, v3, v4}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/dchoc/toolkit/FacebookLoginResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V

    const-string v0, "Action Canceled"

    invoke-static {v0}, Lcom/dchoc/toolkit/SessionEvents;->onLoginError(Ljava/lang/String;)V

    return-void
.end method

.method public onComplete(Landroid/os/Bundle;)V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/SessionEvents;->onLoginSuccess()V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$900(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    return-void
.end method

.method public onError(Lcom/facebook/android/DialogError;)V
    .locals 5

    const/4 v0, -0x1

    new-instance v1, Lcom/dchoc/toolkit/FacebookLoginResponse;

    new-instance v2, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v3, "me"

    const-string v4, "login"

    invoke-direct {v2, v3, v4}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/dchoc/toolkit/FacebookLoginResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V

    invoke-virtual {p1}, Lcom/facebook/android/DialogError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/SessionEvents;->onLoginError(Ljava/lang/String;)V

    return-void
.end method

.method public onFacebookError(Lcom/facebook/android/FacebookError;)V
    .locals 5

    const/4 v0, -0x1

    new-instance v1, Lcom/dchoc/toolkit/FacebookLoginResponse;

    new-instance v2, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v3, "me"

    const-string v4, "login"

    invoke-direct {v2, v3, v4}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/dchoc/toolkit/FacebookLoginResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V

    invoke-virtual {p1}, Lcom/facebook/android/FacebookError;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/SessionEvents;->onLoginError(Ljava/lang/String;)V

    return-void
.end method
