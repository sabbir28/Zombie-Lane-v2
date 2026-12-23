package com.fortumo.android;

import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
final class ef extends Thread {
    final /* synthetic */ ee a;
    private /* synthetic */ eh b;
    private /* synthetic */ Handler c;

    ef(ee eeVar, eh ehVar, Handler handler) {
        this.a = eeVar;
        this.b = ehVar;
        this.c = handler;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        this.c.post(new eg(this, this.a.a(this.b)));
    }
}
