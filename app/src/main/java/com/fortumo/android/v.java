package com.fortumo.android;

import com.dchoc.idead.servlets.Servlets;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
final class v {
    final String a;
    x b;
    private byte c;
    private long d;
    private List e;

    v(v vVar, long j) {
        this(vVar.a, vVar.c, j);
        this.b = vVar.b;
        this.d = vVar.d;
    }

    private v(String str, byte b, long j) {
        this.e = new ArrayList();
        this.a = str;
        this.c = b;
        this.e.add(new q((byte) 1, j));
    }

    final void a(q qVar) {
        this.e.add(qVar);
    }

    final long a() {
        return ((q) this.e.get(0)).a;
    }

    public final String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("{hook: " + this.a + ", ad: " + this.b.b + ", transitions: [");
        Iterator it = this.e.iterator();
        while (it.hasNext()) {
            sb.append((q) it.next());
            sb.append(Servlets.VALUE_SEPARATOR);
        }
        sb.append("]}");
        return sb.toString();
    }
}
