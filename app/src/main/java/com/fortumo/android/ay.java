package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class ay implements DialogInterface.OnClickListener {
    private /* synthetic */ FortumoActivity a;

    ay(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        this.a.m = i;
        dialogInterface.dismiss();
        this.a.showDialog(1);
    }
}
