package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class bi implements DialogInterface.OnCancelListener {
    private /* synthetic */ FortumoActivity a;

    bi(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        this.a.dismissDialog(13);
        aa.a("Offers declined");
        this.a.finish();
    }
}
