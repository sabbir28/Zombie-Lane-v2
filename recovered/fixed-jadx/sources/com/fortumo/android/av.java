package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class av implements DialogInterface.OnClickListener {
    private /* synthetic */ int a;
    private /* synthetic */ FortumoActivity b;

    av(FortumoActivity fortumoActivity, int i) {
        this.b = fortumoActivity;
        this.a = i;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        if (this.a >= 0) {
            this.b.showDialog(this.a);
        }
    }
}
