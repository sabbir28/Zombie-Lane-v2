package com.fortumo.android;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import java.util.ArrayList;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
public final class cy {
    private String A;
    private String B;
    private String C;
    private ArrayList D;
    private String a;
    private String b;
    private String c;
    private int d;
    private LinkedList e;
    private bx f;
    private boolean g;
    private String h;
    private String i;
    private long j;
    private String k;
    private String l;
    private String m;
    private String n;
    private String o;
    private String p;
    private String q;
    private String r;
    private String s;
    private String t;
    private String u;
    private String v;
    private cz[] w;
    private cd x;
    private String y;
    private String z;

    public cy(String str, String str2) {
        this.d = 0;
        this.j = 180L;
        this.B = null;
        this.C = null;
        this.D = new ArrayList();
        this.a = str;
        this.b = str2;
        this.D = new ArrayList();
        this.e = new LinkedList();
    }

    public cy(Context context, Bundle bundle) {
        this.d = 0;
        this.j = 180L;
        this.B = null;
        this.C = null;
        this.D = new ArrayList();
        this.D = new ArrayList();
        this.e = new LinkedList();
        if (bundle != null) {
            this.a = bundle.getString("com.fortumo.android.bundle.SERVICEID");
            this.b = bundle.getString("com.fortumo.android.bundle.APPID");
            this.c = bundle.getString("com.fortumo.android.bundle.NAME");
            this.g = bundle.getBoolean("com.fortumo.android.bundle.VIRTUAL_CREDIT_SALES", false);
            this.i = bundle.getString("com.fortumo.android.bundle.VAT");
            this.j = bundle.getLong("com.fortumo.android.bundle.TIMEOUT", 180L);
            this.h = bundle.getString("com.fortumo.android.bundle.CREDIT_NAME");
            this.k = bundle.getString("com.fortumo.android.bundle.SUPPORTWEBSITE");
            this.l = bundle.getString("com.fortumo.android.bundle.SUPPORTEMAIL");
            this.m = bundle.getString("com.fortumo.android.bundle.SUPPORTPHONE");
            this.n = bundle.getString("com.fortumo.android.bundle.ENGLISHINFO");
            this.o = bundle.getString("com.fortumo.android.bundle.LOCALINFO");
            this.p = bundle.getString("com.fortumo.android.bundle.ENGLISHLEGAL");
            this.q = bundle.getString("com.fortumo.android.bundle.LOCALLEGAL");
            this.r = bundle.getString("com.fortumo.android.bundle.ENGLISHPENDING");
            this.s = bundle.getString("com.fortumo.android.bundle.LOCALPENDING");
            this.B = bundle.getString("com.fortumo.android.bundle.KEY_CONFIRMATION_TEXT");
            this.C = bundle.getString("com.fortumo.android.bundle.KEY_CONFIRMATION_HTML");
            this.D = (ArrayList) bundle.getSerializable("com.fortumo.android.bundle.PRICES");
            this.t = bundle.getString("com.fortumo.android.bundle.KEY_OFFERS_ERROR");
            this.u = bundle.getString("com.fortumo.android.bundle.KEY_OFFERS_DESCRIPTION");
            this.v = bundle.getString("com.fortumo.android.bundle.KEY_OFFERS_URL");
            if (bundle.getBundle("com.fortumo.android.bundle.KEY_OFFER_TRIGGER") != null) {
                this.x = (cd) bz.a(context, this, bundle.getBundle("com.fortumo.android.bundle.KEY_OFFER_TRIGGER"));
            }
            this.y = bundle.getString("com.fortumo.android.bundle.KEY_CMCC_SERVICEID");
            this.z = bundle.getString("com.fortumo.android.bundle.KEY_CMCC_URL");
            this.A = bundle.getString("com.fortumo.android.bundle.KEY_CMCC_SHORTCODE");
            cz[] czVarArr = new cz[bundle.getInt("com.fortumo.android.bundle.KEY_OFFER_COUNT")];
            for (int i = 0; i < czVarArr.length; i++) {
                czVarArr[i] = new cz(bundle.getBundle("com.fortumo.android.bundle.KEY_OFFER_PREFIX" + i));
            }
            this.w = czVarArr;
            int i2 = bundle.getInt("com.fortumo.android.bundle.PRICE_COUNT", 0);
            Bundle bundle2 = bundle.getBundle("com.fortumo.android.bundle.DCB_CANCEL");
            if (bundle2 != null) {
                this.f = bz.a(context, this, bundle2);
            }
            String str = "FortumoService reading " + i2 + " actions";
            for (int i3 = 0; i3 < i2; i3++) {
                bx bxVarA = bz.a(context, this, bundle.getBundle("com.fortumo.android.bundle.DCB_" + i3));
                if (bxVarA != null) {
                    String str2 = "Adding " + bxVarA.b() + " to dcbActions";
                    this.e.add(bxVarA);
                }
            }
            String str3 = "DcbActions count: " + this.e.size();
            this.d = bundle.getInt("com.fortumo.android.bundle.IS_DCB", 0);
        }
    }

    public final void a() {
        boolean z = false;
        if (this.v == null) {
            if (TextUtils.isEmpty(this.a)) {
                throw new ed(true, -4, "Service validation error: service field id is empty");
            }
            if (TextUtils.isEmpty(this.b)) {
                throw new ed(true, -4, "Service validation error: service field appId is empty");
            }
            if (TextUtils.isEmpty(this.o) && TextUtils.isEmpty(this.n)) {
                throw new ed(true, -4, "Service validation error: service info text should be specified");
            }
            if (TextUtils.isEmpty(this.q) && TextUtils.isEmpty(this.p)) {
                z = true;
            }
            if (z) {
                throw new ed(true, -4, "Service validation error: service legal text should be specified");
            }
            if (this.D.isEmpty() && TextUtils.isEmpty(this.v)) {
                throw new ed(true, -4, "Service validation error: service price list is empty");
            }
            if (this.d == 1 && this.e.isEmpty()) {
                throw new ed(true, -4, "Service validation error: if dcb active, service dcb actions can't be empty");
            }
        }
    }

    public final String b() {
        return this.a;
    }

    public final String c() {
        return this.b;
    }

    public final String d() {
        return this.c;
    }

    public final boolean e() {
        return this.g;
    }

    public final void a(boolean z) {
        this.g = z;
    }

    public final void a(String str) {
        this.k = str;
    }

    public final void b(String str) {
        this.l = str;
    }

    public final void c(String str) {
        this.m = str;
    }

    public final String f() {
        return this.n;
    }

    public final void d(String str) {
        this.n = str;
    }

    public final String g() {
        return this.o;
    }

    public final void e(String str) {
        this.o = str;
    }

    public final String h() {
        return this.p;
    }

    public final void f(String str) {
        this.p = str;
    }

    public final String i() {
        return this.q;
    }

    public final void g(String str) {
        this.q = str;
    }

    public final int j() {
        return this.D.size();
    }

    public final void a(Cdo cdo) {
        this.D.add(cdo);
    }

    public final Cdo a(int i) {
        return (Cdo) this.D.get(i);
    }

    public final int k() {
        return this.e.size();
    }

    public final void a(bx bxVar) {
        this.e.add(bxVar);
    }

    public final bx l() {
        return (bx) this.e.poll();
    }

    public final void b(int i) {
        this.d = i;
    }

    public final int m() {
        return this.d;
    }

    public final String n() {
        return this.i;
    }

    public final void h(String str) {
        this.i = str;
    }

    public final String o() {
        return this.B;
    }

    public final void i(String str) {
        this.B = str;
    }

    public final Bundle p() {
        int i = 0;
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.bundle.SERVICEID", this.a);
        bundle.putString("com.fortumo.android.bundle.APPID", this.b);
        bundle.putString("com.fortumo.android.bundle.NAME", this.c);
        bundle.putBoolean("com.fortumo.android.bundle.VIRTUAL_CREDIT_SALES", this.g);
        bundle.putString("com.fortumo.android.bundle.VAT", this.i);
        bundle.putString("com.fortumo.android.bundle.CREDIT_NAME", this.h);
        bundle.putLong("com.fortumo.android.bundle.TIMEOUT", this.j);
        bundle.putString("com.fortumo.android.bundle.SUPPORTWEBSITE", this.k);
        bundle.putString("com.fortumo.android.bundle.SUPPORTEMAIL", this.l);
        bundle.putString("com.fortumo.android.bundle.SUPPORTPHONE", this.m);
        bundle.putString("com.fortumo.android.bundle.ENGLISHINFO", this.n);
        bundle.putString("com.fortumo.android.bundle.LOCALINFO", this.o);
        bundle.putString("com.fortumo.android.bundle.ENGLISHLEGAL", this.p);
        bundle.putString("com.fortumo.android.bundle.LOCALLEGAL", this.q);
        bundle.putString("com.fortumo.android.bundle.ENGLISHPENDING", this.r);
        bundle.putString("com.fortumo.android.bundle.LOCALPENDING", this.s);
        bundle.putString("com.fortumo.android.bundle.KEY_CONFIRMATION_TEXT", this.B);
        bundle.putString("com.fortumo.android.bundle.KEY_CONFIRMATION_HTML", this.C);
        bundle.putSerializable("com.fortumo.android.bundle.PRICES", this.D);
        bundle.putString("com.fortumo.android.bundle.KEY_CMCC_SERVICEID", this.y);
        bundle.putString("com.fortumo.android.bundle.KEY_CMCC_URL", this.z);
        bundle.putString("com.fortumo.android.bundle.KEY_CMCC_SHORTCODE", this.A);
        bundle.putString("com.fortumo.android.bundle.KEY_OFFERS_ERROR", this.t);
        bundle.putString("com.fortumo.android.bundle.KEY_OFFERS_DESCRIPTION", this.u);
        bundle.putString("com.fortumo.android.bundle.KEY_OFFERS_URL", this.v);
        if (this.f != null) {
            bundle.putBundle("com.fortumo.android.bundle.DCB_CANCEL", this.f.a());
        }
        if (this.w != null) {
            bundle.putInt("com.fortumo.android.bundle.KEY_OFFER_COUNT", this.w.length);
            if (this.x != null) {
                bundle.putBundle("com.fortumo.android.bundle.KEY_OFFER_TRIGGER", this.x.a());
            }
            for (int i2 = 0; i2 < this.w.length; i2++) {
                bundle.putBundle("com.fortumo.android.bundle.KEY_OFFER_PREFIX" + i2, this.w[i2].j());
            }
        }
        bundle.putInt("com.fortumo.android.bundle.IS_DCB", this.d);
        bundle.putInt("com.fortumo.android.bundle.PRICE_COUNT", this.e.size());
        String str = "FortumoService persisting " + this.e.size() + " actions";
        while (this.e.size() > 0) {
            bundle.putBundle("com.fortumo.android.bundle.DCB_" + i, l().a());
            i++;
        }
        return bundle;
    }

    public final String q() {
        return this.v;
    }

    public final void j(String str) {
        this.v = str;
    }

    public final void r() {
        this.D.clear();
    }

    public final String toString() {
        return null;
    }

    public final void a(cz[] czVarArr) {
        this.w = czVarArr;
    }

    public final cz[] s() {
        return this.w;
    }

    public final void a(cd cdVar) {
        this.x = cdVar;
    }

    public final cd t() {
        return this.x;
    }

    public final void k(String str) {
        this.u = str;
    }

    public final String u() {
        return this.u;
    }

    public final void l(String str) {
        this.t = str;
    }

    public final String v() {
        return this.t;
    }

    public final void m(String str) {
        this.h = str;
    }

    public final String w() {
        return this.h;
    }

    public final void n(String str) {
        this.y = str;
    }

    public final void o(String str) {
        this.z = str;
    }

    public final void p(String str) {
        this.A = str;
    }

    public final void a(long j) {
        this.j = j;
    }

    public final long x() {
        return this.j;
    }

    public final void q(String str) {
        this.r = str;
    }

    public final String y() {
        return this.r;
    }

    public final void r(String str) {
        this.s = str;
    }

    public final String z() {
        return this.s;
    }

    public final void b(bx bxVar) {
        this.f = bxVar;
    }

    public final bx A() {
        return this.f;
    }

    public final void s(String str) {
        this.C = str;
    }

    public final String B() {
        return this.C;
    }
}
