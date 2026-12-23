package com.dchoc.toolkit;

import android.content.Context;
import android.content.SharedPreferences;
import com.facebook.android.Facebook;

/* JADX INFO: loaded from: classes.dex */
public class SessionStore {
    private static final String EXPIRES = "expires_in";
    private static final String KEY = "facebook-session";
    private static final String TOKEN = "access_token";

    public static void clear(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(KEY, 0).edit();
        editorEdit.clear();
        editorEdit.commit();
    }

    public static boolean restore(Facebook facebook, Context context) {
        SharedPreferences sharedPreferences = context.getSharedPreferences(KEY, 0);
        facebook.setAccessToken(sharedPreferences.getString("access_token", null));
        facebook.setAccessExpires(sharedPreferences.getLong("expires_in", 0L));
        return facebook.isSessionValid();
    }

    public static boolean save(Facebook facebook, Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences(KEY, 0).edit();
        editorEdit.putString("access_token", facebook.getAccessToken());
        editorEdit.putLong("expires_in", facebook.getAccessExpires());
        return editorEdit.commit();
    }
}
