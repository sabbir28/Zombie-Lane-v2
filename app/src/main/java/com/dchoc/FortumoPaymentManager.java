package com.dchoc;

import android.content.Intent;
import android.os.Bundle;
import com.fortumo.android.PaymentActivity;
import com.fortumo.android.PaymentRequestBuilder;
import com.fortumo.android.PaymentResponse;

/* JADX INFO: loaded from: classes.dex */
public class FortumoPaymentManager extends PaymentActivity {
    public static final int PAYMENT_CANCELLED = 11;
    public static final int PAYMENT_FAILED = 22;
    public static final int PAYMENT_PENDING = 33;
    public static final int PAYMENT_SUCCESS = 44;

    /**
     * Legacy 2011 Fortumo SMS Billing deprecation fix for Android 14 (targetSdk 34):
     * Fortumo SMS payment SDK is no longer supported or functional on modern Android platforms.
     * Safely catch any initialization exceptions or missing intent parameters and finish gracefully.
     */
    @Override // android.app.Activity
    protected void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        try {
            Bundle extras = getIntent() != null ? getIntent().getExtras() : null;
            if (extras != null) {
                String string = extras.getString("serviceId");
                String string2 = extras.getString("inAppSecret");
                if (string != null && string2 != null) {
                    makePayment(new PaymentRequestBuilder().setService(string, string2).setConsumable(true).setDisplayString(extras.getString("type")).build());
                    return;
                }
            }
        } catch (Throwable t) {
            // Log or ignore dead Fortumo SDK initialization failures
        }
        setResult(PAYMENT_CANCELLED, new Intent());
        finish();
    }

    @Override // com.fortumo.android.PaymentActivity
    protected void onPaymentCanceled(PaymentResponse paymentResponse) {
        setResult(11, new Intent());
        finish();
        super.onPaymentCanceled(paymentResponse);
    }

    @Override // com.fortumo.android.PaymentActivity
    protected void onPaymentFailed(PaymentResponse paymentResponse) {
        Intent intent = new Intent();
        intent.putExtra("messageId", paymentResponse.getMessageId());
        setResult(22, intent);
        finish();
        super.onPaymentFailed(paymentResponse);
    }

    @Override // com.fortumo.android.PaymentActivity
    protected void onPaymentPending(PaymentResponse paymentResponse) {
        setResult(33, new Intent());
        finish();
        super.onPaymentPending(paymentResponse);
    }

    @Override // com.fortumo.android.PaymentActivity
    protected void onPaymentSuccess(PaymentResponse paymentResponse) {
        Intent intent = new Intent();
        intent.putExtra("messageId", paymentResponse.getMessageId());
        setResult(44, intent);
        finish();
        super.onPaymentSuccess(paymentResponse);
    }
}
