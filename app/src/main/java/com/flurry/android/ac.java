package com.flurry.android;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import com.dchoc.hud.HUDButton;
import com.dchoc.idead.servlets.ServletRequest;
import java.io.Closeable;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;
import java.net.URLEncoder;
import java.net.UnknownHostException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.Map;
import org.apache.http.HttpResponse;
import org.apache.http.client.methods.HttpGet;
import org.apache.http.params.BasicHttpParams;
import org.apache.http.params.HttpConnectionParams;

/* JADX INFO: loaded from: classes.dex */
final class ac {
    ac() {
    }

    static String a(String str) {
        if (str == null) {
            return "";
        }
        return str.length() > 255 ? str.substring(0, 255) : str;
    }

    static String b(String str) {
        try {
            return URLEncoder.encode(str, "UTF-8");
        } catch (UnsupportedEncodingException e) {
            bm.d("FlurryAgent", "Cannot encode '" + str + "'");
            return "";
        }
    }

    private static String f(String str) {
        try {
            return URLDecoder.decode(str, "UTF-8");
        } catch (UnsupportedEncodingException e) {
            bm.d("FlurryAgent", "Cannot decode '" + str + "'");
            return "";
        }
    }

    static void a(Closeable closeable) {
        if (closeable != null) {
            try {
                closeable.close();
            } catch (Throwable th) {
            }
        }
    }

    static byte[] c(String str) {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("SHA-1");
            messageDigest.update(str.getBytes(), 0, str.length());
            return messageDigest.digest();
        } catch (NoSuchAlgorithmException e) {
            bm.b("FlurryAgent", "Unsupported SHA1: " + e.getMessage());
            return null;
        }
    }

    static boolean a(long j) {
        if (System.currentTimeMillis() > j) {
            return false;
        }
        return true;
    }

    static boolean a(Context context, String str) {
        Intent data = new Intent("android.intent.action.VIEW").setData(Uri.parse(str));
        if (!a(context, data)) {
            return false;
        }
        bm.a("FlurryAgent", "Launching intent for " + str);
        context.startActivity(data);
        return true;
    }

    static boolean a(Context context, Intent intent) {
        return context.getPackageManager().queryIntentActivities(intent, 65536).size() > 0;
    }

    static HttpResponse a(be beVar, String str, int i, int i2, boolean z) {
        try {
            HttpGet httpGet = new HttpGet(str);
            BasicHttpParams basicHttpParams = new BasicHttpParams();
            HttpConnectionParams.setConnectionTimeout(basicHttpParams, 10000);
            HttpConnectionParams.setSoTimeout(basicHttpParams, HUDButton.BUTTON_WINDOW_LEVEL_UP_CLOSE);
            basicHttpParams.setParameter("http.protocol.handle-redirects", Boolean.valueOf(z));
            return beVar.a(basicHttpParams).execute(httpGet);
        } catch (UnknownHostException e) {
            bm.a("FlurryAgent", "Unknown host: " + e.getMessage());
            return null;
        } catch (Exception e2) {
            bm.a("FlurryAgent", "Failed to hit URL: " + str, e2);
            return null;
        }
    }

    static bl a(bo boVar, String str) {
        long jB = boVar.b();
        boVar.d();
        bl blVar = new bl(jB, str);
        boVar.a(blVar);
        return blVar;
    }

    private static int b(Context context, int i) {
        return Math.round(i / context.getResources().getDisplayMetrics().density);
    }

    static int a(Context context, int i) {
        return Math.round(context.getResources().getDisplayMetrics().density * i);
    }

    static int a(Context context) {
        return context.getResources().getDisplayMetrics().widthPixels;
    }

    static int b(Context context) {
        return context.getResources().getDisplayMetrics().heightPixels;
    }

    static int c(Context context) {
        return b(context, a(context));
    }

    static int d(Context context) {
        return b(context, b(context));
    }

    static String d(String str) {
        return str.replace("'", "\\'");
    }

    static Map<String, String> e(String str) {
        HashMap map = new HashMap();
        if (str != null && !str.isEmpty()) {
            for (String str2 : str.split(ServletRequest.PARAMS_SEPARATOR)) {
                String[] strArrSplit = str2.split(ServletRequest.VALUE_SEPARATOR);
                if (!strArrSplit[0].equals("event")) {
                    map.put(f(strArrSplit[0]), f(strArrSplit[1]));
                }
            }
        }
        return map;
    }
}
