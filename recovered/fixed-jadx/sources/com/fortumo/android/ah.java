package com.fortumo.android;

import android.app.AlertDialog;

/* JADX INFO: loaded from: classes.dex */
final class ah implements Runnable {
    private /* synthetic */ AlertDialog a;
    private /* synthetic */ int b;
    private /* synthetic */ FortumoActivity c;

    ah(FortumoActivity fortumoActivity, AlertDialog alertDialog, int i) {
        this.c = fortumoActivity;
        this.a = alertDialog;
        this.b = i;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (!this.a.isShowing() || this.b >= this.c.l.length) {
            return;
        }
        this.a.setMessage(this.c.l[this.b]);
        this.c.a(this.a, this.b + 1);
    }
}
