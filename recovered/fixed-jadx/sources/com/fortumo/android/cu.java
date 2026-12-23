package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class cu implements Runnable {
    private /* synthetic */ df a;
    private /* synthetic */ ct b;

    cu(ct ctVar, df dfVar) {
        this.b = ctVar;
        this.a = dfVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            boolean z = this.a.f() == 2;
            boolean z2 = this.a.f() == 3;
            if (!z && !z2) {
                try {
                    this.b.g.a();
                } catch (Exception e) {
                }
            }
            if (this.a.k() == 1 && this.a.f() == 1 && !Fortumo.isPaymentBroadcastEnabled(this.b.d) && this.b.f.m() == 0) {
                eo.c("Double optin message was not sent, payment status overridden to MESSAGE_STATUS_FAILED");
                this.a.a(3);
            }
            synchronized (ct.b) {
                ct.b.remove(this.a);
            }
            if (this.b.e != null) {
                this.b.e.a(this.a);
            }
            String str = "Payment completed with billingstatus: " + this.a.f();
            String str2 = "Time taken: " + (System.currentTimeMillis() - this.a.o()) + "ms";
            if (this.a.u()) {
                ct.a(this.a, this.b.f);
            }
        } catch (Exception e2) {
            if (this.b.e != null) {
                this.b.e.a(this.a);
            }
            if (e2 instanceof InterruptedException) {
                return;
            }
            eo.a(e2);
        }
    }
}
