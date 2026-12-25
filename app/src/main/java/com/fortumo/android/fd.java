package com.fortumo.android;

import android.app.Dialog;
import android.content.DialogInterface;
import android.view.View;
import android.widget.Button;

/* JADX INFO: loaded from: classes.dex */
final class fd implements View.OnClickListener {
    private /* synthetic */ Button a;
    private /* synthetic */ Dialog b;
    private /* synthetic */ DialogInterface.OnClickListener c;
    private /* synthetic */ Button d;
    private /* synthetic */ Button e;

    fd(Button button, Dialog dialog, DialogInterface.OnClickListener onClickListener, Button button2, Button button3) {
        this.a = button;
        this.b = dialog;
        this.c = onClickListener;
        this.d = button2;
        this.e = button3;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (view == this.a) {
            this.b.dismiss();
            this.c.onClick(this.b, -1);
        } else if (view == this.d) {
            this.c.onClick(this.b, -3);
        } else if (view == this.e) {
            this.c.onClick(this.b, -2);
        }
    }
}
