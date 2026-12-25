package com.fortumo.android;

public class PaymentRequestBuilder {
    public PaymentRequestBuilder setService(String serviceId, String inAppSecret) {
        return this;
    }

    public PaymentRequestBuilder setConsumable(boolean consumable) {
        return this;
    }

    public PaymentRequestBuilder setDisplayString(String displayString) {
        return this;
    }

    public PaymentRequest build() {
        return new PaymentRequest();
    }
}
