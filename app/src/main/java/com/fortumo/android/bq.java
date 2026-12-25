package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class bq implements Runnable {
    private /* synthetic */ df a;
    private /* synthetic */ FortumoService b;

    bq(FortumoService fortumoService, df dfVar) {
        this.b = fortumoService;
        this.a = dfVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.b.d != null) {
            this.b.d.a(this.a);
        }
    }
}
