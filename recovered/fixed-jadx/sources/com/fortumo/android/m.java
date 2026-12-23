package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class m implements Runnable {
    final /* synthetic */ d a;
    private /* synthetic */ boolean b;

    m(d dVar, boolean z) {
        this.a = dVar;
        this.b = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        this.a.e();
        this.a.h();
        if (this.b) {
            return;
        }
        this.a.m.postDelayed(new t(this), d.j);
    }
}
