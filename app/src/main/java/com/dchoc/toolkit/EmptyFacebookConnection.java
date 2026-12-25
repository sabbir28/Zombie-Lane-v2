package com.dchoc.toolkit;

/* JADX INFO: loaded from: classes.dex */
public class EmptyFacebookConnection implements IFacebookConnection {
    public static IFacebookConnection getFacebookConnection(String str, String str2) {
        return null;
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public void getAppFriends() {
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public UserProfile getCurrentUser() {
        return null;
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public void getFriends() {
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public boolean isAlreadyLoggedIn() {
        return false;
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public void login() {
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public void postToFeed(FacebookPost facebookPost) {
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public void postToInvite(FacebookPost facebookPost, String str) {
    }

    @Override // com.dchoc.toolkit.IFacebookConnection
    public void setFacebookResponseListener(IFacebookResponseListener iFacebookResponseListener) {
    }
}
