package com.paypal.android.MEP.a;

import android.content.Context;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.a.o;
import com.paypal.android.b.j;

/* JADX INFO: loaded from: classes.dex */
public final class h extends j implements View.OnClickListener, com.paypal.android.b.g.a {
    public static String a = null;
    private com.paypal.android.MEP.b.b b;
    private Button c;

    public h(Context context) {
        super(context);
    }

    @Override // com.paypal.android.b.j
    public final void a() {
    }

    @Override // com.paypal.android.b.j
    public final void a(Context context) {
        PayPal payPal = PayPal.getInstance();
        super.a(context);
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setPadding(5, 5, 5, 15);
        this.b = new com.paypal.android.MEP.b.b(context, this);
        this.b.a(this);
        linearLayoutA.addView(this.b);
        addView(linearLayoutA);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        linearLayout.setPadding(5, 5, 5, 5);
        linearLayout.setBackgroundDrawable(com.paypal.android.a.d.a());
        if (payPal.getTextType() == 1) {
            linearLayout.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_donation_made"), context));
        } else {
            linearLayout.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_payment_made"), context));
        }
        com.paypal.android.b.f fVar = new com.paypal.android.b.f(context, o.a.HELVETICA_16_NORMAL, o.a.HELVETICA_16_NORMAL);
        fVar.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        String strA = com.paypal.android.a.h.a("ANDROID_successfully_paid_amount_to_recipient");
        if (payPal.getTextType() == 1) {
            strA = com.paypal.android.a.h.a("ANDROID_successfully_donated_amount_to_recipient");
        }
        fVar.a(strA.replace("{1}", payPal.getPayment().getTotal().toString()) + ".");
        linearLayout.addView(fVar);
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA2.setOrientation(1);
        linearLayoutA2.setGravity(1);
        this.c = new Button(context);
        this.c.setText(com.paypal.android.a.h.a("ANDROID_done"));
        this.c.setLayoutParams(new RelativeLayout.LayoutParams(-2, com.paypal.android.a.d.b()));
        this.c.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.c.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.c.setOnClickListener(this);
        linearLayoutA2.addView(this.c);
        linearLayout.addView(linearLayoutA2);
        addView(linearLayout);
    }

    @Override // com.paypal.android.b.g.a
    public final void a(com.paypal.android.b.g gVar, int i) {
    }

    @Override // com.paypal.android.b.j
    public final void b() {
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (view == this.c) {
            if (a == null || a.length() == 0) {
                a = "1111111";
            }
            PayPalActivity.getInstance().paymentSucceeded((String) com.paypal.android.a.b.e().c("PayKey"), (String) com.paypal.android.a.b.e().c("PaymentExecStatus"), true);
        }
    }
}
