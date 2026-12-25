package com.flurry.android;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
final class f extends an {
    private /* synthetic */ Context a;
    private /* synthetic */ bo b;

    f(bo boVar, Context context) {
        this.b = boVar;
        this.a = context;
    }

    @Override // com.flurry.android.an
    public final void a() {
        this.b.b(this.b.a("", ac.c(this.a), ac.d(this.a), true, (FlurryAdSize) null));
    }
}
