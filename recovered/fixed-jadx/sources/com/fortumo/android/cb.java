package com.fortumo.android;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public final class cb implements Serializable {
    private String a;
    private String b;
    private boolean c;

    public cb(String str, String str2, boolean z) {
        this.a = str;
        this.b = str2;
        this.c = z;
    }

    protected final String a() {
        return this.a;
    }

    protected final void a(String str) {
        this.b = str;
    }

    protected final String b() {
        return this.b;
    }

    protected final boolean c() {
        return this.c;
    }
}
