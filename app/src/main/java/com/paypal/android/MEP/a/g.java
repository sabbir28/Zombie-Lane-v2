package com.paypal.android.MEP.a;

import android.content.Context;
import android.graphics.Typeface;
import android.support.v4.view.ViewCompat;
import android.text.Editable;
import android.text.SpannableString;
import android.text.method.LinkMovementMethod;
import android.text.method.PasswordTransformationMethod;
import android.text.style.URLSpan;
import android.text.style.UnderlineSpan;
import android.text.util.Linkify;
import android.view.View;
import android.view.inputmethod.InputMethodManager;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.dchoc.amagicbox.Constants;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.MEP.PayPalPreapproval;
import com.paypal.android.a.o;
import com.paypal.android.b.i;
import com.paypal.android.b.j;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class g extends j implements View.OnClickListener, com.paypal.android.MEP.a.b, com.paypal.android.MEP.b.a.b, com.paypal.android.b.g.a {
    private static com.paypal.android.b.e n = null;
    private a a;
    private com.paypal.android.MEP.b.b b;
    private Button c;
    private Button d;
    private Button e;
    private Button f;
    private i g;
    private i h;
    private String i;
    private LinearLayout j;
    private LinearLayout k;
    private RelativeLayout l;
    private TextView m;

    public enum a {
        STATE_PIN,
        STATE_REVIEW,
        STATE_CONFIRM_PREAPPROVAL,
        STATE_ERROR
    }

    public g(Context context) {
        super(context);
        this.m = null;
    }

    private void a(a aVar) {
        this.a = aVar;
        d.AnonymousClass1.b();
    }

    @Override // com.paypal.android.b.j
    public final void a() {
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(int i, Object obj) {
        PayPalActivity.getInstance().paymentSucceeded((String) com.paypal.android.a.b.e().c("PreapprovalKey"), (String) com.paypal.android.a.b.e().c("PaymentExecStatus"), true);
    }

    @Override // com.paypal.android.b.j
    public final void a(Context context) {
        PayPalPreapproval preapproval = PayPal.getInstance().getPreapproval();
        super.a(context);
        if (preapproval.getPinRequired()) {
            com.paypal.android.a.b.e().a("mpl-preapproval-PIN");
            this.a = a.STATE_PIN;
        } else {
            this.a = a.STATE_REVIEW;
        }
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(1);
        linearLayoutA.setPadding(5, 5, 5, 15);
        linearLayoutA.addView(o.b(o.a.HELVETICA_16_BOLD, context));
        this.b = new com.paypal.android.MEP.b.b(context, this);
        this.b.a(this);
        linearLayoutA.addView(this.b);
        addView(linearLayoutA);
        this.j = new LinearLayout(context);
        this.j.setOrientation(1);
        this.j.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.j.setPadding(5, 5, 5, 5);
        this.j.setBackgroundDrawable(com.paypal.android.a.d.a());
        this.j.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_create_code"), context));
        TextView textView = new TextView(context);
        textView.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView.setBackgroundColor(0);
        textView.setTextColor(-13408615);
        textView.setGravity(3);
        textView.setTypeface(Typeface.create("Helvetica", 1));
        textView.setTextSize(12.0f);
        textView.setPadding(5, 5, 5, 5);
        textView.setText(com.paypal.android.a.h.a("ANDROID_require_pin").replace("%m", preapproval.getMerchantName()));
        this.j.addView(textView);
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA2.setOrientation(1);
        linearLayoutA2.setPadding(5, 10, 5, 10);
        this.h = new i(context, i.a.YELLOW_ALERT);
        this.h.a("This page is currently being used to test components.");
        this.h.setPadding(0, 5, 0, 5);
        this.h.setVisibility(8);
        linearLayoutA2.addView(this.h);
        this.j.addView(linearLayoutA2);
        EditText editText = new EditText(context);
        editText.setInputType(3);
        editText.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        editText.setHint(com.paypal.android.a.h.a("ANDROID_enter_code"));
        editText.setSingleLine(true);
        editText.setId(8001);
        editText.setTransformationMethod(PasswordTransformationMethod.getInstance());
        this.j.addView(editText);
        EditText editText2 = new EditText(context);
        editText2.setInputType(3);
        editText2.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        editText2.setHint(com.paypal.android.a.h.a("ANDROID_reenter_code"));
        editText2.setSingleLine(true);
        editText2.setId(8002);
        editText2.setTransformationMethod(PasswordTransformationMethod.getInstance());
        this.j.addView(editText2);
        LinearLayout linearLayoutA3 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA3.setOrientation(1);
        linearLayoutA3.setGravity(1);
        this.f = new Button(context);
        this.f.setText(com.paypal.android.a.h.a("ANDROID_create"));
        this.f.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b(), 0.5f));
        this.f.setGravity(17);
        this.f.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.f.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.f.setOnClickListener(this);
        LinearLayout linearLayoutA4 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA4.setOrientation(1);
        linearLayoutA4.setGravity(1);
        linearLayoutA4.addView(this.f);
        linearLayoutA4.setPadding(0, 15, 0, 15);
        linearLayoutA3.addView(linearLayoutA4);
        this.d = new Button(context);
        this.d.setText(com.paypal.android.a.h.a("ANDROID_cancel"));
        this.d.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b(), 0.5f));
        this.d.setGravity(17);
        this.d.setBackgroundDrawable(com.paypal.android.a.e.b());
        this.d.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.d.setOnClickListener(this);
        linearLayoutA3.addView(this.d);
        this.j.addView(linearLayoutA3);
        addView(this.j);
        this.k = new LinearLayout(context);
        this.k.setOrientation(1);
        this.k.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.k.setPadding(5, 5, 5, 5);
        this.k.setBackgroundDrawable(com.paypal.android.a.d.a());
        this.k.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_review"), context));
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setBackgroundDrawable(com.paypal.android.a.d.a(-1, -1510918, -7829368));
        linearLayout.setPadding(10, 10, 10, 10);
        this.k.addView(linearLayout);
        TextView textView2 = new TextView(context);
        textView2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView2.setBackgroundColor(0);
        textView2.setTextColor(-7829368);
        textView2.setGravity(3);
        textView2.setTypeface(Typeface.create("Helvetica", 1));
        textView2.setTextSize(12.0f);
        textView2.setText(com.paypal.android.a.h.a("ANDROID_payment_method"));
        linearLayout.addView(textView2);
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        linearLayout2.setOrientation(0);
        linearLayout.addView(linearLayout2);
        TextView textView3 = new TextView(context);
        textView3.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        textView3.setBackgroundColor(0);
        textView3.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        textView3.setGravity(3);
        textView3.setTypeface(Typeface.create("Helvetica", 0));
        textView3.setTextSize(12.0f);
        textView3.setText(com.paypal.android.a.h.a("ANDROID_primary_source") + ":");
        linearLayout2.addView(textView3);
        TextView textView4 = new TextView(context);
        textView4.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView4.setBackgroundColor(0);
        textView4.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        textView4.setGravity(5);
        textView4.setTypeface(Typeface.create("Helvetica", 0));
        textView4.setTextSize(12.0f);
        textView4.setText(com.paypal.android.a.h.a("ANDROID_paypal_balance"));
        linearLayout2.addView(textView4);
        TextView textView5 = new TextView(context);
        textView5.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        textView5.setBackgroundColor(0);
        textView5.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        textView5.setGravity(3);
        textView5.setTypeface(Typeface.create("Helvetica", 0));
        textView5.setTextSize(12.0f);
        textView5.setPadding(10, 10, 10, 10);
        String str = com.paypal.android.a.h.a("ANDROID_preapproval_agreement").replace("%m", preapproval.getMerchantName()) + " " + com.paypal.android.a.h.a("ANDROID_view_policies");
        SpannableString spannableString = new SpannableString(str);
        spannableString.setSpan(new UnderlineSpan(), str.indexOf(com.paypal.android.a.h.a("ANDROID_view_policies")), spannableString.length(), 0);
        spannableString.setSpan(new URLSpan(new String("https://www.paypal.com/" + PayPalActivity._paypal.getLanguage().substring(0, 2) + "/cgi-bin/webscr?cmd=xpt/Marketing/popup/FundingMixEducation-outside")), str.indexOf(com.paypal.android.a.h.a("ANDROID_view_policies")), spannableString.length(), 33);
        Linkify.addLinks(spannableString, Pattern.compile(com.paypal.android.a.h.a("ANDROID_view_policies")), Constants.HTTPS);
        textView5.setText(spannableString);
        textView5.setMovementMethod(LinkMovementMethod.getInstance());
        this.k.addView(textView5);
        LinearLayout linearLayoutA5 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA5.setOrientation(1);
        linearLayoutA5.setPadding(5, 10, 5, 10);
        this.g = new i(context, i.a.YELLOW_ALERT);
        this.g.a("This page is currently being used to test components.");
        this.g.setPadding(0, 5, 0, 5);
        this.g.setVisibility(8);
        linearLayoutA5.addView(this.g);
        this.k.addView(linearLayoutA5);
        LinearLayout linearLayoutA6 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA6.setOrientation(1);
        linearLayoutA6.setGravity(1);
        this.c = new Button(context);
        if (PayPal.getInstance().getPreapproval().getType() == 1) {
            this.c.setText(com.paypal.android.a.h.a("ANDROID_agree_pay"));
        } else {
            this.c.setText(com.paypal.android.a.h.a("ANDROID_agree"));
        }
        this.c.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b(), 0.5f));
        this.c.setGravity(17);
        this.c.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.c.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.c.setOnClickListener(this);
        LinearLayout linearLayoutA7 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA7.setOrientation(1);
        linearLayoutA7.setGravity(1);
        linearLayoutA7.addView(this.c);
        linearLayoutA7.setPadding(0, 15, 0, 15);
        linearLayoutA6.addView(linearLayoutA7);
        this.e = new Button(context);
        this.e.setText(com.paypal.android.a.h.a("ANDROID_cancel"));
        this.e.setLayoutParams(new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b(), 0.5f));
        this.e.setGravity(17);
        this.e.setBackgroundDrawable(com.paypal.android.a.e.b());
        this.e.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.e.setOnClickListener(this);
        linearLayoutA6.addView(this.e);
        this.k.addView(linearLayoutA6);
        addView(this.k);
        this.l = new RelativeLayout(context);
        this.l.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        this.l.setBackgroundDrawable(com.paypal.android.a.d.a());
        LinearLayout linearLayoutA8 = com.paypal.android.a.d.a(context, -1, -2);
        RelativeLayout.LayoutParams layoutParams = new RelativeLayout.LayoutParams(linearLayoutA8.getLayoutParams());
        layoutParams.addRule(13);
        linearLayoutA8.setLayoutParams(layoutParams);
        linearLayoutA8.setOrientation(1);
        linearLayoutA8.setGravity(1);
        if (n == null) {
            n = new com.paypal.android.b.e(context);
        } else {
            ((LinearLayout) n.getParent()).removeAllViews();
        }
        this.m = o.a(o.a.HELVETICA_16_NORMAL, context);
        this.m.setGravity(1);
        this.m.setTextColor(-13408615);
        this.m.setText(com.paypal.android.a.h.a("ANDROID_processing_transaction_message"));
        linearLayoutA8.addView(n);
        linearLayoutA8.addView(this.m);
        this.l.addView(linearLayoutA8);
        this.l.setVisibility(8);
        addView(this.l);
        if (preapproval.getPinRequired()) {
            this.k.setVisibility(8);
        } else {
            this.j.setVisibility(8);
        }
    }

    @Override // com.paypal.android.MEP.b.a.b
    public final void a(com.paypal.android.MEP.b.a aVar, int i) {
    }

    @Override // com.paypal.android.b.g.a
    public final void a(com.paypal.android.b.g gVar, int i) {
        if (i != 1 || this.b == null || gVar == this.b) {
            return;
        }
        this.b.a(0);
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(String str, Object obj) {
    }

    @Override // com.paypal.android.b.j
    public final void b() {
        if (this.a == a.STATE_CONFIRM_PREAPPROVAL) {
            this.b.a(false, true);
            this.j.setVisibility(8);
            this.k.setVisibility(8);
            this.l.setVisibility(0);
            n.a();
            return;
        }
        if (this.a == a.STATE_PIN || this.a == a.STATE_REVIEW || this.a == a.STATE_ERROR) {
            this.b.a(true, false);
            n.b();
            this.l.setVisibility(8);
            if (this.a == a.STATE_PIN) {
                this.j.setVisibility(0);
                this.k.setVisibility(8);
            } else if (this.a == a.STATE_REVIEW) {
                this.j.setVisibility(8);
                this.k.setVisibility(0);
            } else if (this.k.getVisibility() == 0) {
                this.g.a(this.i);
                this.g.setVisibility(0);
            } else {
                this.h.a(this.i);
                this.h.setVisibility(0);
            }
        }
    }

    public final a c() {
        return this.a;
    }

    @Override // com.paypal.android.MEP.a.b
    public final void d(String str) {
        if (this.a == a.STATE_CONFIRM_PREAPPROVAL) {
            this.i = str;
            a(a.STATE_ERROR);
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void l() {
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (this.d == view || this.e == view) {
            new com.paypal.android.MEP.b.f(PayPalActivity.getInstance()).show();
            return;
        }
        if (this.c == view) {
            a(a.STATE_CONFIRM_PREAPPROVAL);
            if (PayPal.getInstance().getServer() == 2) {
                PayPalActivity.getInstance().paymentSucceeded("Demo Preapproval Key", "COMPLETED", true);
                return;
            } else {
                com.paypal.android.a.b.e().a("delegate", this);
                com.paypal.android.a.b.e().a(14);
                return;
            }
        }
        if (this.f == view) {
            try {
                ((InputMethodManager) PayPalActivity.getInstance().getSystemService("input_method")).hideSoftInputFromWindow(findViewById(8001).getWindowToken(), 0);
            } catch (Exception e) {
            }
            try {
                ((InputMethodManager) PayPalActivity.getInstance().getSystemService("input_method")).hideSoftInputFromWindow(findViewById(8002).getWindowToken(), 0);
            } catch (Exception e2) {
            }
            Editable text = ((EditText) findViewById(8001)).getText();
            Editable text2 = ((EditText) findViewById(8002)).getText();
            String string = text.toString();
            String string2 = text2.toString();
            boolean z = string == null || string2 == null;
            if (!string.equals(string2)) {
                z = true;
            }
            if (string.length() < 4 || string.length() > 8) {
                z = true;
            }
            for (int i = 0; i < string.length(); i++) {
                if (string.charAt(i) < '0' || string.charAt(i) > '9') {
                    z = true;
                }
            }
            if (z) {
                this.i = com.paypal.android.a.h.a("ANDROID_pin_invalid");
                a(a.STATE_ERROR);
            } else {
                com.paypal.android.a.b.e().a("Pin", string);
                a(a.STATE_REVIEW);
            }
        }
    }
}
