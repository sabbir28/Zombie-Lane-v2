package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class cx implements Runnable {
    private /* synthetic */ cy a;
    private /* synthetic */ df b;
    private /* synthetic */ cv c;

    cx(cv cvVar, cy cyVar, df dfVar) {
        this.c = cvVar;
        this.a = cyVar;
        this.b = dfVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.c.m) {
            try {
                this.a.A().a(this.a, this.b, this.c.e);
            } catch (ed e) {
            }
        }
    }
}
