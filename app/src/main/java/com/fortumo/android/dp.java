package com.fortumo.android;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public class dp {
    private ds a;
    private String b;

    public final void a(ds dsVar) {
        this.a = dsVar;
    }

    public final void a(Context context, String str, String str2) {
        boolean z;
        try {
            if (eu.f(context)) {
                throw new ed(true, -72, "Airplane mode is enabled.");
            }
            if (!eu.b(context)) {
                throw new ed(true, -71, "No SIM card installed or SIM card isn't ready.");
            }
            if (!eu.a()) {
                throw new ed(true, -73, "Device isn't registered to a network.");
            }
            ew ewVarC = eu.c(context);
            if (ewVarC.a == -1 || ewVarC.b == -1) {
                if (this.a != null) {
                    this.a.a(new ed(true, -7, "Couldn't detect mcc and/or mnc"));
                }
            } else {
                dk dkVar = new dk(context, str, str2);
                dkVar.a(this.b);
                try {
                    z = dkVar.a(ewVarC.a, ewVarC.b) == null;
                } catch (ed e) {
                    z = true;
                }
                new el(context, z).a(new dq(this, dkVar, ewVarC), str, str2, ewVarC.a, ewVarC.b, this.b);
            }
        } catch (ed e2) {
            if (this.a != null) {
                this.a.a(e2);
            }
        }
    }

    public final void a(String str) {
        this.b = str;
    }
}
