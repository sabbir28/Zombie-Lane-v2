package com.paypal.android.b;

import android.view.animation.Animation;

/* JADX INFO: loaded from: classes.dex */
public final class l extends Thread {
    private j a;
    private Animation b;

    public l(j jVar, Animation animation) {
        this.a = jVar;
        this.b = animation;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        this.a.startAnimation(this.b);
    }
}
