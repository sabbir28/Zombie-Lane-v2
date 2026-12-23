.class Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;
.super Lcom/dchoc/toolkit/BaseRequestListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "LogoutRequestListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method private constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Lcom/dchoc/toolkit/BaseRequestListener;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    return-void
.end method


# virtual methods
.method public onComplete(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/SessionEvents;->onLogoutFinish()V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->login()V

    return-void
.end method

.method public onFacebookError(Lcom/facebook/android/FacebookError;Ljava/lang/Object;)V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/SessionEvents;->onLogoutFinish()V

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->login()V

    return-void
.end method
