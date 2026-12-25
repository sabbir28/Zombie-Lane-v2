package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class dd extends Thread {
    final /* synthetic */ dc a;
    private /* synthetic */ df b;

    dd(dc dcVar, df dfVar) {
        this.a = dcVar;
        this.b = dfVar;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        this.b.m();
        this.b.a(0);
        this.b.b(this.a.a);
        ca caVar = (ca) this.a.b.t().a(0);
        caVar.c();
        if (caVar != null) {
            try {
                aa.a("Offers: notify server");
                caVar.a(this.a.b, this.b, this.a.d);
                this.b.a(0);
            } catch (ed e) {
                aa.a("Offers: notify failed");
            }
            new eb(this.a.c, this.a.a).a(this.b, new de(this), true, 22);
        }
        if (this.a.d != null) {
            this.a.d.a(this.b);
        }
    }
}
