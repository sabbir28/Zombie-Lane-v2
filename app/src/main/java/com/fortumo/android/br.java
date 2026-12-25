package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class br implements Runnable {
    private /* synthetic */ cg a;
    private /* synthetic */ FortumoService b;

    br(FortumoService fortumoService, cg cgVar) {
        this.b = fortumoService;
        this.a = cgVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.b.d != null) {
            this.b.d.a(this.a);
            return;
        }
        synchronized (this.b.f) {
            this.b.f.notify();
        }
    }
}
