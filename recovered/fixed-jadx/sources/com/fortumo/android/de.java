package com.fortumo.android;

import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
final class de implements ec {
    private /* synthetic */ dd a;

    de(dd ddVar) {
        this.a = ddVar;
    }

    @Override // com.fortumo.android.ec
    public final void a(df dfVar) {
        if (dfVar.f() != 2) {
            if (dfVar.f() == 3) {
                this.a.a.d.a(dfVar);
            }
        } else {
            new HashMap().put("billing type", "offer");
            aa.a("Purchase successful");
            dfVar.a(this.a.a.c);
            this.a.a.d.a(dfVar);
        }
    }
}
