package com.fortumo.android;

import java.io.Serializable;

/* JADX INFO: renamed from: com.fortumo.android.do, reason: invalid class name */
/* JADX INFO: loaded from: classes.dex */
public final class Cdo implements Serializable {
    private String a;
    private String b;
    private String c;
    private boolean d;
    private String e;
    private String f;
    private String g;
    private String h;
    private String i;
    private String j;
    private String k;
    private String l;
    private boolean m = true;
    private double n = 1.0d;
    private String o;
    private String p;
    private String q;
    private String r;
    private String s;
    private String t;
    private boolean u;

    public final String a() {
        return this.a;
    }

    public final void a(String str) {
        this.a = str;
    }

    public final String b() {
        return this.b;
    }

    public final void b(String str) {
        this.b = str;
    }

    public final String c() {
        return this.c;
    }

    public final void c(String str) {
        this.c = str;
    }

    public final boolean d() {
        return this.d;
    }

    public final void a(boolean z) {
        this.d = z;
    }

    public final String e() {
        return this.e;
    }

    public final void d(String str) {
        this.e = str;
    }

    public final String f() {
        return this.g;
    }

    public final void e(String str) {
        this.g = str;
    }

    public final String g() {
        return this.h;
    }

    public final void f(String str) {
        this.h = str;
    }

    public final void g(String str) {
        this.i = str;
    }

    public final String h() {
        return this.j;
    }

    public final void h(String str) {
        this.j = str;
    }

    public final void i(String str) {
        this.k = str;
    }

    public final String i() {
        return this.q;
    }

    public final void j(String str) {
        this.q = str;
    }

    public final String j() {
        return this.r;
    }

    public final void k(String str) {
        this.r = str;
    }

    public final String k() {
        return this.s;
    }

    public final void l(String str) {
        this.s = str;
    }

    public final boolean l() {
        return this.u;
    }

    public final void b(boolean z) {
        this.u = z;
    }

    public final String toString() {
        return null;
    }

    public final void m(String str) {
        this.t = str;
    }

    public final String m() {
        return this.t;
    }

    public final void n(String str) {
        this.p = str;
    }

    public final String n() {
        return this.p;
    }

    public final void o(String str) {
        this.o = str;
    }

    public final String o() {
        return this.o;
    }

    public final void p(String str) {
        this.l = str;
    }

    public final String p() {
        return this.l;
    }

    public final void a(double d) {
        this.n = d;
    }

    public final double q() {
        return this.n;
    }

    public final boolean r() {
        return this.m;
    }

    public final void c(boolean z) {
        this.m = z;
    }

    public final String s() {
        String strT;
        return (!this.m || this.i == null || (strT = t()) == null) ? this.k : this.k.replaceFirst(this.i, strT);
    }

    public final String t() {
        if (this.m) {
            try {
                return Integer.toString((int) Math.floor(((double) Integer.parseInt(this.i)) * this.n));
            } catch (NumberFormatException e) {
                return this.i;
            }
        }
        return this.i;
    }

    public final void q(String str) {
        this.f = str;
    }

    public final String u() {
        return this.f;
    }
}
