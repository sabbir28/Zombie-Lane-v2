package com.paypal.android.MEP;

import android.content.Context;
import android.content.Intent;

public class PayPal {
    public static final int ENV_LIVE = 1;
    public static final int ENV_NONE = 2;
    public static final int ENV_SANDBOX = 0;

    public static PayPal getInstance() {
        return null;
    }

    public static PayPal initWithAppID(Context context, String appId, int server) {
        return null;
    }

    public Intent checkout(PayPalPayment payment, Context context) {
        return new Intent();
    }

    public void setLanguage(String language) {
    }

    public void setShippingEnabled(boolean enabled) {
    }
}
