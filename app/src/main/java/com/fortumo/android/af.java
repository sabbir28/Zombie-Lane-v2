package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class af implements DialogInterface.OnCancelListener {
    private /* synthetic */ FortumoActivity a;

    af(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        this.a.a(true);
        aa.a("Fetching canceled");
    }
}
