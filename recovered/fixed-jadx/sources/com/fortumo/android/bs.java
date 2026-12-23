package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class bs implements Runnable {
    private /* synthetic */ FortumoService a;

    bs(FortumoService fortumoService) {
        this.a = fortumoService;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.a.d != null) {
            this.a.d.a(this.a.e.s());
        }
    }
}
