package com.fortumo.android;

import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.os.Bundle;
import android.telephony.SmsManager;
import android.text.TextUtils;
import com.facebook.AppEventsConstants;
import java.math.BigInteger;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.regex.PatternSyntaxException;

/* JADX INFO: loaded from: classes.dex */
public final class df {
    private static BigInteger a = new BigInteger("100000");
    private String u;
    private String v;
    private String w;
    private String x;
    private String y;
    private String z;
    private long b = -1;
    private String c = null;
    private String d = null;
    private String e = null;
    private String f = null;
    private int g = 0;
    private String h = null;
    private String i = null;
    private String j = null;
    private String k = null;
    private String l = null;
    private int m = 0;
    private long n = 0;
    private double o = 1.0d;
    private String p = null;
    private String q = null;
    private int r = 0;
    private String s = null;
    private String t = null;
    private Object A = new Object();
    private int B = -1;

    public final boolean a() {
        if (TextUtils.isEmpty(this.h)) {
            eo.b("serviceId missing from Message");
            return false;
        }
        if (TextUtils.isEmpty(this.l)) {
            eo.b("appId missing from Message");
            return false;
        }
        if (TextUtils.isEmpty(this.k)) {
            eo.b("userId missing from Message");
            return false;
        }
        return true;
    }

    public final long b() {
        return this.b;
    }

    public final String c() {
        return this.c;
    }

    public final String d() {
        return this.e;
    }

    public final int e() {
        return this.g;
    }

    public final int f() {
        return this.m;
    }

    public final String g() {
        return this.h;
    }

    public final String h() {
        return this.j;
    }

    public final String i() {
        return this.k;
    }

    public final String j() {
        return this.l;
    }

    public final int k() {
        return this.r;
    }

    public final String l() {
        return this.s;
    }

    protected final void m() {
        this.r = 0;
    }

    public final String n() {
        return String.valueOf(this.n) + "a" + this.b;
    }

    public final long o() {
        return this.n;
    }

    public final String p() {
        return this.w;
    }

    public final String q() {
        return this.x;
    }

    public final String r() {
        return this.y;
    }

    public final String s() {
        return this.z;
    }

    public final void a(int i) {
        this.m = i;
    }

    public final String t() {
        StringBuilder sb = new StringBuilder();
        sb.append(this.d);
        sb.append(" ");
        sb.append(this.h);
        sb.append(" ");
        sb.append(this.k);
        sb.append(" ");
        String str = "SKU before sending: " + this.f;
        sb.append(TextUtils.isEmpty(this.f) ? "null" : this.f);
        sb.append(" ");
        sb.append(TextUtils.isEmpty(this.e) ? "null" : this.e);
        sb.append(" ");
        sb.append(n());
        sb.append(" ");
        sb.append(this.j);
        if (this.o != 1.0d) {
            sb.append(" m");
            sb.append(Math.round(100.0d * this.o));
        }
        return sb.toString();
    }

    public static ArrayList a(SQLiteDatabase sQLiteDatabase) {
        return a(sQLiteDatabase, "billing_status = ?", new String[]{String.valueOf(1)}, (String) null);
    }

    public static df a(SQLiteDatabase sQLiteDatabase, long j) {
        ArrayList arrayListA = a(sQLiteDatabase, "id = ?", new String[]{String.valueOf(j)}, (String) null);
        if (arrayListA.size() > 0) {
            return (df) arrayListA.get(0);
        }
        return null;
    }

    public static df a(SQLiteDatabase sQLiteDatabase, String str, String str2) {
        ArrayList arrayListA = a(sQLiteDatabase, "product = ? AND product_type = ? AND service_id = ?", new String[]{dg.b(str2), String.valueOf(1), str}, "created_at DESC LIMIT 1");
        if (arrayListA.size() > 0) {
            return (df) arrayListA.get(0);
        }
        return null;
    }

    private static ArrayList a(SQLiteDatabase sQLiteDatabase, String str, String[] strArr, String str2) {
        if (!sQLiteDatabase.isOpen()) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        try {
            Cursor cursorQuery = sQLiteDatabase.query("messages", new String[]{"id", "service_id", "app_id", "user_id", "shortcode", "keyword", "pricecode", "product", "service_name", "billing_status", "optin_status", "optin_keyword", "optin_mtpattern", "optin_mopattern", "optin_shortcode", "created_at", "updated_at", "product_type", "credit_name", "credit_amount", "price_currency", "price_amount", "confirm_pattern", "failed_pattern", "sku"}, str, strArr, null, null, str2);
            if (cursorQuery != null) {
                while (cursorQuery.moveToNext()) {
                    df dfVar = new df();
                    dfVar.b = cursorQuery.getLong(0);
                    dfVar.h = cursorQuery.getString(1);
                    dfVar.l = cursorQuery.getString(2);
                    dfVar.k = cursorQuery.getString(3);
                    dfVar.c = cursorQuery.getString(4);
                    dfVar.d = cursorQuery.getString(5);
                    dfVar.j = cursorQuery.getString(6);
                    dfVar.e = cursorQuery.getString(7);
                    dfVar.i = cursorQuery.getString(8);
                    dfVar.m = cursorQuery.getInt(9);
                    dfVar.r = cursorQuery.getInt(10);
                    dfVar.q = cursorQuery.getString(11);
                    dfVar.s = cursorQuery.getString(12);
                    dfVar.t = cursorQuery.getString(13);
                    dfVar.p = cursorQuery.getString(14);
                    dfVar.n = cursorQuery.getLong(15);
                    cursorQuery.getLong(16);
                    dfVar.g = cursorQuery.getInt(17);
                    dfVar.w = cursorQuery.getString(18);
                    dfVar.x = cursorQuery.getString(19);
                    dfVar.y = cursorQuery.getString(20);
                    dfVar.z = cursorQuery.getString(21);
                    dfVar.u = cursorQuery.getString(22);
                    dfVar.v = cursorQuery.getString(23);
                    dfVar.f = cursorQuery.getString(24);
                    arrayList.add(dfVar);
                }
                cursorQuery.close();
            }
        } catch (Exception e) {
        }
        return arrayList;
    }

    public final boolean u() {
        return this.b != -1;
    }

    public final boolean b(SQLiteDatabase sQLiteDatabase) {
        if (!sQLiteDatabase.isOpen()) {
            return false;
        }
        if (!u()) {
            ContentValues contentValues = new ContentValues();
            contentValues.put("service_id", this.h);
            contentValues.put("app_id", this.l);
            contentValues.put("user_id", this.k);
            contentValues.put("shortcode", this.c);
            contentValues.put("keyword", this.d);
            contentValues.put("pricecode", this.j);
            contentValues.put("product", this.e);
            contentValues.put("service_name", this.i);
            contentValues.put("billing_status", Integer.valueOf(this.m));
            contentValues.put("optin_status", Integer.valueOf(this.r));
            contentValues.put("optin_keyword", this.q);
            contentValues.put("optin_shortcode", this.p);
            contentValues.put("optin_mtpattern", this.s);
            contentValues.put("optin_mopattern", this.t);
            contentValues.put("created_at", Long.valueOf(this.n));
            contentValues.put("updated_at", Long.valueOf(System.currentTimeMillis()));
            contentValues.put("product_type", Integer.valueOf(this.g));
            contentValues.put("credit_name", this.w);
            contentValues.put("credit_amount", this.x);
            contentValues.put("price_currency", this.y);
            contentValues.put("price_amount", this.z);
            contentValues.put("confirm_pattern", this.u);
            contentValues.put("failed_pattern", this.v);
            contentValues.put("sku", this.f);
            this.b = sQLiteDatabase.insert("messages", null, contentValues);
            return u();
        }
        return c(sQLiteDatabase);
    }

    public final boolean c(SQLiteDatabase sQLiteDatabase) {
        if (!sQLiteDatabase.isOpen()) {
            return false;
        }
        ContentValues contentValues = new ContentValues();
        contentValues.put("updated_at", Long.valueOf(System.currentTimeMillis()));
        contentValues.put("billing_status", Integer.valueOf(this.m));
        contentValues.put("optin_status", Integer.valueOf(this.r));
        return sQLiteDatabase.update("messages", contentValues, "id = ?", new String[]{String.valueOf(this.b)}) > 0;
    }

    public final void a(String str) {
        String str2;
        if (this.r == 1 || this.r == 3) {
            String strGroup = this.q;
            String str3 = "Sms body : " + str;
            if (TextUtils.isEmpty(this.t)) {
                str2 = strGroup;
            } else {
                try {
                    Matcher matcher = Pattern.compile(this.t).matcher(str);
                    if (matcher.find()) {
                        strGroup = matcher.group();
                        String str4 = "Mo pattern matched! Keyword: " + strGroup;
                    }
                    str2 = strGroup;
                } catch (PatternSyntaxException e) {
                    String str5 = "Can't compile pattern " + this.t;
                    str2 = strGroup;
                } catch (Exception e2) {
                    str2 = strGroup;
                }
            }
            String str6 = "Sending " + str2 + " to " + this.p;
            SmsManager.getDefault().sendTextMessage(this.p, null, str2, null, null);
            this.r = 2;
        }
    }

    public final boolean b(String str) {
        if (this.m == 2 || this.m == 3) {
            return false;
        }
        if (str.equalsIgnoreCase("CONFIRMED")) {
            this.m = 2;
            return true;
        }
        if (str.equalsIgnoreCase("BILLFAIL")) {
            this.m = 3;
            return true;
        }
        if (!str.equalsIgnoreCase("NOTCONFIRMED")) {
            return false;
        }
        this.m = 1;
        return true;
    }

    public final void a(Context context) {
        if (Fortumo.isPaymentBroadcastEnabled(context)) {
            synchronized (this.A) {
                if (this.B != this.m) {
                    String string = context.getSharedPreferences("com.fortumo.android.PREFS", 0).getString("broadcast_permission", "");
                    Intent intent = new Intent("com.fortumo.android.PAYMENT_STATUS_CHANGED");
                    Bundle bundle = new Bundle();
                    bundle.putInt("billing_status", this.m);
                    bundle.putString("credit_amount", this.x);
                    bundle.putString("credit_name", this.w);
                    bundle.putString("message_id", String.valueOf(this.b));
                    bundle.putString("payment_code", n());
                    bundle.putString("price_amount", this.z);
                    bundle.putString("price_currency", this.y);
                    bundle.putString("product_name", this.e);
                    bundle.putString("sku", this.f);
                    bundle.putString("service_id", this.h);
                    bundle.putString("user_id", this.k);
                    intent.putExtras(bundle);
                    context.sendOrderedBroadcast(intent, string);
                    this.B = this.m;
                }
            }
        }
    }

    public static void a(Context context, int i, String str, String str2) {
        if (Fortumo.isPaymentBroadcastEnabled(context)) {
            String string = context.getSharedPreferences("com.fortumo.android.PREFS", 0).getString("broadcast_permission", "");
            Intent intent = new Intent("com.fortumo.android.PAYMENT_STATUS_CHANGED");
            Bundle bundle = new Bundle();
            bundle.putInt("billing_status", i);
            bundle.putString("message_id", String.valueOf(-1));
            bundle.putString("product_name", str2);
            bundle.putString("service_id", str);
            bundle.putString("user_id", eu.d(context));
            intent.putExtras(bundle);
            context.sendOrderedBroadcast(intent, string);
        }
    }

    public final String v() {
        String string = ck.b(this.h + this.k + n() + this.l).mod(a).toString(10);
        while (string.length() < 5) {
            string = AppEventsConstants.EVENT_PARAM_VALUE_NO + string;
        }
        return string;
    }

    public final String w() {
        String string = ck.b(this.h + this.k + n() + this.j + this.l).mod(a).toString(10);
        while (string.length() < 5) {
            string = AppEventsConstants.EVENT_PARAM_VALUE_NO + string;
        }
        return "e" + string;
    }

    public final PaymentResponse x() {
        return new PaymentResponse(this);
    }

    public final String y() {
        return this.u;
    }

    public final String z() {
        return this.v;
    }

    public final String A() {
        return this.f;
    }

    public final double B() {
        return this.o;
    }
}
