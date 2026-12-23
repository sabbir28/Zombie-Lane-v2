.class public interface abstract Lcom/dchoc/toolkit/IFacebookConnection;
.super Ljava/lang/Object;


# virtual methods
.method public abstract getAppFriends()V
.end method

.method public abstract getCurrentUser()Lcom/dchoc/toolkit/UserProfile;
.end method

.method public abstract getFriends()V
.end method

.method public abstract isAlreadyLoggedIn()Z
.end method

.method public abstract login()V
.end method

.method public abstract postToFeed(Lcom/dchoc/toolkit/FacebookPost;)V
.end method

.method public abstract postToInvite(Lcom/dchoc/toolkit/FacebookPost;Ljava/lang/String;)V
.end method

.method public abstract setFacebookResponseListener(Lcom/dchoc/toolkit/IFacebookResponseListener;)V
.end method
