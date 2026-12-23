.class Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/SessionEvents$AuthListener;
.implements Lcom/dchoc/toolkit/SessionEvents$LogoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/toolkit/AndroidFacebookConnection;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "SessionListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;


# direct methods
.method private constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;->this$0:Lcom/dchoc/toolkit/AndroidFacebookConnection;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    return-void
.end method


# virtual methods
.method public onAuthFail(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public onAuthSucceed()V
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->facebook:Lcom/facebook/android/Facebook;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/SessionStore;->save(Lcom/facebook/android/Facebook;Landroid/content/Context;)Z

    return-void
.end method

.method public onLogoutBegin()V
    .locals 0

    return-void
.end method

.method public onLogoutFinish()V
    .locals 1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/SessionStore;->clear(Landroid/content/Context;)V

    return-void
.end method
