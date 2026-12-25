package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class bo implements Runnable {
    private /* synthetic */ String a;
    private /* synthetic */ String b;
    private /* synthetic */ String c;
    private /* synthetic */ String d;
    private /* synthetic */ String e;
    private /* synthetic */ boolean f;
    private /* synthetic */ int g;
    private /* synthetic */ FortumoService h;

    bo(FortumoService fortumoService, String str, String str2, String str3, String str4, String str5, boolean z, int i) {
        this.h = fortumoService;
        this.a = str;
        this.b = str2;
        this.c = str3;
        this.d = str4;
        this.e = str5;
        this.f = z;
        this.g = i;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.h.d != null) {
            this.h.d.a(this.a, this.b, this.c, this.d, this.e, this.f, this.g);
        }
    }
}
