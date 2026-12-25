package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class bh implements DialogInterface.OnClickListener {
    private /* synthetic */ FortumoActivity a;

    bh(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        this.a.dismissDialog(13);
        aa.a("Offers declined");
        this.a.finish();
    }
}
