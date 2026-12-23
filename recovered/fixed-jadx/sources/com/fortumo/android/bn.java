package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class bn implements Runnable {
    private /* synthetic */ df a;
    private /* synthetic */ FortumoService b;

    bn(FortumoService fortumoService, df dfVar) {
        this.b = fortumoService;
        this.a = dfVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.b.d != null) {
            this.b.d.a(this.a);
        } else {
            String str = "onPaymentProcessed()- listener null, can't pass message: " + this.a.t();
        }
    }
}
