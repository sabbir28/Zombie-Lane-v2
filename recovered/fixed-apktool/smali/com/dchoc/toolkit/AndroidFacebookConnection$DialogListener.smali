.class public Lcom/dchoc/toolkit/AndroidFacebookConnection$DialogListener;
.super Lcom/dchoc/toolkit/BaseDialogListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "DialogListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$DialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Lcom/dchoc/toolkit/BaseDialogListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onComplete(Landroid/os/Bundle;)V
    .locals 4

    new-instance v0, Lcom/dchoc/toolkit/FacebookPostToFeedResponse;

    new-instance v1, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v2, "me"

    const-string v3, "feed"

    invoke-direct {v1, v2, v3}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/dchoc/toolkit/FacebookPostToFeedResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$DialogListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V

    return-void
.end method
