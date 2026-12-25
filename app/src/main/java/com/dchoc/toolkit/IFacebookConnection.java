package com.dchoc.toolkit;

/* JADX INFO: loaded from: classes.dex */
public interface IFacebookConnection {
    void getAppFriends();

    UserProfile getCurrentUser();

    void getFriends();

    boolean isAlreadyLoggedIn();

    void login();

    void postToFeed(FacebookPost facebookPost);

    void postToInvite(FacebookPost facebookPost, String str);

    void setFacebookResponseListener(IFacebookResponseListener iFacebookResponseListener);
}
