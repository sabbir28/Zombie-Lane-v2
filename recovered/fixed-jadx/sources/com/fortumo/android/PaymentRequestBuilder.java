package com.fortumo.android;

import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class PaymentRequestBuilder {
    private PaymentRequest a = new PaymentRequest();

    public PaymentRequest build() {
        if (!this.a.a && TextUtils.isEmpty(this.a.c)) {
            throw new IllegalStateException("Product name is empty or invalid. Please specify a valid product name for non-consumable item by calling setProductName().");
        }
        if (er.a() == null && (TextUtils.isEmpty(this.a.f) || TextUtils.isEmpty(this.a.g))) {
            throw new IllegalStateException("No valid serviceId/appSecret found in bundled resources. You probably want to specify service manually by calling setService(String, String)");
        }
        return this.a;
    }

    public PaymentRequestBuilder setConsumable(boolean z) {
        this.a.a = z;
        return this;
    }

    public PaymentRequestBuilder setCreditsMultiplier(double d) {
        this.a.e = d;
        return this;
    }

    public PaymentRequestBuilder setDisplayString(String str) {
        this.a.b = str;
        return this;
    }

    public PaymentRequestBuilder setProductName(String str) {
        this.a.c = dg.b(str);
        return this;
    }

    public PaymentRequestBuilder setService(String str, String str2) {
        this.a.f = str;
        this.a.g = str2;
        return this;
    }

    public PaymentRequestBuilder setSku(String str) {
        this.a.d = dg.b(str);
        return this;
    }
}
