package com.paypal.android.a;

import com.paypal.android.MEP.PayPal;

/* JADX INFO: loaded from: classes.dex */
public final class n extends Exception {
    private static final long serialVersionUID = 1;

    public n(String str) {
        super(str);
        PayPal.loge("BadPhoneNumberException", "BadPhoneNumberException: " + str);
    }
}
