package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class dr extends Thread {
    private /* synthetic */ dq a;

    dr(dq dqVar) {
        this.a = dqVar;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        this.a.a.b();
    }
}
