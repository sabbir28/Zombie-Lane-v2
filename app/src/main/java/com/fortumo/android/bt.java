package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class bt implements Runnable {
    private /* synthetic */ FortumoService a;

    bt(FortumoService fortumoService) {
        this.a = fortumoService;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.a.d != null) {
            this.a.d.a((cz[]) null);
        }
    }
}
