package com.dchoc.idead;

/* JADX INFO: loaded from: classes.dex */
public class Logger {
    public static void error(String str, String str2, Throwable th) {
        if (th != null) {
            th.printStackTrace();
        }
    }

    public static void message(String str, String str2) {
    }
}
