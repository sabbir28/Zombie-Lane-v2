package com.paypal.android.a;

import com.paypal.android.MEP.PayPal;
import junit.framework.Assert;

/* JADX INFO: loaded from: classes.dex */
class j implements com.paypal.android.c.a {
    j() {
    }

    @Override // com.paypal.android.c.a
    public final void a(int i, Object obj) {
        Assert.assertTrue(i == 12);
        PayPal.getInstance().setLibraryInitialized(false);
    }

    @Override // com.paypal.android.c.a
    public final void b(int i, Object obj) {
        Assert.assertTrue(i == 12);
        PayPal.getInstance().setLibraryInitialized(false);
    }
}
