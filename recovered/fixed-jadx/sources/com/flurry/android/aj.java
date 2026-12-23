package com.flurry.android;

import android.content.Context;
import android.view.ViewGroup;

/* JADX INFO: loaded from: classes.dex */
abstract class aj {
    protected String a;

    aj(AdUnit adUnit) {
        if (adUnit != null) {
            this.a = adUnit.a().toString();
        }
    }

    abstract void a(Context context, ViewGroup viewGroup);
}
