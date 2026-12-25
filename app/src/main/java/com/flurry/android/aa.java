package com.flurry.android;

import java.util.ArrayList;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class aa {
    private Map<String, List<AdUnit>> a = new HashMap();

    aa() {
    }

    final synchronized void a(List<AdUnit> list) {
        for (AdUnit adUnit : list) {
            String string = adUnit.a().toString();
            List<AdUnit> arrayList = this.a.get(string);
            if (arrayList == null) {
                arrayList = new ArrayList<>();
            }
            arrayList.add(adUnit);
            this.a.put(string, arrayList);
        }
    }

    final synchronized AdUnit a(String str) {
        AdUnit next;
        List<AdUnit> list = this.a.get(str);
        if (list != null) {
            Iterator<AdUnit> it = list.iterator();
            while (it.hasNext()) {
                next = it.next();
                if (ac.a(next.b().longValue()) && next.c().size() > 0) {
                    it.remove();
                }
            }
            next = null;
        } else {
            next = null;
        }
        return next;
    }

    final synchronized List<AdUnit> a(String str, int i) {
        ArrayList arrayList;
        arrayList = new ArrayList();
        List<AdUnit> list = this.a.get(str);
        if (list != null) {
            Iterator<AdUnit> it = list.iterator();
            while (it.hasNext() && arrayList.size() <= i) {
                AdUnit next = it.next();
                if (ac.a(next.b().longValue()) && next.d().intValue() == 1 && next.c().size() > 0) {
                    arrayList.add(next);
                    it.remove();
                }
            }
        }
        return arrayList;
    }

    final synchronized boolean b(String str) {
        boolean z;
        List<AdUnit> list = this.a.get(str);
        if (list == null || list.isEmpty()) {
            z = false;
        } else {
            Iterator<AdUnit> it = list.iterator();
            while (it.hasNext()) {
                if (ac.a(it.next().b().longValue())) {
                    z = true;
                }
            }
            z = false;
        }
        return z;
    }
}
