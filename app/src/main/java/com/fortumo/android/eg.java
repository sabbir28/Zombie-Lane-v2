package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class eg implements Runnable {
    private /* synthetic */ ez a;
    private /* synthetic */ ef b;

    eg(ef efVar, ez ezVar) {
        this.b = efVar;
        this.a = ezVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.b.a.b(this.a);
    }
}
