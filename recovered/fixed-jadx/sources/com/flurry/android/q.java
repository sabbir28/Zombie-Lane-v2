package com.flurry.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class q implements DialogInterface.OnDismissListener {
    private /* synthetic */ bf a;

    q(bf bfVar) {
        this.a = bfVar;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        if (this.a.a.j == null || this.a.a.i == null) {
            return;
        }
        this.a.a.i.onHideCustomView();
    }
}
