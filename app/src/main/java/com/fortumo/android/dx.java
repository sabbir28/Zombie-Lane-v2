package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
final class dx implements ec {
    private /* synthetic */ dw a;

    dx(dw dwVar) {
        this.a = dwVar;
    }

    @Override // com.fortumo.android.ec
    public final void a(df dfVar) {
        synchronized (dfVar) {
            if (dfVar.f() != 1) {
                aa.a("purchase info from server");
                this.a.a.g.b();
            }
        }
    }
}
