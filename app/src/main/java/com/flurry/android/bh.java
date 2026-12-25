package com.flurry.android;

import android.content.Context;
import android.view.ViewGroup;
import java.lang.ref.WeakReference;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
final class bh extends aj {
    private String b;
    private WeakReference<r> c;

    bh(r rVar, AdUnit adUnit) {
        super(adUnit);
        this.b = getClass().getSimpleName();
        this.c = new WeakReference<>(rVar);
    }

    /* JADX WARN: Code duplicated, block: B:27:0x008f  */
    @Override // com.flurry.android.aj
    final void a(Context context, ViewGroup viewGroup) {
        int childCount;
        r rVar = this.c.get();
        if (rVar != null) {
            bo boVarB = FlurryAgent.b();
            x xVarA = boVarB.d.a(boVarB, context, viewGroup, this.a);
            xVarA.removeAllViews();
            rVar.initLayout(context);
            if (viewGroup != xVarA.getParent() && xVarA.getParent() == null) {
                int childCount2 = viewGroup.getChildCount();
                if (rVar.c == null || rVar.c.c().size() < 1) {
                    childCount = childCount2;
                } else {
                    String string = rVar.c.c().get(0).d().e().toString();
                    if (string.length() != 3) {
                        childCount = childCount2;
                    } else if (string.charAt(0) == 't') {
                        childCount = 0;
                    } else if (string.charAt(0) == 'b') {
                        childCount = viewGroup.getChildCount();
                    } else {
                        childCount = childCount2;
                    }
                }
                viewGroup.addView(xVarA, childCount);
            }
            if (rVar.getParent() == null) {
                xVarA.addView(rVar);
            }
            rVar.a(viewGroup, xVarA);
            rVar.a("rendered", Collections.emptyMap());
        }
    }
}
