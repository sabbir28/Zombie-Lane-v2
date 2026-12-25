package com.fortumo.android;

import android.view.View;

/* JADX INFO: loaded from: classes.dex */
final class ch implements View.OnClickListener {
    private /* synthetic */ cg a;

    ch(cg cgVar) {
        this.a = cgVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        cg.a(this.a);
    }
}
