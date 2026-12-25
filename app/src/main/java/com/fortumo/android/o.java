package com.fortumo.android;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class o implements Runnable {
    private /* synthetic */ Context a;
    private /* synthetic */ boolean b;
    private /* synthetic */ d c;

    o(d dVar, Context context, boolean z) {
        this.c = dVar;
        this.a = context;
        this.b = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (!this.c.q) {
            this.c.b(this.a);
        }
        d.a(this.c, this.a, this.b);
    }
}
