package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class bj implements DialogInterface.OnClickListener {
    private /* synthetic */ FortumoActivity a;

    bj(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        this.a.n.a(this.a.a.b());
        this.a.dismissDialog(12);
    }
}
