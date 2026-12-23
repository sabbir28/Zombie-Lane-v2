package com.flurry.android;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class a extends an {
    final /* synthetic */ Context a;
    final /* synthetic */ FlurryAgent b;
    private /* synthetic */ boolean c;

    a(FlurryAgent flurryAgent, boolean z, Context context) {
        this.b = flurryAgent;
        this.c = z;
        this.a = context;
    }

    @Override // com.flurry.android.an
    public final void a() {
        this.b.g();
        this.b.m();
        if (!this.c) {
            this.b.m.postDelayed(new u(this), FlurryAgent.f);
        }
        if (FlurryAgent.l) {
            bm.a("FlurryAgent", "Attempting to persist AdLogs");
            this.b.ab.k();
        }
    }
}
