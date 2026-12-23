package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class di implements Runnable {
    private /* synthetic */ dh a;

    di(dh dhVar) {
        this.a = dhVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.a.b();
    }
}
