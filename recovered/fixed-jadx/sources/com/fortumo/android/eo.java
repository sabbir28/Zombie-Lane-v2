package com.fortumo.android;

import android.util.Log;

/* JADX INFO: loaded from: classes.dex */
public final class eo {
    private static boolean a = false;

    public static int a(String str) {
        if (!a || str == null) {
            return 0;
        }
        return Log.d("FortumoInApp", str);
    }

    public static int a(String str, Throwable th) {
        if (!a || str == null || th == null) {
            return 0;
        }
        return Log.e("FortumoInApp", str, th);
    }

    public static void a(Throwable th) {
        if (!a || th == null) {
            return;
        }
        Log.e("FortumoInApp", "Something seems to have gone horribly wrong.", th);
    }

    public static void a(boolean z) {
        a = z;
    }

    public static int b(String str) {
        if (!a || str == null) {
            return 0;
        }
        return Log.e("FortumoInApp", str);
    }

    public static int b(String str, Throwable th) {
        if (!a || str == null || th == null) {
            return 0;
        }
        return Log.w("FortumoInApp", str, th);
    }

    public static int c(String str) {
        if (!a || str == null) {
            return 0;
        }
        return Log.w("FortumoInApp", str);
    }
}
