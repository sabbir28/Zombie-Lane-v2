package com.fortumo.android;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;

/* JADX INFO: loaded from: classes.dex */
public final class dc implements dl {
    protected SQLiteDatabase a;
    private cy b;
    private Context c;
    private dm d;
    private bw e;

    @Override // com.fortumo.android.dl
    public final void a(Context context, bw bwVar) {
        this.c = context;
        this.e = bwVar;
        if (this.a == null || !this.a.isOpen()) {
            this.a = bwVar.a();
        }
    }

    @Override // com.fortumo.android.dl
    public final void a(cy cyVar) {
        String str = "BasePaymentProcessor.setService " + (cyVar == null ? null : cyVar.b());
        this.b = cyVar;
    }

    @Override // com.fortumo.android.dl
    public final void a() {
        this.e.b();
        this.c = null;
    }

    @Override // com.fortumo.android.dl
    public final void a(dm dmVar) {
        this.d = dmVar;
    }

    @Override // com.fortumo.android.dl
    public final void a(df dfVar) {
        new dd(this, dfVar).start();
    }

    @Override // com.fortumo.android.dl
    public final void a(String str, String str2) {
    }
}
