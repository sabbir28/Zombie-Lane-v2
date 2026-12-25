package com.fortumo.android;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
final class aq implements Runnable {
    final /* synthetic */ ap a;

    aq(ap apVar) {
        this.a = apVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.a.a.b == null) {
            eo.a("ServiceFetcher is null, creating one");
            if (!this.a.a.a()) {
                this.a.a.e();
            }
        }
        if (this.a.a.i == 1 && !TextUtils.isEmpty(this.a.a.g) && this.a.a.n.a(this.a.a.g, this.a.a.e, this.a.a.f)) {
            this.a.a.o = false;
        } else {
            this.a.a.runOnUiThread(new ar(this));
        }
    }
}
