package com.flurry.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class au implements DialogInterface.OnDismissListener {
    private /* synthetic */ ap a;

    au(ap apVar) {
        this.a = apVar;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        if (this.a.h != null) {
            this.a.h.loadUrl("javascript:if(window.mraid){window.mraid.close();};");
        }
    }
}
