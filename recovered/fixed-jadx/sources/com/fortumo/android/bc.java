package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class bc implements Runnable {
    private /* synthetic */ ba a;

    bc(ba baVar) {
        this.a = baVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str = "User entered an invalid value=" + ((Object) this.a.a.getText()) + " for param=" + this.a.b.p;
        this.a.b.showDialog(11);
    }
}
