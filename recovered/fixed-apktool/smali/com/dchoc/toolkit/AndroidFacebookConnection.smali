.class public Lcom/dchoc/toolkit/AndroidFacebookConnection;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IFacebookConnection;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$DialogListener;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$FriendRequestListener;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$DialogThread;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginThread;,
        Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;
    }
.end annotation


# static fields
.field private static final PERMISSIONS:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final REQUEST_APP_FRIENDS:I = 0x2

.field private static final REQUEST_APP_FRIENDS_DETAILS:I = 0x4

.field private static final REQUEST_CURRENT_USER:I = 0x7

.field private static final REQUEST_CURRENT_USER_DETAILS:I = 0x8

.field private static final REQUEST_FRIENDS:I = 0x5

.field private static final REQUEST_FRIENDS_DETAILS:I = 0x6

.field private static final REQUEST_INVITE_TO_FRIEND:I = 0x9

.field private static final REQUEST_POST_TO_FEED:I = 0x3

.field public static facebook:Lcom/facebook/android/Facebook;


# instance fields
.field private aLooperThread:Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;

.field private apiKey:Ljava/lang/String;

.field private appId:Ljava/lang/String;

.field private currentRequest:I

.field private currentUser:Lcom/dchoc/toolkit/UserProfile;

.field private facebookPost:Lcom/dchoc/toolkit/FacebookPost;

.field private friendId:Ljava/lang/String;

.field private friendRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$FriendRequestListener;

.field public handler:Landroid/os/Handler;

.field private listener:Lcom/dchoc/toolkit/IFacebookResponseListener;

.field private logoutRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;

.field private mAsyncRunner:Lcom/facebook/android/AsyncFacebookRunner;

.field private mSessionListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;

.field private permissions:[Ljava/lang/String;

.field private request:Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

.field private uid:Ljava/lang/String;

.field private userRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "publish_actions"

    aput-object v2, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->PERMISSIONS:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;

    invoke-direct {v0, p0, v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->mSessionListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$SessionListener;

    new-instance v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;

    invoke-direct {v0, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->userRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;

    new-instance v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$FriendRequestListener;

    invoke-direct {v0, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$FriendRequestListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->friendRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$FriendRequestListener;

    new-instance v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;

    invoke-direct {v0, p0, v1}, Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->logoutRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->appId:Ljava/lang/String;

    new-instance v0, Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;

    invoke-direct {v0, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    iput-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->aLooperThread:Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->aLooperThread:Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$LooperThread;->start()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->handler:Landroid/os/Handler;

    if-eqz v0, :cond_0

    return-void
.end method

.method static synthetic access$1000(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/IFacebookResponseListener;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->listener:Lcom/dchoc/toolkit/IFacebookResponseListener;

    return-object v0
.end method

.method static synthetic access$1100(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->logoutRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$LogoutRequestListener;

    return-object v0
.end method

.method static synthetic access$1200(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/facebook/android/AsyncFacebookRunner;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->mAsyncRunner:Lcom/facebook/android/AsyncFacebookRunner;

    return-object v0
.end method

.method static synthetic access$1302(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/UserProfile;)Lcom/dchoc/toolkit/UserProfile;
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentUser:Lcom/dchoc/toolkit/UserProfile;

    return-object p1
.end method

.method static synthetic access$1400(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->friendId:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->init()V

    return-void
.end method

.method static synthetic access$402(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/FacebookGraphAPIRequest;)Lcom/dchoc/toolkit/FacebookGraphAPIRequest;
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->request:Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    return-object p1
.end method

.method static synthetic access$500(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->validateSession()V

    return-void
.end method

.method static synthetic access$600(Lcom/dchoc/toolkit/AndroidFacebookConnection;)Lcom/dchoc/toolkit/FacebookPost;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->facebookPost:Lcom/dchoc/toolkit/FacebookPost;

    return-object v0
.end method

.method static synthetic access$700(Lcom/dchoc/toolkit/AndroidFacebookConnection;)I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentRequest:I

    return v0
.end method

.method static synthetic access$702(Lcom/dchoc/toolkit/AndroidFacebookConnection;I)I
    .locals 0

    iput p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentRequest:I

    return p1
.end method

.method static synthetic access$800(Lcom/dchoc/toolkit/AndroidFacebookConnection;Landroid/os/Bundle;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->postToFeedMessage(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$900(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->openSession()V

    return-void
.end method

.method private init()V
    .locals 2

    const-string v0, "PJ"

    const-string v1, "init - AndroidFacbookConnection"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->startAuthentication()V

    return-void
.end method

.method private inviteFriend(Ljava/lang/String;)V
    .locals 2

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.inviteFriend"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->friendId:Ljava/lang/String;

    const/16 v0, 0x9

    iput v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentRequest:I

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;

    invoke-direct {v1, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$InviteThread;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private isSubsetOf(Ljava/util/Collection;Ljava/util/Collection;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {p2, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method

.method private openSession()V
    .locals 4

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "fields"

    const-string v2, "name, picture"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x8

    iput v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentRequest:I

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->mAsyncRunner:Lcom/facebook/android/AsyncFacebookRunner;

    const-string v2, "me"

    iget-object v3, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->userRequestListener:Lcom/dchoc/toolkit/AndroidFacebookConnection$UserRequestListener;

    invoke-virtual {v1, v2, v0, v3}, Lcom/facebook/android/AsyncFacebookRunner;->request(Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/android/AsyncFacebookRunner$RequestListener;)V

    return-void
.end method

.method private postToFeedMessage(Landroid/os/Bundle;)V
    .locals 4

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.postToFeedMessage"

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
    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/Session;->getPermissions()Ljava/util/List;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidFacebookConnection;->PERMISSIONS:Ljava/util/List;

    invoke-direct {p0, v1, v0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->isSubsetOf(Ljava/util/Collection;Ljava/util/Collection;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Lcom/facebook/Session$NewPermissionsRequest;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    sget-object v2, Lcom/dchoc/toolkit/AndroidFacebookConnection;->PERMISSIONS:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Lcom/facebook/Session$NewPermissionsRequest;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/facebook/Session;->requestNewPublishPermissions(Lcom/facebook/Session$NewPermissionsRequest;)V

    goto :goto_0

    :cond_2
    new-instance v0, Lcom/facebook/widget/WebDialog$FeedDialogBuilder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v2

    invoke-direct {v0, v1, v2, p1}, Lcom/facebook/widget/WebDialog$FeedDialogBuilder;-><init>(Landroid/content/Context;Lcom/facebook/Session;Landroid/os/Bundle;)V

    new-instance v1, Lcom/dchoc/toolkit/AndroidFacebookConnection$4;

    invoke-direct {v1, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$4;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    invoke-virtual {v0, v1}, Lcom/facebook/widget/WebDialog$FeedDialogBuilder;->setOnCompleteListener(Lcom/facebook/widget/WebDialog$OnCompleteListener;)Lcom/facebook/widget/WebDialog$BuilderBase;

    move-result-object v0

    check-cast v0, Lcom/facebook/widget/WebDialog$FeedDialogBuilder;

    invoke-virtual {v0}, Lcom/facebook/widget/WebDialog$FeedDialogBuilder;->build()Lcom/facebook/widget/WebDialog;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/widget/WebDialog;->show()V

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.postToFeedMessage : feed dialog shown"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/dchoc/toolkit/FacebookPostToFeedResponse;

    new-instance v1, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;

    const-string v2, "me"

    const-string v3, "feed"

    invoke-direct {v1, v2, v3}, Lcom/dchoc/toolkit/FacebookGraphAPIRequest;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/dchoc/toolkit/FacebookPostToFeedResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->listener:Lcom/dchoc/toolkit/IFacebookResponseListener;

    invoke-interface {v1, v0}, Lcom/dchoc/toolkit/IFacebookResponseListener;->responseReceived(Lcom/dchoc/toolkit/FacebookResponse;)V

    goto :goto_0
.end method

.method private requestAppFriends()V
    .locals 6

    const-string v0, "PJ"

    const-string v1, "requestAppFriends - AndroidFacebookConnection"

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
    const-string v0, "PJ"

    const-string v1, "Friend retrieve failed : session closed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Friend retrieve failed : session closed"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_1
    new-instance v0, Lcom/facebook/Request;

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v1

    const-string v2, "/me/friends"

    const/4 v3, 0x0

    sget-object v4, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    new-instance v5, Lcom/dchoc/toolkit/AndroidFacebookConnection$3;

    invoke-direct {v5, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$3;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    invoke-direct/range {v0 .. v5}, Lcom/facebook/Request;-><init>(Lcom/facebook/Session;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/Request$Callback;)V

    invoke-virtual {v0}, Lcom/facebook/Request;->executeAsync()Lcom/facebook/RequestAsyncTask;

    goto :goto_0
.end method

.method private requestNonAppFriends()V
    .locals 6

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    invoke-virtual {v0}, Lcom/facebook/Session;->isOpened()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, "PJ"

    const-string v1, "Friend retrieve failed : session closed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Friend retrieve failed : session closed"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :goto_0
    return-void

    :cond_1
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "limit"

    const-string v2, "260"

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/facebook/Request;

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v1

    const-string v2, "/me/invitable_friends"

    const/4 v3, 0x0

    sget-object v4, Lcom/facebook/HttpMethod;->GET:Lcom/facebook/HttpMethod;

    new-instance v5, Lcom/dchoc/toolkit/AndroidFacebookConnection$2;

    invoke-direct {v5, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$2;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    invoke-direct/range {v0 .. v5}, Lcom/facebook/Request;-><init>(Lcom/facebook/Session;Ljava/lang/String;Landroid/os/Bundle;Lcom/facebook/HttpMethod;Lcom/facebook/Request$Callback;)V

    invoke-virtual {v0}, Lcom/facebook/Request;->executeAsync()Lcom/facebook/RequestAsyncTask;

    goto :goto_0
.end method

.method private showLogin()V
    .locals 5

    sget-object v0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->facebook:Lcom/facebook/android/Facebook;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->permissions:[Ljava/lang/String;

    new-instance v3, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;

    const/4 v4, 0x0

    invoke-direct {v3, p0, v4}, Lcom/dchoc/toolkit/AndroidFacebookConnection$LoginDialogListener;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;Lcom/dchoc/toolkit/AndroidFacebookConnection$1;)V

    invoke-virtual {v0, v1, v2, v3}, Lcom/facebook/android/Facebook;->authorize(Landroid/app/Activity;[Ljava/lang/String;Lcom/facebook/android/Facebook$DialogListener;)V

    return-void
.end method

.method private startAuthentication()V
    .locals 4

    const-string v0, "PJ"

    const-string/jumbo v1, "startAuthentication() - AndroidFacbookConnection"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const-string/jumbo v1, "user_friends"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v1, "public_profile"

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const/4 v2, 0x1

    new-instance v3, Lcom/dchoc/toolkit/AndroidFacebookConnection$1;

    invoke-direct {v3, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$1;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    invoke-static {v1, v2, v0, v3}, Lcom/facebook/Session;->openActiveSession(Landroid/app/Activity;ZLjava/util/List;Lcom/facebook/Session$StatusCallback;)Lcom/facebook/Session;

    return-void
.end method

.method private validateSession()V
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->isAlreadyLoggedIn()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->showLogin()V

    :goto_0
    return-void

    :cond_0
    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->openSession()V

    goto :goto_0
.end method


# virtual methods
.method public getAppFriends()V
    .locals 1

    const/4 v0, 0x2

    iput v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentRequest:I

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->requestAppFriends()V

    return-void
.end method

.method public getCurrentUser()Lcom/dchoc/toolkit/UserProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentUser:Lcom/dchoc/toolkit/UserProfile;

    return-object v0
.end method

.method public getFriends()V
    .locals 1

    const/4 v0, 0x5

    iput v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->currentRequest:I

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->requestNonAppFriends()V

    return-void
.end method

.method public isAlreadyLoggedIn()Z
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->facebook:Lcom/facebook/android/Facebook;

    invoke-virtual {v0}, Lcom/facebook/android/Facebook;->isSessionValid()Z

    move-result v0

    return v0
.end method

.method public login()V
    .locals 2

    const-string v0, "PJ"

    const-string v1, "login  AndroidFacebook connection"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->startAuthentication()V

    return-void
.end method

.method public postToFeed(Lcom/dchoc/toolkit/FacebookPost;)V
    .locals 2

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.postToFeed"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->facebookPost:Lcom/dchoc/toolkit/FacebookPost;

    iget-object v0, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->handler:Landroid/os/Handler;

    new-instance v1, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;

    invoke-direct {v1, p0}, Lcom/dchoc/toolkit/AndroidFacebookConnection$PostFeedThread;-><init>(Lcom/dchoc/toolkit/AndroidFacebookConnection;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public postToInvite(Lcom/dchoc/toolkit/FacebookPost;Ljava/lang/String;)V
    .locals 2

    const-string v0, "PJ"

    const-string v1, "AndroidFacebookConnection.postToInvite"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->facebookPost:Lcom/dchoc/toolkit/FacebookPost;

    invoke-direct {p0, p2}, Lcom/dchoc/toolkit/AndroidFacebookConnection;->inviteFriend(Ljava/lang/String;)V

    return-void
.end method

.method public sendFacebookRequest(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public setFacebookResponseListener(Lcom/dchoc/toolkit/IFacebookResponseListener;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidFacebookConnection;->listener:Lcom/dchoc/toolkit/IFacebookResponseListener;

    return-void
.end method
