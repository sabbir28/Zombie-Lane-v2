package com.paypal.android.MEP.a;

import android.content.Context;
import android.support.v4.view.ViewCompat;
import android.text.Editable;
import android.text.TextWatcher;
import android.text.method.PasswordTransformationMethod;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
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
public final class e extends j implements TextWatcher, View.OnClickListener, com.paypal.android.MEP.a.b, com.paypal.android.b.g.a {
    private a b;
    private String c;
    private LinearLayout d;
    private RelativeLayout e;
    private com.paypal.android.MEP.b.b f;
    private EditText g;
    private EditText h;
    private EditText i;
    private Button j;
    private Button k;
    private TextView m;
    private Hashtable<String, Object> n;
    private i o;
    private LinearLayout p;
    private Context q;
    private static com.paypal.android.b.e l = null;
    public static String a = null;

    public enum a {
        STATE_NORMAL,
        STATE_ERROR,
        STATE_PIN_SUCCESS
    }

    public e(Context context) {
        super(context);
    }

    private void a(String str, boolean z) {
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(this.q, -1, -2);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(linearLayoutA.getLayoutParams());
        layoutParams.addRule(13);
        linearLayoutA.setLayoutParams(layoutParams);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setGravity(1);
        if (l == null) {
            l = new com.paypal.android.b.e(this.q);
        } else {
            ((LinearLayout) l.getParent()).removeAllViews();
        }
        this.m = o.a(o.a.HELVETICA_16_NORMAL, this.q);
        this.m.setGravity(1);
        this.m.setTextColor(-13408615);
        this.m.setText(str);
        if (z) {
            LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(this.q, -2, -2);
            linearLayoutA2.setOrientation(1);
            linearLayoutA2.setPadding(5, 10, 5, 10);
            i iVar = new i(this.q, i.a.GREEN_ALERT);
            iVar.a(com.paypal.android.a.h.a("ANDROID_pin_success"));
            iVar.setPadding(5, 5, 5, 5);
            linearLayoutA2.addView(iVar);
            linearLayoutA.addView(linearLayoutA2);
        }
        linearLayoutA.addView(l);
        linearLayoutA.addView(this.m);
        this.e.removeAllViews();
        this.e.addView(linearLayoutA);
    }

    private boolean d() {
        if (this.g.getText().toString().length() < 9) {
            return false;
        }
        return com.paypal.android.a.h.e(this.g.getText().toString());
    }

    private boolean e() {
        String string = this.h.getText().toString();
        String string2 = this.i.getText().toString();
        if (string.length() < 4 || string.length() > 8 || string2.length() < 4 || string2.length() > 8 || !string.equals(string2)) {
            return false;
        }
        return com.paypal.android.a.h.f(string);
    }

    private void f() {
        try {
            ((InputMethodManager) PayPalActivity.getInstance().getSystemService("input_method")).hideSoftInputFromWindow(this.g.getWindowToken(), 0);
        } catch (Exception e) {
        }
        try {
            ((InputMethodManager) PayPalActivity.getInstance().getSystemService("input_method")).hideSoftInputFromWindow(this.h.getWindowToken(), 0);
        } catch (Exception e2) {
        }
        try {
            ((InputMethodManager) PayPalActivity.getInstance().getSystemService("input_method")).hideSoftInputFromWindow(this.i.getWindowToken(), 0);
        } catch (Exception e3) {
        }
    }

    @Override // com.paypal.android.b.j
    public final void a() {
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(int i, Object obj) {
        this.b = a.STATE_PIN_SUCCESS;
        d.AnonymousClass1.b();
    }

    @Override // com.paypal.android.b.j
    public final void a(Context context) {
        super.a(context);
        this.q = context;
        this.b = a.STATE_NORMAL;
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setPadding(5, 5, 5, 15);
        linearLayoutA.addView(o.b(o.a.HELVETICA_16_BOLD, context));
        this.f = new com.paypal.android.MEP.b.b(context, this);
        this.f.a(this);
        linearLayoutA.addView(this.f);
        addView(linearLayoutA);
        this.d = com.paypal.android.a.d.a(context, -1, -1);
        this.d.setOrientation(1);
        this.d.setPadding(10, 5, 10, 5);
        this.d.setBackgroundDrawable(com.paypal.android.a.d.a());
        this.d.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_payment_made"), context));
        this.p = com.paypal.android.a.d.a(context, -1, -2);
        this.p.setOrientation(1);
        this.p.setPadding(5, 10, 5, 10);
        this.o = new i(context, i.a.YELLOW_ALERT);
        this.o.a("This page is currently being used to test components.");
        this.o.setPadding(0, 5, 0, 5);
        this.p.setVisibility(8);
        this.p.addView(this.o);
        this.d.addView(this.p);
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA2.setOrientation(1);
        linearLayoutA2.setPadding(5, 0, 5, 5);
        TextView textViewA = o.a(o.a.HELVETICA_16_BOLD, context);
        textViewA.setTextColor(-14993820);
        textViewA.setText(com.paypal.android.a.h.a("ANDROID_create_a_pin"));
        textViewA.setGravity(3);
        linearLayoutA2.addView(textViewA);
        this.d.addView(linearLayoutA2);
        LinearLayout linearLayoutA3 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA3.setOrientation(1);
        linearLayoutA3.setPadding(10, 10, 10, 5);
        linearLayoutA3.setBackgroundDrawable(com.paypal.android.a.d.a());
        this.g = new EditText(context);
        this.g.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.g.setInputType(3);
        this.g.setHint(com.paypal.android.a.h.a("ANDROID_enter_mobile"));
        this.g.setSingleLine(true);
        this.g.addTextChangedListener(this);
        linearLayoutA3.addView(this.g);
        this.h = new EditText(context);
        this.h.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.h.setInputType(3);
        this.h.setHint(com.paypal.android.a.h.a("ANDROID_enter_pin"));
        this.h.setSingleLine(true);
        this.h.setTransformationMethod(PasswordTransformationMethod.getInstance());
        this.h.addTextChangedListener(this);
        linearLayoutA3.addView(this.h);
        this.i = new EditText(context);
        this.i.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        this.i.setInputType(3);
        this.i.setHint(com.paypal.android.a.h.a("ANDROID_reenter_pin"));
        this.i.setSingleLine(true);
        this.i.setTransformationMethod(PasswordTransformationMethod.getInstance());
        this.i.addTextChangedListener(this);
        linearLayoutA3.addView(this.i);
        this.d.addView(linearLayoutA3);
        LinearLayout linearLayoutA4 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA4.setGravity(1);
        linearLayoutA4.setOrientation(1);
        linearLayoutA4.setPadding(5, 10, 5, 5);
        this.j = new Button(context);
        this.j.setLayoutParams(new RelativeLayout.LayoutParams(-1, com.paypal.android.a.d.b()));
        this.j.setText(com.paypal.android.a.h.a("ANDROID_create_pin"));
        this.j.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.j.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.j.setOnClickListener(this);
        this.j.setEnabled(false);
        linearLayoutA4.addView(this.j);
        this.d.addView(linearLayoutA4);
        LinearLayout linearLayoutA5 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA5.setGravity(1);
        linearLayoutA5.setOrientation(1);
        linearLayoutA5.setPadding(5, 5, 5, 10);
        this.k = new Button(context);
        this.k.setLayoutParams(new RelativeLayout.LayoutParams(-1, com.paypal.android.a.d.b()));
        this.k.setText(com.paypal.android.a.h.a("ANDROID_skip"));
        this.k.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.k.setBackgroundDrawable(com.paypal.android.a.e.b());
        this.k.setOnClickListener(this);
        linearLayoutA5.addView(this.k);
        this.d.addView(linearLayoutA5);
        addView(this.d);
        this.e = new RelativeLayout(context);
        this.e.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.e.setBackgroundDrawable(com.paypal.android.a.d.a());
        a(com.paypal.android.a.h.a("ANDROID_creating_pin"), false);
        this.e.setVisibility(8);
        addView(this.e);
        this.n = new Hashtable<>();
        if (PayPal.getInstance().canShowCart()) {
            return;
        }
        this.f.a(false, false);
    }

    @Override // com.paypal.android.b.g.a
    public final void a(com.paypal.android.b.g gVar, int i) {
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(String str, Object obj) {
        this.n.put(str, obj);
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
        if (d() && e()) {
            this.j.setEnabled(true);
        } else {
            this.j.setEnabled(false);
        }
    }

    @Override // com.paypal.android.b.j
    public final void b() {
        if (this.b == a.STATE_ERROR) {
            this.d.setVisibility(0);
            this.e.setVisibility(8);
            this.o.a(this.c);
            this.p.setVisibility(0);
            return;
        }
        if (this.b == a.STATE_PIN_SUCCESS) {
            l.b();
            a(com.paypal.android.a.h.a("ANDROID_returning_to_merchant"), true);
            l.a();
            new Thread(new Runnable(this) { // from class: com.paypal.android.MEP.a.e.1
                @Override // java.lang.Runnable
                public final void run() {
                    long jCurrentTimeMillis = System.currentTimeMillis();
                    float f = 0.0f;
                    while (f < 3.0f) {
                        try {
                            Thread.sleep(100L);
                        } catch (Exception e) {
                        }
                        long jCurrentTimeMillis2 = System.currentTimeMillis();
                        f = ((jCurrentTimeMillis2 - jCurrentTimeMillis) / 1000.0f) + f;
                        jCurrentTimeMillis = jCurrentTimeMillis2;
                    }
                    e.l.b();
                    PayPalActivity.getInstance().paymentSucceeded((String) com.paypal.android.a.b.e().c("PayKey"), (String) com.paypal.android.a.b.e().c("PaymentExecStatus"), true);
                }
            }).start();
        }
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // com.paypal.android.MEP.a.b
    public final void d(String str) {
        l.b();
        this.c = str;
        this.b = a.STATE_ERROR;
        this.h.setText("");
        this.i.setText("");
        d.AnonymousClass1.b();
    }

    @Override // com.paypal.android.MEP.a.b
    public final void l() {
        com.paypal.android.a.b.e().a("NewPhone", this.n.get("mobileNumber"));
        com.paypal.android.a.b.e().a("NewPin", this.n.get("newPIN"));
        com.paypal.android.a.b.e().a("delegate", this);
        com.paypal.android.a.b.e().a(11);
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (view != this.j) {
            if (view == this.k) {
                f();
                if (a == null || a.length() == 0) {
                    a = "11111111";
                }
                PayPalActivity.getInstance().paymentSucceeded((String) com.paypal.android.a.b.e().c("PayKey"), (String) com.paypal.android.a.b.e().c("PaymentExecStatus"));
                return;
            }
            return;
        }
        if (d() && e()) {
            f();
            if (PayPal.getInstance().getServer() != 2) {
                com.paypal.android.MEP.a.a().b(this, this.g.getText().toString(), this.h.getText().toString());
            }
            this.d.setVisibility(8);
            this.e.setVisibility(0);
            l.a();
            if (PayPal.getInstance().getServer() == 2) {
                this.b = a.STATE_PIN_SUCCESS;
                d.AnonymousClass1.b();
            }
        }
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }
}
