package com.fortumo.android;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
final class dq implements ds {
    final /* synthetic */ dk a;
    private /* synthetic */ ew b;
    private /* synthetic */ dp c;

    dq(dp dpVar, dk dkVar, ew ewVar) {
        this.c = dpVar;
        this.a = dkVar;
        this.b = ewVar;
    }

    @Override // com.fortumo.android.ds
    public final void a(cy cyVar) {
        if (this.c.a != null) {
            this.c.a.a(cyVar);
            new dr(this).start();
        }
    }

    @Override // com.fortumo.android.ds
    public final void a(IOException iOException) throws Throwable {
        try {
            if (iOException instanceof ed) {
                switch (((ed) iOException).c()) {
                    case -9:
                    case 2:
                    case 3:
                    case 5:
                    case 6:
                    case 7:
                    case 31:
                    case 32:
                    case 51:
                    case 71:
                    case 72:
                        if (this.c.a != null) {
                            this.c.a.a(iOException);
                        }
                        break;
                }
            }
            cy cyVarA = this.a.a(this.b.a, this.b.b);
            if (cyVarA != null) {
                if (this.c.a != null) {
                    this.c.a.a(cyVarA);
                }
            } else {
                this.a.a();
                if (this.c.a != null) {
                    this.c.a.a(new ed(true, -2, "Offline xml is not valid or is not exist."));
                }
            }
        } catch (ed e) {
            if (this.c.a != null) {
                this.c.a.a(e);
            }
        }
    }
}
