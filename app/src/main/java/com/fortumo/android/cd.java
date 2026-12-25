package com.fortumo.android;

import android.content.Context;
import android.os.Bundle;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class cd implements bx {
    private ArrayList a;
    private String b;
    private String c;

    public cd(Context context, cy cyVar, Bundle bundle) {
        this(bundle.getString("com.fortumo.android.bundle.TRIGGER_TYPE"), bundle.getString("com.fortumo.android.bundle.TRIGGER_PATTERN"));
        int i = bundle.getInt("com.fortumo.android.bundle.TRIGGER_REACTION_COUNT");
        for (int i2 = 0; i2 < i; i2++) {
            Bundle bundle2 = bundle.getBundle("com.fortumo.android.bundle.TRIGGER_REACTION" + i2);
            if (bundle2 != null) {
                this.a.add(bz.a(context, cyVar, bundle2));
            }
        }
    }

    public cd(String str, String str2) {
        this.a = new ArrayList();
        this.b = str;
        this.c = str2;
    }

    @Override // com.fortumo.android.bx
    public final void a(cy cyVar, df dfVar, dm dmVar) {
        throw new RuntimeException((String) null);
    }

    @Override // com.fortumo.android.bx
    public final void a(cb cbVar) {
        if (cbVar.a().equalsIgnoreCase("type")) {
            this.b = cbVar.b();
        } else if (cbVar.a().equalsIgnoreCase("pattern")) {
            this.c = cbVar.b();
        }
    }

    @Override // com.fortumo.android.bx
    public final String b() {
        return this.b;
    }

    @Override // com.fortumo.android.bx
    public final Bundle a() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.bundle.TYPE", "trigger");
        bundle.putString("com.fortumo.android.bundle.TRIGGER_TYPE", this.b);
        bundle.putString("com.fortumo.android.bundle.TRIGGER_PATTERN", this.c);
        bundle.putInt("com.fortumo.android.bundle.TRIGGER_REACTION_COUNT", this.a.size());
        int i = 0;
        while (true) {
            int i2 = i;
            if (i2 < this.a.size()) {
                bundle.putBundle("com.fortumo.android.bundle.TRIGGER_REACTION" + i2, ((bx) this.a.get(i2)).a());
                i = i2 + 1;
            } else {
                return bundle;
            }
        }
    }

    public final bx a(int i) {
        return (bx) this.a.get(i);
    }

    public final int c() {
        return this.a.size();
    }

    public final String d() {
        return this.b;
    }

    public final String e() {
        return this.c;
    }

    public final void a(bx bxVar) {
        String str = "Added reaction: " + bxVar.b() + ".";
        this.a.add(bxVar);
    }
}
