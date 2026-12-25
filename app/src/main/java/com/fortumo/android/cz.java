package com.fortumo.android;

import android.graphics.Bitmap;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
public final class cz {
    private String a;
    private String b;
    private String c;
    private String d;
    private Bitmap e;
    private String f;
    private int g;
    private boolean h;
    private String i;

    public cz(Bundle bundle) {
        this();
        this.a = bundle.getString("com.fortumo.android.key.GUID");
        this.b = bundle.getString("com.fortumo.android.key.NAME");
        this.c = bundle.getString("com.fortumo.android.key.DESCRIPTION");
        this.d = bundle.getString("com.fortumo.android.key.URL");
        this.e = null;
        this.f = bundle.getString("com.fortumo.android.key.ICON_URL");
        this.g = bundle.getInt("com.fortumo.android.key.CREDIT_AMMOUNT");
        this.i = bundle.getString("com.fortumo.android.key.PRICE_CODE");
    }

    public cz() {
        this.h = false;
    }

    public final void a(String str) {
        this.a = str;
    }

    public final void b(String str) {
        this.b = str;
    }

    public final void c(String str) {
        this.c = str;
    }

    public final void d(String str) {
        this.d = str;
    }

    public final String a() {
        return this.i;
    }

    public final void e(String str) {
        this.i = str;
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

    public final String e() {
        return this.d;
    }

    public final Bitmap f() {
        return this.e;
    }

    public final void a(Bitmap bitmap) {
        this.e = bitmap;
    }

    public final void f(String str) {
        this.f = str;
    }

    public final String g() {
        return this.f;
    }

    public final int h() {
        return this.g;
    }

    public final void a(int i) {
        this.g = i;
    }

    public final synchronized boolean i() {
        return this.h;
    }

    public final synchronized void a(boolean z) {
        this.h = z;
    }

    public final Bundle j() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.key.GUID", this.a);
        bundle.putString("com.fortumo.android.key.NAME", this.b);
        bundle.putString("com.fortumo.android.key.DESCRIPTION", this.c);
        bundle.putString("com.fortumo.android.key.URL", this.d);
        bundle.putString("com.fortumo.android.key.ICON_URL", this.f);
        bundle.putString("com.fortumo.android.key.PRICE_CODE", this.i);
        bundle.putInt("com.fortumo.android.key.CREDIT_AMMOUNT", this.g);
        return bundle;
    }
}
