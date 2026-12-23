.class public Lcom/dchoc/toolkit/EmptyFacebookConnection;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IFacebookConnection;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getFacebookConnection(Ljava/lang/String;Ljava/lang/String;)Lcom/dchoc/toolkit/IFacebookConnection;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public getAppFriends()V
    .locals 0

    return-void
.end method

.method public getCurrentUser()Lcom/dchoc/toolkit/UserProfile;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getFriends()V
    .locals 0

    return-void
.end method

.method public isAlreadyLoggedIn()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public login()V
    .locals 0

    return-void
.end method

.method public postToFeed(Lcom/dchoc/toolkit/FacebookPost;)V
    .locals 0

    return-void
.end method

.method public postToInvite(Lcom/dchoc/toolkit/FacebookPost;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public setFacebookResponseListener(Lcom/dchoc/toolkit/IFacebookResponseListener;)V
    .locals 0

    return-void
.end method
