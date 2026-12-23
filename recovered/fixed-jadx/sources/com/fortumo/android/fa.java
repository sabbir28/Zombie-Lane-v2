package com.fortumo.android;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
final class fa implements View.OnClickListener {
    private /* synthetic */ FortumoActivity a;

    fa(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        this.a.b();
    }
}
