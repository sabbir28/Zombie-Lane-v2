package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class ar implements Runnable {
    private /* synthetic */ aq a;

    ar(aq aqVar) {
        this.a = aqVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        if (this.a.a.a.b != null) {
            this.a.a.a.o = true;
            this.a.a.a.b.a(this.a.a.a, this.a.a.a.e, this.a.a.a.f);
        } else {
            eo.c("ServiceFetcher seems to be null in onServiceConnected(), Activity probably lost, aborting ..");
            this.a.a.a.e();
        }
    }
}
