package com.flurry.android;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class e extends an {
    private /* synthetic */ Context a;
    private /* synthetic */ boolean b;
    private /* synthetic */ FlurryAgent c;

    e(FlurryAgent flurryAgent, Context context, boolean z) {
        this.c = flurryAgent;
        this.a = context;
        this.b = z;
    }

    @Override // com.flurry.android.an
    public final void a() {
        if (!this.c.t) {
            this.c.b(this.a);
        }
        FlurryAgent.a(this.c, this.a, this.b);
    }
}
