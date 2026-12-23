package com.paypal.android.a;

import com.paypal.android.MEP.PayPal;
import junit.framework.Assert;

/* JADX INFO: loaded from: classes.dex */
class i implements com.paypal.android.c.a {
    i() {
    }

    @Override // com.paypal.android.c.a
    public final void a(int i, Object obj) {
        Assert.assertTrue(i == 8);
        PayPal.getInstance().setLibraryInitialized(true);
        PayPal.getInstance().onInitializeCompletedOK(i, obj);
    }

    @Override // com.paypal.android.c.a
    public final void b(int i, Object obj) {
        Assert.assertTrue(i == 8);
        PayPal.getInstance().setLibraryInitialized(false);
        PayPal.getInstance().onInitializeCompletedError(i, obj);
    }
}
