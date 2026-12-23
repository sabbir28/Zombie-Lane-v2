package com.flurry.android;

import android.content.Context;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class bn {
    private static String a = "FlurryAgent";
    private static Runnable f;
    private Map<String, aj> b = new HashMap();
    private Map<String, WeakReference<x>> c = new HashMap();
    private Map<Context, List<x>> d = new HashMap();
    private Context e;

    bn(Context context) {
        this.e = context;
    }

    final synchronized x a(bo boVar, Context context, ViewGroup viewGroup, String str) {
        x xVar;
        WeakReference<x> weakReference = this.c.get(str);
        if (weakReference == null) {
            xVar = new x(boVar, context, str, viewGroup);
            this.c.put(str, new WeakReference<>(xVar));
        } else {
            xVar = weakReference.get();
        }
        return xVar;
    }

    final synchronized x a(String str) {
        return this.c.containsKey(str) ? this.c.get(str).get() : null;
    }

    final synchronized void a() {
        List<x> list = this.d.get(this.e);
        if (list != null) {
            for (x xVar : list) {
                if (xVar.a() > 0 && !xVar.b()) {
                    a(xVar);
                }
            }
        }
    }

    final synchronized void a(Context context) {
        this.e = context;
    }

    final synchronized void a(x xVar) {
        f = new as(this, xVar);
        if (!xVar.b()) {
            xVar.postDelayed(f, xVar.a());
            xVar.a(true);
        }
    }

    final synchronized void a(String str, aj ajVar) {
        this.b.put(str, ajVar);
    }

    final synchronized void b(x xVar) {
        xVar.a(false);
        String str = "Rotating banner for adSpace: " + xVar.d();
        xVar.f();
        if (xVar.a() > 0) {
            a(xVar);
        }
    }

    final synchronized void b(String str) {
        this.c.remove(str);
    }

    final synchronized aj c(String str) {
        aj baVar;
        baVar = this.b.get(str);
        if (baVar == null) {
            baVar = new ba();
        }
        return baVar;
    }

    final synchronized void d(String str) {
        if (this.b.containsKey(str)) {
            this.b.remove(str);
        }
    }
}
