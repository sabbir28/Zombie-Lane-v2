package com.fortumo.android;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class ab implements Runnable {
    private /* synthetic */ Context a;

    ab(Context context) {
        this.a = context;
    }

    @Override // java.lang.Runnable
    public final void run() {
        d.a(this.a);
    }
}
