.class Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "PostFeedThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.publishFeed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "name"

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getTitle()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "link"

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getLinkUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "picture"

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getImageSrcUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "caption"

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getCaption()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "description"

    const-string v2, "Read reviews, see screenshots and learn more about Zombie Lane on the Store. Download Zombie Lane and enjoy it on your Android phone."

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "[{\"name\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getActionLinkText()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\",\"link\":\""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getLinkUrl()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\"}]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "actions"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const-string/jumbo v1, "to"

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/toolkit/FacebookPost;->getTargetUserId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    const/4 v2, 0x3

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$702(Lcom/dchoc/toolkit/AndroidFacebookConnection;I)I

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v1, v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$800(Lcom/dchoc/toolkit/AndroidFacebookConnection;Landroid/os/Bundle;)V

    return-void
.end method
