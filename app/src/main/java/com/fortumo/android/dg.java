package com.fortumo.android;

import android.support.v4.os.EnvironmentCompat;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class dg {
    private df a;
    private cy b;

    public dg() {
    }

    public static String b(String str) {
        if (str != null) {
            String strReplaceAll = str.replaceAll("[^A-Z_a-z0-9\\-]", "");
            return strReplaceAll.substring(0, Math.min(strReplaceAll.length(), 32));
        }
        return str;
    }

    public dg(cy cyVar) {
        this.b = cyVar;
        this.a = new df();
        this.a.n = System.currentTimeMillis();
        this.a.h = cyVar.b();
        this.a.i = cyVar.d();
        this.a.l = cyVar.c();
        if (cyVar.m() != 0) {
            this.a.d = EnvironmentCompat.MEDIA_UNKNOWN;
            this.a.c = EnvironmentCompat.MEDIA_UNKNOWN;
        }
    }

    public dg(String str, String str2, long j) {
        this.a = new df();
        this.a.n = j;
        this.a.h = str;
        this.a.l = str2;
        this.a.d = EnvironmentCompat.MEDIA_UNKNOWN;
        this.a.c = EnvironmentCompat.MEDIA_UNKNOWN;
    }

    public final dg a(Cdo cdo) {
        if (this.b.m() != 0) {
            this.a.d = EnvironmentCompat.MEDIA_UNKNOWN;
            this.a.c = EnvironmentCompat.MEDIA_UNKNOWN;
        } else {
            this.a.d = cdo.g();
            this.a.c = cdo.f();
        }
        String str = "SKU from price: " + cdo.u();
        this.a.f = cdo.u();
        this.a.j = cdo.c();
        this.a.z = cdo.a();
        this.a.y = cdo.b();
        this.a.x = cdo.t();
        if (cdo.r()) {
            this.a.o = cdo.q();
        }
        this.a.w = cdo.h();
        this.a.u = cdo.o();
        this.a.v = cdo.n();
        if (!TextUtils.isEmpty(cdo.j()) && !TextUtils.isEmpty(cdo.k()) && !TextUtils.isEmpty(cdo.i())) {
            this.a.q = cdo.j();
            this.a.p = cdo.i();
            this.a.s = cdo.k();
            this.a.t = cdo.m();
            if (cdo.l()) {
                this.a.r = 3;
            } else {
                this.a.r = 1;
            }
        }
        return this;
    }

    public final dg a(int i) {
        a(this.b.a(i));
        return this;
    }

    public final dg a(String str, int i) {
        this.a.e = b(str);
        this.a.g = i;
        return this;
    }

    public final dg a(String str) {
        this.a.k = str;
        return this;
    }

    public final df a() {
        return this.a;
    }
}
