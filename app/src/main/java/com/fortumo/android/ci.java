package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class ci implements DialogInterface.OnCancelListener {
    private /* synthetic */ cg a;

    ci(cg cgVar) {
        this.a = cgVar;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        if (this.a.d != null) {
            this.a.d.onCancel(dialogInterface);
        }
    }
}
