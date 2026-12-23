package com.fortumo.android;

import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
final class h {
    private int b = 100;
    private LinkedHashMap a = new s(this, ((int) Math.ceil(133.3333282470703d)) + 1);

    h() {
    }

    final synchronized List a() {
        return new ArrayList(this.a.entrySet());
    }
}
