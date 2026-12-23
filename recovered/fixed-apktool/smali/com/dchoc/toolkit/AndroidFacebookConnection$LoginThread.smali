.class Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginThread;
.super Ljava/lang/Thread;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "LoginThread"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$300(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    new-instance v1, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    invoke-direct {v1, v2, v2}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$402(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/FacebookGraphAPIRequest;)Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginThread;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->access$500(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    return-void
.end method
