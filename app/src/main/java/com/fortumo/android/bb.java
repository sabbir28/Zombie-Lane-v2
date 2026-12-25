package com.fortumo.android;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
final class bb extends Thread {
    private /* synthetic */ String a;
    private /* synthetic */ ba b;

    bb(ba baVar, String str) {
        this.b = baVar;
        this.a = str;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        if (!TextUtils.equals("msisdn", this.b.b.p)) {
            FortumoActivity.a(this.b.b, this.b.b.p, this.a);
        } else {
            FortumoActivity.a(this.b.b, this.a);
        }
    }
}
