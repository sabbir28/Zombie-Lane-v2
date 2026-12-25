package com.fortumo.android;

import com.facebook.AppEventsConstants;
import java.math.BigInteger;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;

/* JADX INFO: loaded from: classes.dex */
public final class ck {
    public final String a;
    public final String b;

    public ck() {
    }

    public static String a(String str) {
        String string = b(str).toString(16);
        while (string.length() < 32) {
            string = AppEventsConstants.EVENT_PARAM_VALUE_NO + string;
        }
        return string;
    }

    public static BigInteger b(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.reset();
            messageDigest.update(str.getBytes());
            return new BigInteger(1, messageDigest.digest());
        } catch (NoSuchAlgorithmException e) {
            return null;
        }
    }

    public ck(String str, String str2) {
        this.a = str;
        this.b = str2;
    }
}
