.class Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "InviteThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/Session;->isOpened()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Friend retrieve failed : session closed"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "app_id"

    const-string v2, "301803162200621"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v1, "to"

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1400(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "filters"

    const-string v2, "app_non_users"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "message"

    const-string v2, "Play Zombie Lane"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "PJ"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AndroidFacebookConnection.inviteDialog : Session is not null + friendId:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v3}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1400(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lcom/facebook/widget/WebDialog$RequestsDialogBuilder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v3

    invoke-direct {v1, v2, v3, v0}, Lcom/facebook/widget/WebDialog$RequestsDialogBuilder;-><init>(Landroid/content/Context;Lcom/facebook/Session;Landroid/os/Bundle;)V

    new-instance v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread$1;

    invoke-direct {v0, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread$1;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;)V

    invoke-virtual {v1, v0}, Lcom/facebook/widget/WebDialog$RequestsDialogBuilder;->setOnCompleteListener(Lcom/facebook/widget/WebDialog$OnCompleteListener;)Lcom/facebook/widget/WebDialog$BuilderBase;

    move-result-object v0

    check-cast v0, Lcom/facebook/widget/WebDialog$RequestsDialogBuilder;

    invoke-virtual {v0}, Lcom/facebook/widget/WebDialog$RequestsDialogBuilder;->build()Lcom/facebook/widget/WebDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/widget/WebDialog;->show()V

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.postToInivteMessage : Invite dialog shown"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
