package com.dchoc.toolkit;

/* JADX INFO: loaded from: classes.dex */
public class UserProfile {
    private String id;
    private String name;
    private String pictureUrl;

    public UserProfile(String str, String str2, String str3) {
        this.id = str;
        this.name = str2;
        this.pictureUrl = str3;
    }

    public String getId() {
        return this.id;
    }

    public String getName() {
        return this.name;
    }

    public String getPictureUrl() {
        return this.pictureUrl;
    }
}
