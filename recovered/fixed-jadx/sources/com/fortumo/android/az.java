package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class az implements DialogInterface.OnCancelListener {
    private /* synthetic */ FortumoActivity a;

    az(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        this.a.a(true);
    }
}
