.class public Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;
.super Lcom/dchoc/toolkit/BaseRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UserRequestListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Lcom/dchoc/toolkit/BaseRequestListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 6

    const-string v0, "error"

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1200(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/facebook/android/AsyncFacebookRunner;

    move-result-object v0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1100(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/facebook/android/AsyncFacebookRunner;->logout(Landroid/content/Context;Lcom/facebook/android/AsyncFacebookRunner$RequestListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_1
    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$700(Lcom/dchoc/toolkit/AndroidFacebookConnection;)I

    move-result v1

    const/16 v2, 0x8

    if-ne v1, v2, :cond_0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ""

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "id"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "name"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "picture"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    new-instance v5, Lcom/dchoc/toolkit/UserProfile;

    invoke-direct {v5, v2, v3, v1}, Lcom/dchoc/toolkit/UserProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1302(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/UserProfile;)Lcom/dchoc/toolkit/UserProfile;

    new-instance v1, Lcom/dchoc/toolkit/FacebookLoginResponse;

    new-instance v2, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v3, "me"

    const-string v4, "login"

    invoke-direct {v2, v3, v4}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/dchoc/toolkit/FacebookLoginResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    goto :goto_0
.end method
