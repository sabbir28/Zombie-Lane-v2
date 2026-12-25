package com.paypal.android.a;

import android.content.Context;
import android.graphics.Rect;
import android.graphics.Typeface;
import android.support.v4.view.ViewCompat;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalAdvancedPayment;

/* JADX INFO: loaded from: classes.dex */
public final class o {

    public enum a {
        HELVETICA_16_BOLD,
        HELVETICA_16_NORMAL,
        HELVETICA_14_BOLD,
        HELVETICA_14_NORMAL,
        HELVETICA_12_BOLD,
        HELVETICA_12_NORMAL,
        HELVETICA_10_BOLD,
        HELVETICA_10_NORMAL
    }

    public static TextView a(a aVar, Context context) {
        Rect rect = new Rect(5, 2, 5, 3);
        Rect rect2 = new Rect(0, 0, 0, 0);
        TextView textView = new TextView(context);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2, 0.5f);
        layoutParams.setMargins(rect2.left, rect2.top, rect2.right, rect2.bottom);
        textView.setLayoutParams(layoutParams);
        textView.setBackgroundColor(0);
        textView.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        textView.setGravity(3);
        textView.setPadding(rect.left, rect.top, rect.right, rect.bottom);
        if (aVar == a.HELVETICA_16_BOLD || aVar == a.HELVETICA_14_BOLD || aVar == a.HELVETICA_12_BOLD || aVar == a.HELVETICA_10_BOLD) {
            textView.setTypeface(Typeface.create("Helvetica", 1));
        } else {
            if (aVar != a.HELVETICA_16_NORMAL && aVar != a.HELVETICA_14_NORMAL && aVar != a.HELVETICA_12_NORMAL && aVar != a.HELVETICA_10_NORMAL) {
                return null;
            }
            textView.setTypeface(Typeface.create("Helvetica", 0));
        }
        if (aVar == a.HELVETICA_16_BOLD || aVar == a.HELVETICA_16_NORMAL) {
            textView.setTextSize(16.0f);
        } else if (aVar == a.HELVETICA_14_BOLD || aVar == a.HELVETICA_14_NORMAL) {
            textView.setTextSize(14.0f);
        } else if (aVar == a.HELVETICA_12_BOLD || aVar == a.HELVETICA_12_NORMAL) {
            textView.setTextSize(12.0f);
        } else {
            if (aVar != a.HELVETICA_10_BOLD && aVar != a.HELVETICA_10_NORMAL) {
                return null;
            }
            textView.setTextSize(10.0f);
        }
        return textView;
    }

    public static TextView b(a aVar, Context context) {
        TextView textViewA = a(aVar, context);
        PayPal payPal = PayPal.getInstance();
        PayPalAdvancedPayment payment = payPal.getPayment();
        if (payPal.getPayType() == 3) {
            textViewA.setText(payPal.getPreapproval().getMerchantName());
        } else if (payPal.getPayType() != 0) {
            if (payPal.getPayType() != 2) {
                String merchantName = PayPal.getInstance().getPayment().getMerchantName();
                if (merchantName == null || merchantName.length() <= 0) {
                    for (int i = 0; i < payment.getReceivers().size(); i++) {
                        String merchantName2 = payment.getReceivers().get(i).getMerchantName();
                        if (merchantName2 != null && merchantName2.length() > 0) {
                            textViewA.setText(merchantName2);
                            break;
                        }
                    }
                } else {
                    textViewA.setText(merchantName);
                }
                if (textViewA.getText() == null || textViewA.getText().length() <= 0) {
                    for (int i2 = 0; i2 < payment.getReceivers().size(); i2++) {
                        String recipient = payment.getReceivers().get(i2).getRecipient();
                        if (recipient != null && recipient.length() > 0) {
                            textViewA.setText(h.a("ANDROID_send_to") + ": " + recipient);
                            break;
                        }
                    }
                }
            } else {
                String merchantName3 = PayPal.getInstance().getPayment().getMerchantName();
                if (merchantName3 == null || merchantName3.length() <= 0) {
                    String merchantName4 = payment.getPrimaryReceiver().getMerchantName();
                    if (merchantName4 == null || merchantName4.length() <= 0) {
                        textViewA.setText(h.a("ANDROID_send_to") + ": " + payment.getPrimaryReceiver().getRecipient());
                    } else {
                        textViewA.setText(merchantName4);
                    }
                } else {
                    textViewA.setText(merchantName3);
                }
            }
        } else if (payPal.isPersonalPayment()) {
            textViewA.setText(h.a("ANDROID_send_to") + ": " + payment.getReceivers().get(0).getRecipient());
        } else {
            String merchantName5 = PayPal.getInstance().getPayment().getMerchantName();
            if (merchantName5 == null || merchantName5.length() <= 0) {
                String merchantName6 = payment.getReceivers().get(0).getMerchantName();
                if (merchantName6 == null || merchantName6.length() <= 0) {
                    textViewA.setText(h.a("ANDROID_send_to") + ": " + payment.getReceivers().get(0).getRecipient());
                } else {
                    textViewA.setText(merchantName6);
                }
            } else {
                textViewA.setText(merchantName5);
            }
        }
        textViewA.setGravity(17);
        textViewA.setPadding(5, 2, 5, 3);
        return textViewA;
    }
}
