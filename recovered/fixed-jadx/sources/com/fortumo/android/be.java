package com.fortumo.android;

import android.content.DialogInterface;

/* JADX INFO: loaded from: classes.dex */
final class be implements DialogInterface.OnClickListener {
    private /* synthetic */ FortumoActivity a;

    be(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        try {
            switch (i) {
                case -2:
                    this.a.a(false);
                    aa.a("Payment confirmation declined");
                    aa.a("Payment declined");
                    break;
                case -1:
                    this.a.showDialog(2);
                    aa.a("Payment confirmation accepted");
                    FortumoActivity.j(this.a);
                    break;
                default:
                    return;
            }
        } catch (Exception e) {
            eo.a(e);
            this.a.a(this.a.c);
        }
    }
}
