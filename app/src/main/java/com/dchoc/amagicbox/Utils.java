package com.dchoc.amagicbox;

import android.content.Context;
import android.content.pm.PackageManager;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import android.telephony.TelephonyManager;
import android.util.Log;
import android.view.Display;
import android.view.WindowManager;
import java.io.UnsupportedEncodingException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public class Utils {
    private static final String SALT = "|#d60Hd60H786!@";

    public static final String sha1(String text) {
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-1");
            byte[] bArr = new byte[40];
            md.update(SALT.getBytes());
            md.update(text.getBytes("UTF-8"));
            byte[] sha1hash = md.digest();
            return convertToHex(sha1hash);
        } catch (UnsupportedEncodingException e) {
            Log.w(AMagicBox.TAG, "Error encrypting and encode " + text, e);
            return text;
        } catch (NoSuchAlgorithmException e2) {
            Log.w(AMagicBox.TAG, "Error encrypting with SHA-1 " + text, e2);
            return text;
        }
    }

    private static final String convertToHex(byte[] data) {
        StringBuffer buf = new StringBuffer();
        for (int i = 0; i < data.length; i++) {
            int halfbyte = (data[i] >>> 4) & 15;
            int two_halfs = 0;
            while (true) {
                if (halfbyte >= 0 && halfbyte <= 9) {
                    buf.append((char) (halfbyte + 48));
                } else {
                    buf.append((char) ((halfbyte - 10) + 97));
                }
                halfbyte = data[i] & 15;
                int two_halfs2 = two_halfs + 1;
                if (two_halfs >= 1) {
                    break;
                }
                two_halfs = two_halfs2;
            }
        }
        return buf.toString();
    }

    public static String getLang() {
        return Locale.getDefault().getISO3Language();
    }

    public static String getUserLocale() {
        Locale locale = Locale.getDefault();
        return locale.getLanguage() + "_" + locale.getCountry();
    }

    public static String getRln(Context cont) {
        Display disp = ((WindowManager) cont.getSystemService("window")).getDefaultDisplay();
        return Integer.toString(disp.getWidth()) + "X" + Integer.toString(disp.getHeight());
    }

    public static boolean check(Context cont, String uri) {
        if (uri == null || uri.equals("")) {
            return false;
        }
        PackageManager pm = cont.getPackageManager();
        try {
            pm.getPackageInfo(uri, 1);
            return true;
        } catch (PackageManager.NameNotFoundException e) {
            return false;
        }
    }

    public static boolean isConnected(Context ctx) {
        ConnectivityManager connMgr = (ConnectivityManager) ctx.getSystemService("connectivity");
        NetworkInfo wifiNetInfo = connMgr.getNetworkInfo(0);
        if (wifiNetInfo != null && wifiNetInfo.isConnected()) {
            return true;
        }
        NetworkInfo mobileNetInfo = connMgr.getNetworkInfo(1);
        if (mobileNetInfo != null && mobileNetInfo.isConnected()) {
            return true;
        }
        NetworkInfo activeNetworkInfo = connMgr.getActiveNetworkInfo();
        return activeNetworkInfo != null && activeNetworkInfo.isConnected();
    }

    public static String getNumber(Context cont) {
        try {
            TelephonyManager telephonyManager = (TelephonyManager) cont.getSystemService("phone");
            return telephonyManager.getDeviceId();
        } catch (Exception e) {
            return android.provider.Settings.Secure.getString(cont.getContentResolver(), android.provider.Settings.Secure.ANDROID_ID);
        }
    }

    public static boolean isEmptyOrNull(String obj) {
        return obj == null || obj.trim().equals("") || obj.trim().equalsIgnoreCase("null");
    }

    public static String generateMD5(String value) {
        byte[] bytes;
        try {
            MessageDigest md = MessageDigest.getInstance("MD5");
            try {
                bytes = value.getBytes("UTF-8");
            } catch (UnsupportedEncodingException e) {
                bytes = value.getBytes();
            }
            StringBuilder result = new StringBuilder();
            byte[] arr$ = md.digest(bytes);
            for (byte b : arr$) {
                result.append(Integer.toHexString((b & 240) >>> 4));
                result.append(Integer.toHexString(b & 15));
            }
            return result.toString();
        } catch (NoSuchAlgorithmException ex) {
            throw new RuntimeException(ex);
        }
    }
}
