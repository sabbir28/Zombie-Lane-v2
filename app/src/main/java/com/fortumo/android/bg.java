package com.fortumo.android;

import android.content.DialogInterface;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
final class bg implements DialogInterface.OnClickListener {
    private /* synthetic */ FortumoActivity a;

    bg(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        try {
            switch (i) {
                case -3:
                    this.a.showDialog(3);
                    break;
                case -2:
                    this.a.a(false);
                    aa.a("Payment declined");
                    break;
                case -1:
                    if (!TextUtils.isEmpty(this.a.d.o()) || !TextUtils.isEmpty(this.a.d.B())) {
                        this.a.showDialog(6);
                    } else {
                        this.a.showDialog(2);
                        FortumoActivity.j(this.a);
                    }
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
