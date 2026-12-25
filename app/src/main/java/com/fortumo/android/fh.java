package com.fortumo.android;

import android.content.DialogInterface;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
final class fh implements View.OnClickListener {
    private /* synthetic */ DialogInterface.OnClickListener a;
    private /* synthetic */ fe b;

    fh(fe feVar, DialogInterface.OnClickListener onClickListener) {
        this.b = feVar;
        this.a = onClickListener;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        this.b.a.dismiss();
        if (this.a != null) {
            this.a.onClick(this.b.a, -1);
        }
    }
}
