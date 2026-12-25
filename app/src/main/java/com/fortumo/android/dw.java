package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class dw extends Thread {
    final /* synthetic */ dv a;
    private /* synthetic */ df b;

    dw(dv dvVar, df dfVar) {
        this.a = dvVar;
        this.b = dfVar;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        try {
            String str = "confirmation pattern:" + this.b.y();
            String str2 = "failed pattern:" + this.b.z();
            this.b.a(1);
            synchronized (this.b) {
                if (!this.b.a()) {
                    a();
                } else if (!this.b.b(this.a.c)) {
                    a();
                } else {
                    this.b.a(this.a.d);
                    this.a.b(this.b);
                    eb ebVar = new eb(this.a.d, this.a.c);
                    ebVar.a();
                    ebVar.a(this.b, new dx(this), false, 18);
                }
            }
        } catch (Exception e) {
            if (!(e instanceof InterruptedException)) {
                eo.a(e);
            }
            if (this.a.e != null) {
                this.a.e.a(this.b);
            }
        }
    }

    private void a() {
        synchronized (this.b) {
            this.b.a(3);
            this.a.g.b();
        }
    }
}
