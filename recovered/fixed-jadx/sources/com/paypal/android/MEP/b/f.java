package com.paypal.android.MEP.b;

import android.app.Dialog;
import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.MEP.PayPalAdvancedPayment;
import com.paypal.android.a.h;
import com.paypal.android.a.o;

/* JADX INFO: loaded from: classes.dex */
public final class f extends Dialog implements View.OnClickListener {
    private Button a;
    private Button b;

    public f(Context context) {
        String strA;
        super(context);
        setCancelable(false);
        setCanceledOnTouchOutside(false);
        requestWindowFeature(1);
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -1);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setGravity(1);
        linearLayoutA.setPadding(10, 5, 10, 5);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1510918, -4336918});
        gradientDrawable.setCornerRadius(3.0f);
        gradientDrawable.setStroke(0, 0);
        linearLayoutA.setBackgroundDrawable(gradientDrawable);
        TextView textViewA = o.a(o.a.HELVETICA_16_BOLD, context);
        textViewA.setText(h.a("ANDROID_cancel_transaction"));
        textViewA.setGravity(17);
        textViewA.setPadding(0, 0, 0, 10);
        linearLayoutA.addView(textViewA);
        String strA2 = h.a("ANDROID_go_back_to_merchant");
        PayPal payPal = PayPal.getInstance();
        PayPalAdvancedPayment payment = payPal.getPayment();
        if (payPal.getPayType() == 3) {
            strA = payPal.getPreapproval().getMerchantName();
        } else if (payPal.getPayType() == 0) {
            if (payPal.isPersonalPayment() || (strA = payment.getReceivers().get(0).getMerchantName()) == null || strA.length() <= 0) {
                strA = payment.getReceivers().get(0).getRecipient();
            }
        } else if (payPal.getPayType() == 2) {
            strA = payment.getPrimaryReceiver().getMerchantName();
            if (strA == null || strA.length() <= 0) {
                strA = payment.getPrimaryReceiver().getRecipient();
            }
        } else {
            strA = h.a("ANDROID_the_merchant");
        }
        String strReplace = strA2.replace("%m", strA);
        TextView textViewA2 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA2.setText(strReplace);
        textViewA2.setGravity(17);
        linearLayoutA.addView(textViewA2);
        TextView textViewA3 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA3.setText(h.a("ANDROID_lose_all_information"));
        textViewA3.setGravity(17);
        linearLayoutA.addView(textViewA3);
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA2.setOrientation(0);
        linearLayoutA2.setGravity(16);
        linearLayoutA2.setPadding(0, 10, 0, 10);
        LinearLayout linearLayoutA3 = com.paypal.android.a.d.a(context, -1, -2, 0.5f);
        linearLayoutA3.setOrientation(1);
        linearLayoutA3.setGravity(1);
        linearLayoutA3.setPadding(0, 0, 3, 0);
        this.a = new Button(context);
        this.a.setText(h.a("ANDROID_ok"));
        this.a.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.a.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b()));
        this.a.setGravity(17);
        this.a.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.a.setOnClickListener(this);
        linearLayoutA3.addView(this.a);
        linearLayoutA2.addView(linearLayoutA3);
        LinearLayout linearLayoutA4 = com.paypal.android.a.d.a(context, -1, -2, 0.5f);
        linearLayoutA4.setOrientation(1);
        linearLayoutA4.setGravity(1);
        linearLayoutA4.setPadding(3, 0, 0, 0);
        this.b = new Button(context);
        this.b.setText(h.a("ANDROID_cancel"));
        this.b.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.b.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b()));
        this.b.setGravity(17);
        this.b.setBackgroundDrawable(com.paypal.android.a.e.b());
        this.b.setOnClickListener(this);
        linearLayoutA4.addView(this.b);
        linearLayoutA2.addView(linearLayoutA4);
        linearLayoutA.addView(linearLayoutA2);
        setContentView(linearLayoutA);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (view == this.a) {
            dismiss();
            PayPalActivity.getInstance().paymentCanceled();
        } else if (view == this.b) {
            dismiss();
        }
    }
}
