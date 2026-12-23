package com.fortumo.android;

import android.content.DialogInterface;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
final class ag implements DialogInterface.OnCancelListener {
    private /* synthetic */ FortumoActivity a;

    ag(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.DialogInterface.OnCancelListener
    public final void onCancel(DialogInterface dialogInterface) {
        FortumoActivity.n(this.a);
        if (this.a.c != null) {
            Hashtable hashtable = new Hashtable();
            hashtable.put("time", String.valueOf((System.currentTimeMillis() - this.a.c.o()) / 1000));
            hashtable.put("Double opt-in", Boolean.toString(this.a.c.k() != 0));
            aa.a("Purchase canceled");
        }
    }
}
