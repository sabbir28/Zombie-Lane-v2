.class Lcom/dchoc/toolkit/AndroidFacebookConnection$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/Request$GraphUserCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection$1;->call(Lcom/facebook/Session;Lcom/facebook/SessionState;Ljava/lang/Exception;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$1;


# direct methods
.method constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1$1;->this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompleted(Lcom/facebook/model/GraphUser;Lcom/facebook/Response;)V
    .locals 6

    const/16 v3, 0x8

    const-string v0, "PJ"

    const-string v1, "inside on completed newMeRequest"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "inside on completed newMeRequest"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    if-eqz p1, :cond_0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1$1;->this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$1;

    iget-object v0, v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0, v3}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$702(Lcom/dchoc/toolkit/AndroidFacebookConnection;I)I

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "user accessed profile name : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "user accessed profile name : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "//////////////////////////////////////////////////////////"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "user accessed profile name : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string/jumbo v2, "user accessed profile id : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "//////////////////////////////////////////////////////////"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    const/4 v0, 0x0

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1$1;->this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$1;

    iget-object v1, v1, Lcom/dchoc/toolkit/AndroidFacebookConnection$1;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$700(Lcom/dchoc/toolkit/AndroidFacebookConnection;)I

    move-result v1

    if-ne v1, v3, :cond_1

    const-string v1, "PJ"

    const-string v2, "REQUEST_CURRENT_USER_DETAILS"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getId()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "http://graph.facebook.com/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-interface {p1}, Lcom/facebook/model/GraphUser;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/picture?type=square"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1$1;->this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$1;

    iget-object v4, v4, Lcom/dchoc/toolkit/AndroidFacebookConnection$1;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    new-instance v5, Lcom/dchoc/toolkit/UserProfile;

    invoke-direct {v5, v1, v2, v3}, Lcom/dchoc/toolkit/UserProfile;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1302(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/UserProfile;)Lcom/dchoc/toolkit/UserProfile;

    new-instance v1, Lcom/dchoc/toolkit/FacebookLoginResponse;

    new-instance v2, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v3, "me"

    const-string v4, "login"

    invoke-direct {v2, v3, v4}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v2, v0}, Lcom/dchoc/toolkit/FacebookLoginResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1$1;->this$1:Lcom/dchoc/toolkit/AndroidFacebookConnection$1;

    iget-object v0, v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$1;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;

    move-result-object v0

    invoke-interface {v0, v1}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V

    :cond_1
    return-void
.end method
