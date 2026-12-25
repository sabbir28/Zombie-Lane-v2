package com.fortumo.android;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class Fortumo {
    public static final int MESSAGE_STATUS_BILLED = 2;
    public static final int MESSAGE_STATUS_FAILED = 3;
    public static final int MESSAGE_STATUS_NOT_SENT = 0;
    public static final int MESSAGE_STATUS_PENDING = 1;

    public static PaymentResponse getPaymentResponse(Context context, long j) {
        df dfVarA = null;
        bw bwVarA = bw.a(context.getApplicationContext());
        SQLiteDatabase sQLiteDatabaseA = bwVarA.a();
        try {
            try {
                dfVarA = df.a(sQLiteDatabaseA, j);
                if (dfVarA == null) {
                    throw new IllegalArgumentException("Message with id=" + j + " not found");
                }
                if (dfVarA.f() == 0 || dfVarA.f() == 1) {
                    new eb(context, sQLiteDatabaseA).a(dfVarA);
                }
                bwVarA.b();
                return dfVarA.x();
            } catch (Exception e) {
                if (0 == 0) {
                    throw new IllegalArgumentException("Message with id=" + j + " not found");
                }
                bwVarA.b();
            }
        } catch (Throwable th) {
            bwVarA.b();
            throw th;
        }
    }

    public static int getNonConsumablePaymentStatus(Context context, String str) {
        er erVarA = er.a();
        if (erVarA != null) {
            return getNonConsumablePaymentStatus(context, erVarA.a, erVarA.b, str);
        }
        eo.b("No valid serviceId/appsecret found in bundled res, maybe you should use getNonConsumablePaymentStatus(context, serviceId, appSecret, productName) instead?");
        return 0;
    }

    public static int getLocalNonConsumablePaymentStatus(Context context, String str) {
        er erVarA = er.a();
        if (erVarA != null) {
            return getLocalNonConsumablePaymentStatus(context, erVarA.a, erVarA.b, str);
        }
        eo.b("No valid serviceId/appsecret found in bundled res, maybe you should use getLocalNonConsumablePaymentStatus(context, serviceId, appSecret, productName) instead?");
        return 0;
    }

    public static int getLocalNonConsumablePaymentStatus(Context context, String str, String str2, String str3) {
        String strB = dg.b(str3);
        bw bwVarA = bw.a(context.getApplicationContext());
        int iA = 0;
        try {
            iA = a(bwVarA.a(), str, strB);
        } catch (Exception e) {
        } finally {
            bwVarA.b();
        }
        return iA;
    }

    public static int getNonConsumablePaymentStatus(Context context, String str, String str2, String str3) {
        String strB = dg.b(str3);
        int localNonConsumablePaymentStatus = getLocalNonConsumablePaymentStatus(context, str, str2, strB);
        if (localNonConsumablePaymentStatus == 0 || localNonConsumablePaymentStatus == 1) {
            bw bwVarA = bw.a(context.getApplicationContext());
            SQLiteDatabase sQLiteDatabaseA = bwVarA.a();
            try {
                new ek(context, sQLiteDatabaseA).a(str, str2, strB);
                return a(sQLiteDatabaseA, str, strB);
            } catch (Exception e) {
                return 0;
            } finally {
                bwVarA.b();
            }
        }
        return localNonConsumablePaymentStatus;
    }

    public static void enablePaymentBroadcast(Context context, String str) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("com.fortumo.android.PREFS", 0).edit();
        editorEdit.putBoolean("broadcast_enabled", true);
        editorEdit.putString("broadcast_permission", str);
        es.a(editorEdit);
    }

    public static void disablePaymentBroadcast(Context context) {
        SharedPreferences.Editor editorEdit = context.getSharedPreferences("com.fortumo.android.PREFS", 0).edit();
        editorEdit.putBoolean("broadcast_enabled", false);
        es.a(editorEdit);
    }

    public static boolean isPaymentBroadcastEnabled(Context context) {
        return context.getSharedPreferences("com.fortumo.android.PREFS", 0).getBoolean("broadcast_enabled", false);
    }

    private static int a(SQLiteDatabase sQLiteDatabase, String str, String str2) {
        df dfVarA = df.a(sQLiteDatabase, str, str2);
        if (dfVarA == null) {
            throw new IllegalArgumentException("Message with product=" + str2 + " not found");
        }
        return dfVarA.f();
    }

    public static boolean isSupportedOperator(Context context) {
        er erVarA = er.a();
        if (erVarA == null || TextUtils.isEmpty(erVarA.b) || TextUtils.isEmpty(erVarA.a)) {
            return false;
        }
        return isSupportedOperator(context, erVarA.a, erVarA.b);
    }

    public static boolean isSupportedOperator(Context context, String str, String str2) {
        ad adVar = new ad();
        ew ewVarC = eu.c(context);
        try {
            adVar.a = new dk(context, str, str2).a(ewVarC.a, ewVarC.b) != null;
        } catch (ed e) {
            adVar.a = false;
        }
        dp dpVar = new dp();
        dpVar.a(new ac(adVar));
        dpVar.a(context, str, str2);
        synchronized (adVar) {
            try {
                adVar.wait(5000L);
            } catch (InterruptedException e2) {
            }
        }
        return adVar.a;
    }

    public static void setLoggingEnabled(boolean z) {
        eo.a(z);
    }

    public static void setFlurryEnabled(boolean z) {
        aa.a(z);
    }
}
