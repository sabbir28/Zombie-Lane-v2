package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class aw implements DialogInterface.OnCancelListener {
    private /* synthetic */ int a;
    private /* synthetic */ FortumoActivity b;

    aw(FortumoActivity fortumoActivity, int i) {
        this.b = fortumoActivity;
        this.a = i;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        if (this.a >= 0) {
            this.b.showDialog(this.a);
        }
    }
}
