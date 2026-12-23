package com.paypal.android.MEP.a;

import android.content.Context;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.a.o;
import com.paypal.android.b.i;
import com.paypal.android.b.j;
import java.util.Hashtable;

/* JADX INFO: loaded from: classes.dex */
public final class a extends j implements View.OnClickListener, com.paypal.android.MEP.a.b, com.paypal.android.MEP.b.a.b, com.paypal.android.b.g.a {
    public static Hashtable<String, Object> a = null;
    private static com.paypal.android.b.e n = null;
    private EnumC0005a b;
    private com.paypal.android.MEP.b.b c;
    private Button d;
    private Button e;
    private com.paypal.android.MEP.b.a f;
    private com.paypal.android.MEP.b.a g;
    private com.paypal.android.MEP.b.a h;
    private i i;
    private String j;
    private LinearLayout k;
    private RelativeLayout l;
    private TextView m;
    private Context o;

    /* JADX INFO: renamed from: com.paypal.android.MEP.a.a$a, reason: collision with other inner class name */
    public enum EnumC0005a {
        STATE_NORMAL,
        STATE_SENDING_PAYMENT,
        STATE_ERROR,
        STATE_UPDATING
    }

    public a(Context context) {
        super(context);
        this.m = null;
        this.o = context;
    }

    private void a(String str) {
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(this.o, -1, -2);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(linearLayoutA.getLayoutParams());
        layoutParams.addRule(13);
        linearLayoutA.setLayoutParams(layoutParams);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setGravity(1);
        if (n == null) {
            n = new com.paypal.android.b.e(this.o);
        } else {
            ((LinearLayout) n.getParent()).removeAllViews();
        }
        this.m = o.a(o.a.HELVETICA_16_NORMAL, this.o);
        this.m.setGravity(1);
        this.m.setTextColor(-13408615);
        this.m.setText(str);
        linearLayoutA.addView(n);
        linearLayoutA.addView(this.m);
        this.l.removeAllViews();
        this.l.addView(linearLayoutA);
    }

    @Override // com.paypal.android.b.j
    public final void a() {
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(int i, Object obj) {
        if (this.b == EnumC0005a.STATE_SENDING_PAYMENT) {
            PayPal payPal = PayPal.getInstance();
            PayPalActivity payPalActivity = PayPalActivity.getInstance();
            com.paypal.android.a.b bVarE = com.paypal.android.a.b.e();
            String str = (String) bVarE.c("PayKey");
            String str2 = (String) bVarE.c("PaymentExecStatus");
            if (payPal.getServer() == 2) {
                payPalActivity.setTransactionSuccessful(true);
                payPalActivity.paymentSucceeded(str, str2, false);
                e.a = (String) obj;
                d.AnonymousClass1.b(7);
                return;
            }
            if (payPal.hasCreatedPIN() || payPal.isLightCountry() || payPal.getPayType() == 3) {
                payPalActivity.paymentSucceeded(str, str2, true);
                return;
            }
            payPalActivity.setTransactionSuccessful(true);
            payPalActivity.paymentSucceeded(str, str2, false);
            e.a = (String) obj;
            d.AnonymousClass1.b(7);
        }
    }

    @Override // com.paypal.android.b.j
    public final void a(Context context) {
        PayPal payPal = PayPal.getInstance();
        super.a(context);
        this.o = context;
        this.b = EnumC0005a.STATE_NORMAL;
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setPadding(5, 5, 5, 15);
        linearLayoutA.addView(o.b(o.a.HELVETICA_16_BOLD, context));
        this.c = new com.paypal.android.MEP.b.b(context, this);
        this.c.a(this);
        linearLayoutA.addView(this.c);
        addView(linearLayoutA);
        this.k = new LinearLayout(context);
        this.k.setOrientation(1);
        this.k.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.k.setPadding(5, 5, 5, 5);
        this.k.setBackgroundDrawable(com.paypal.android.a.d.a());
        this.k.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_review"), context));
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA2.setOrientation(1);
        linearLayoutA2.setPadding(5, 10, 5, 10);
        this.i = new i(context, i.a.YELLOW_ALERT);
        this.i.a("This page is currently being used to test components.");
        this.i.setPadding(0, 5, 0, 5);
        this.i.setVisibility(8);
        linearLayoutA2.addView(this.i);
        this.k.addView(linearLayoutA2);
        this.g = new com.paypal.android.MEP.b.a(context, com.paypal.android.MEP.b.a.EnumC0006a.PAYMENT_DETAILS_FEES, this);
        this.g.a((com.paypal.android.b.g.a) this);
        this.g.setPadding(0, 5, 0, 5);
        this.g.a((com.paypal.android.MEP.b.a.b) this);
        if (PayPal.getInstance().shouldShowFees()) {
            this.k.addView(this.g);
        }
        this.f = new com.paypal.android.MEP.b.a(context, com.paypal.android.MEP.b.a.EnumC0006a.PAYMENT_DETAILS_FUNDING, this);
        this.f.a((com.paypal.android.b.g.a) this);
        this.f.setPadding(0, 5, 0, 5);
        this.f.a((com.paypal.android.MEP.b.a.b) this);
        this.k.addView(this.f);
        this.h = new com.paypal.android.MEP.b.a(context, com.paypal.android.MEP.b.a.EnumC0006a.PAYMENT_DETAILS_SHIPPING, this);
        this.h.a((com.paypal.android.b.g.a) this);
        this.h.setPadding(0, 5, 0, 5);
        this.h.a((com.paypal.android.MEP.b.a.b) this);
        if (payPal.getShippingEnabled()) {
            this.k.addView(this.h);
        }
        LinearLayout linearLayoutA3 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA3.setGravity(1);
        linearLayoutA3.setPadding(5, 10, 5, 5);
        this.e = new Button(context);
        if (payPal.getTextType() == 1) {
            this.e.setText(com.paypal.android.a.h.a("ANDROID_donate"));
        } else {
            this.e.setText(com.paypal.android.a.h.a("ANDROID_pay"));
        }
        this.e.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b(), 0.5f));
        this.e.setGravity(17);
        this.e.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.e.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.e.setOnClickListener(this);
        linearLayoutA3.addView(this.e);
        this.k.addView(linearLayoutA3);
        LinearLayout linearLayoutA4 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA4.setGravity(1);
        linearLayoutA4.setPadding(5, 5, 5, 10);
        this.d = new Button(context);
        this.d.setText(com.paypal.android.a.h.a("ANDROID_cancel"));
        this.d.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b(), 0.5f));
        this.d.setGravity(17);
        this.d.setBackgroundDrawable(com.paypal.android.a.e.b());
        this.d.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.d.setOnClickListener(this);
        linearLayoutA4.addView(this.d);
        this.k.addView(linearLayoutA4);
        addView(this.k);
        this.l = new RelativeLayout(context);
        this.l.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.l.setBackgroundDrawable(com.paypal.android.a.d.a());
        LinearLayout linearLayoutA5 = com.paypal.android.a.d.a(context, -1, -2);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(linearLayoutA5.getLayoutParams());
        layoutParams.addRule(13);
        linearLayoutA5.setLayoutParams(layoutParams);
        linearLayoutA5.setOrientation(1);
        linearLayoutA5.setGravity(1);
        if (n == null) {
            n = new com.paypal.android.b.e(context);
        } else {
            ((LinearLayout) n.getParent()).removeAllViews();
        }
        this.m = o.a(o.a.HELVETICA_16_NORMAL, context);
        this.m.setGravity(1);
        this.m.setTextColor(-13408615);
        this.m.setText(com.paypal.android.a.h.a("ANDROID_processing_transaction_message"));
        linearLayoutA5.addView(n);
        linearLayoutA5.addView(this.m);
        this.l.addView(linearLayoutA5);
        this.l.setVisibility(8);
        addView(this.l);
        if (PayPal.getInstance().canShowCart()) {
            return;
        }
        this.c.a(false, false);
    }

    public final void a(EnumC0005a enumC0005a) {
        this.b = enumC0005a;
        d.AnonymousClass1.b();
    }

    @Override // com.paypal.android.MEP.b.a.b
    public final void a(com.paypal.android.MEP.b.a aVar, int i) {
        switch (aVar.b()) {
            case PAYMENT_DETAILS_FEES:
                if (this.f != null) {
                    this.f.setNextFocusUpId(i);
                }
                break;
            case PAYMENT_DETAILS_FUNDING:
                if (this.h != null) {
                    this.h.setNextFocusUpId(i);
                }
                break;
            case PAYMENT_DETAILS_SHIPPING:
                if (this.e != null) {
                    this.e.setNextFocusUpId(i);
                }
                break;
        }
    }

    @Override // com.paypal.android.b.g.a
    public final void a(com.paypal.android.b.g gVar, int i) {
        if (i == 1) {
            if (this.c != null && gVar != this.c) {
                this.c.a(0);
            }
            if (this.f != null && gVar != this.f) {
                this.f.a(0);
            }
            if (this.g != null && gVar != this.g) {
                this.g.a(0);
            }
            if (this.h == null || gVar == this.h) {
                return;
            }
            this.h.a(0);
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(String str, Object obj) {
    }

    @Override // com.paypal.android.b.j
    public final void b() {
        if (this.f != null) {
            this.f.c();
        }
        if (this.g != null) {
            this.g.c();
        }
        if (this.h != null) {
            this.h.c();
        }
        if (this.b == EnumC0005a.STATE_SENDING_PAYMENT) {
            a(com.paypal.android.a.h.a("ANDROID_processing_transaction_message"));
            this.c.a(false, true);
            this.k.setVisibility(8);
            this.l.setVisibility(0);
            n.a();
            return;
        }
        if (this.b == EnumC0005a.STATE_UPDATING) {
            a(com.paypal.android.a.h.a("ANDROID_getting_information"));
            this.c.a(false, true);
            this.k.setVisibility(8);
            this.l.setVisibility(0);
            n.a();
            return;
        }
        if (this.b == EnumC0005a.STATE_NORMAL || this.b == EnumC0005a.STATE_ERROR) {
            if (PayPal.getInstance().canShowCart()) {
                this.c.a(true, false);
            } else {
                this.c.a(false, false);
            }
            n.b();
            this.l.setVisibility(8);
            this.k.setVisibility(0);
            if (this.b == EnumC0005a.STATE_ERROR) {
                this.i.a(this.j);
                this.i.setVisibility(0);
            }
        }
    }

    public final EnumC0005a c() {
        return this.b;
    }

    public final void d() {
        if (this.c != null) {
            this.c.a(0);
        }
        if (this.f != null) {
            this.f.a(0);
        }
        if (this.g != null) {
            this.g.a(0);
        }
        if (this.h != null) {
            this.h.a(0);
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void d(String str) {
        if (this.b == EnumC0005a.STATE_SENDING_PAYMENT) {
            this.j = str;
            a(EnumC0005a.STATE_ERROR);
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void l() {
        com.paypal.android.a.b.e().a("delegate", this);
        com.paypal.android.a.b.e().a(4);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (this.d == view) {
            new com.paypal.android.MEP.b.f(PayPalActivity.getInstance()).show();
            return;
        }
        if (this.e == view) {
            a(EnumC0005a.STATE_SENDING_PAYMENT);
            if (PayPal.getInstance().getServer() == 2) {
                a(4, "10088342");
                return;
            } else {
                com.paypal.android.MEP.a.a().a(this);
                return;
            }
        }
        if ((view.getId() & 2130706432) == 2130706432) {
            this.f.a(0);
        } else if ((view.getId() & 2113929216) == 2113929216) {
            this.g.a(0);
        } else if ((view.getId() & 2097152000) == 2097152000) {
            this.h.a(0);
        }
    }
}
