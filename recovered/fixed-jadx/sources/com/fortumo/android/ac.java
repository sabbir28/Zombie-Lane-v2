package com.fortumo.android;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
final class ac implements ds {
    private /* synthetic */ ad a;

    ac(ad adVar) {
        this.a = adVar;
    }

    @Override // com.fortumo.android.ds
    public final void a(cy cyVar) {
        synchronized (this.a) {
            this.a.a = cyVar != null;
            this.a.notify();
        }
    }

    @Override // com.fortumo.android.ds
    public final void a(IOException iOException) {
        synchronized (this.a) {
            if (iOException instanceof ed) {
                switch (((ed) iOException).c()) {
                    case -71:
                    case 2:
                    case 3:
                    case 5:
                    case 6:
                    case 7:
                    case 31:
                    case 32:
                    case 51:
                        this.a.a = false;
                        break;
                }
            }
            this.a.notify();
        }
    }
}
