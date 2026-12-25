package com.flurry.android;

/* JADX INFO: loaded from: classes.dex */
final class u extends an {
    private /* synthetic */ a a;

    u(a aVar) {
        this.a = aVar;
    }

    @Override // com.flurry.android.an
    public final void a() {
        FlurryAgent.b(this.a.b, this.a.a);
    }
}
