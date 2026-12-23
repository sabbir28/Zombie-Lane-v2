package com.flurry.android;

import android.content.DialogInterface;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class ar implements DialogInterface.OnClickListener {
    private /* synthetic */ bj a;
    private /* synthetic */ int b;
    private /* synthetic */ ap c;

    ar(ap apVar, bj bjVar, int i) {
        this.c = apVar;
        this.a = bjVar;
        this.b = i;
    }

    @Override // android.content.DialogInterface.OnClickListener
    public final void onClick(DialogInterface dialogInterface, int i) {
        HashMap map = new HashMap();
        map.put("sourceEvent", this.a.a);
        this.c.a("userCanceled", map, this.c.c, this.c.b, this.c.d, this.b + 1);
        dialogInterface.dismiss();
        if (this.c.g == null || this.c.b() != 3) {
            return;
        }
        this.c.g.start();
    }
}
