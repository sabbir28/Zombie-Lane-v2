package com.flurry.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class s implements DialogInterface.OnShowListener {
    private /* synthetic */ bf a;

    s(bf bfVar) {
        this.a = bfVar;
    }

    @Override // android.content.DialogInterface.OnShowListener
    public final void onShow(DialogInterface dialogInterface) {
        if (this.a.a.o != null) {
            this.a.a.o.hide();
        }
    }
}
