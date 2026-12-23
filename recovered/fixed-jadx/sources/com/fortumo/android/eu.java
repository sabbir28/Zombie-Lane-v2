package com.fortumo.android;

import android.content.Context;
import android.net.ConnectivityManager;
import android.provider.Settings;
import android.telephony.TelephonyManager;
import android.text.TextUtils;
import com.dchoc.compat.Compat;

/* JADX INFO: loaded from: classes.dex */
public final class eu {
    private static ev a = null;

    public static String a(Context context) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
        if (telephonyManager == null) {
            return null;
        }
        return Compat.getLine1Number(telephonyManager);
    }

    public static boolean a() {
        return a == null || !a.a || a.b == 0;
    }

    public static boolean b(Context context) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
        return (telephonyManager == null || TextUtils.isEmpty(telephonyManager.getSimOperator())) ? false : true;
    }

    public static ew c(Context context) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
        String simOperator = telephonyManager != null ? telephonyManager.getSimOperator() : null;
        ew ewVar = new ew();
        if (simOperator != null && simOperator.length() > 4 && simOperator.length() < 7) {
            ewVar.a = Integer.parseInt(simOperator.substring(0, 3), 10);
            ewVar.b = Integer.parseInt(simOperator.substring(3, simOperator.length()), 10);
        }
        return ewVar;
    }

    public static String d(Context context) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
        if (telephonyManager == null) {
            return null;
        }
        return Compat.getSubscriberId(telephonyManager);
    }

    public static String e(Context context) {
        ConnectivityManager connectivityManager = (ConnectivityManager) context.getSystemService("connectivity");
        return (connectivityManager == null || connectivityManager.getActiveNetworkInfo() == null || connectivityManager.getActiveNetworkInfo().getType() != 0) ? "wifi" : "mobile";
    }

    public static boolean f(Context context) {
        return Settings.System.getInt(context.getContentResolver(), "airplane_mode_on", 0) != 0;
    }

    public static void g(Context context) {
        TelephonyManager telephonyManager = (TelephonyManager) context.getSystemService("phone");
        a = new ev();
        if (telephonyManager != null) {
            telephonyManager.listen(a, 1);
            telephonyManager.listen(a, 0);
        }
    }
}
