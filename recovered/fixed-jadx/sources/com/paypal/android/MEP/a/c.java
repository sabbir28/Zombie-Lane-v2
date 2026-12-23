package com.paypal.android.MEP.a;

import android.content.Context;
import android.content.Intent;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.a.o;
import com.paypal.android.b.i;
import com.paypal.android.b.j;

/* JADX INFO: loaded from: classes.dex */
public final class c extends j implements View.OnClickListener, com.paypal.android.b.g.a {
    String a;
    String b;
    private Intent c;
    private i d;
    private com.paypal.android.MEP.b.b e;

    public c(Context context) {
        super(context);
        this.c = null;
        this.a = "";
        this.b = "";
    }

    public c(Context context, Intent intent) {
        super(context);
        this.c = null;
        this.a = "";
        this.b = "";
        this.c = intent;
        try {
            this.a = this.c.getStringExtra("FATAL_ERROR_ID");
            this.b = this.c.getStringExtra("FATAL_ERROR_MESSAGE");
            this.d.a(this.b);
        } catch (Exception e) {
            this.a = "10001";
            this.b = com.paypal.android.a.h.a("ANDROID_10001");
        }
    }

    @Override // com.paypal.android.b.j
    public final void a() {
    }

    @Override // com.paypal.android.b.j
    protected final void a(Context context) {
        super.a(context);
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setPadding(5, 5, 5, 15);
        linearLayoutA.addView(o.b(o.a.HELVETICA_16_BOLD, context));
        this.e = new com.paypal.android.MEP.b.b(context, this);
        this.e.a(this);
        linearLayoutA.addView(this.e);
        addView(linearLayoutA);
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -1);
        linearLayoutA2.setBackgroundDrawable(com.paypal.android.a.d.a());
        linearLayoutA2.setPadding(10, 5, 10, 5);
        linearLayoutA2.setOrientation(1);
        linearLayoutA2.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_error_heading"), context));
        LinearLayout linearLayoutA3 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA3.setOrientation(1);
        linearLayoutA3.setPadding(5, 10, 5, 10);
        this.d = new i(context, i.a.RED_ALERT);
        this.d.a(com.paypal.android.a.h.a("ANDROID_10001"));
        this.d.setPadding(0, 5, 0, 5);
        this.d.setVisibility(0);
        linearLayoutA3.addView(this.d);
        linearLayoutA2.addView(linearLayoutA3);
        Button button = new Button(context);
        button.setText(com.paypal.android.a.h.a("ANDROID_ok"));
        button.setLayoutParams(new RelativeLayout.LayoutParams(-1, com.paypal.android.a.d.b()));
        button.setGravity(1);
        button.setBackgroundDrawable(com.paypal.android.a.e.a());
        button.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        button.setOnClickListener(new View.OnClickListener() { // from class: com.paypal.android.MEP.a.c.1
            @Override // android.view.View.OnClickListener
            public final void onClick(View view) {
                PayPalActivity.getInstance().paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), c.this.a, c.this.b, true, false);
            }
        });
        linearLayoutA2.addView(button);
        addView(linearLayoutA2);
    }

    @Override // com.paypal.android.b.g.a
    public final void a(com.paypal.android.b.g gVar, int i) {
    }

    @Override // com.paypal.android.b.j
    public final void b() {
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
    }
}
