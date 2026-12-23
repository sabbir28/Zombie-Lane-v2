package com.fortumo.android;

/* JADX INFO: loaded from: classes.dex */
public final class cj {
    private cg a = new cg();

    public final cg a() {
        return this.a;
    }

    public final cj a(String str) {
        this.a.a.add(new cq(str));
        return this;
    }

    public final cj a(String str, String str2, String str3, String str4, String str5, int i, boolean z) {
        this.a.a.add(new cm(str, str2, str3, str4, str5, i, z));
        return this;
    }

    public final cj a(String str, String str2, boolean z, int i, String str3, boolean z2) {
        this.a.a.add(new cf(str, str2, z, i, str3, z2));
        return this;
    }

    public final cj a(String str, ck[] ckVarArr, int i, int i2, String str2, boolean z) {
        this.a.a.add(new co(str, ckVarArr, i, i2, str2, z));
        return this;
    }

    public final cj b(String str) {
        cr crVar = new cr(str);
        crVar.a(this.a);
        this.a.a.add(crVar);
        return this;
    }

    public final cj b(String str, ck[] ckVarArr, int i, int i2, String str2, boolean z) {
        this.a.a.add(new cp(str, ckVarArr, i, i2, str2, z));
        return this;
    }
}
