package com.paypal.android.MEP.a;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.support.v4.view.ViewCompat;
import android.telephony.TelephonyManager;
import android.text.util.Linkify;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import com.dchoc.compat.Compat;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.a.o;
import com.paypal.android.b.j;

/* JADX INFO: loaded from: classes.dex */
public final class f extends j implements View.OnClickListener {
    private Button a;

    public f(Context context) {
        super(context);
    }

    @Override // com.paypal.android.b.j
    public final void a() {
    }

    @Override // com.paypal.android.b.j
    protected final void a(Context context) {
        String str;
        super.a(context);
        setId(9006);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setOrientation(1);
        linearLayout.setLayoutParams(new RelativeLayout.LayoutParams(-1, -1));
        linearLayout.setBackgroundDrawable(com.paypal.android.a.d.a());
        linearLayout.setPadding(10, 5, 10, 5);
        linearLayout.setGravity(1);
        linearLayout.addView(new com.paypal.android.b.h(com.paypal.android.a.h.a("ANDROID_help"), context));
        LinearLayout linearLayout2 = new LinearLayout(context);
        linearLayout2.setOrientation(1);
        linearLayout2.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout2.setPadding(0, 0, 0, 15);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-1, -1510918, -1510918, -1510918, -1510918, -1510918});
        gradientDrawable.setCornerRadius(10.0f);
        gradientDrawable.setStroke(2, -8280890);
        linearLayout2.setBackgroundDrawable(gradientDrawable);
        TextView textViewA = o.a(o.a.HELVETICA_16_BOLD, context);
        textViewA.setText(com.paypal.android.a.h.a("ANDROID_about_paypal"));
        linearLayout2.addView(textViewA);
        TextView textViewA2 = o.a(o.a.HELVETICA_16_NORMAL, context);
        textViewA2.setText(com.paypal.android.a.h.a("ANDROID_help_string"));
        Linkify.addLinks(textViewA2, 1);
        linearLayout2.addView(textViewA2);
        TextView textViewA3 = o.a(o.a.HELVETICA_16_BOLD, context);
        textViewA3.setText(com.paypal.android.a.h.a("ANDROID_sign_up"));
        linearLayout2.addView(textViewA3);
        TextView textViewA4 = o.a(o.a.HELVETICA_16_NORMAL, context);
        textViewA4.setText(com.paypal.android.a.h.a("ANDROID_no_account"));
        Linkify.addLinks(textViewA4, 1);
        linearLayout2.addView(textViewA4);
        TextView textViewA5 = o.a(o.a.HELVETICA_16_BOLD, context);
        textViewA5.setText(com.paypal.android.a.h.a("ANDROID_forgot_password"));
        linearLayout2.addView(textViewA5);
        TextView textViewA6 = o.a(o.a.HELVETICA_16_NORMAL, context);
        textViewA6.setText(com.paypal.android.a.h.a("ANDROID_forgot_password_body"));
        Linkify.addLinks(textViewA6, 1);
        linearLayout2.addView(textViewA6);
        if (PayPal.getInstance().shouldShowFees()) {
            TextView textViewA7 = o.a(o.a.HELVETICA_16_BOLD, context);
            textViewA7.setText(com.paypal.android.a.h.a("ANDROID_help_fees_header"));
            linearLayout2.addView(textViewA7);
            TextView textViewA8 = o.a(o.a.HELVETICA_16_NORMAL, context);
            textViewA8.setText(com.paypal.android.a.h.a("ANDROID_help_fees_body"));
            Linkify.addLinks(textViewA8, 1);
            linearLayout2.addView(textViewA8);
        }
        TelephonyManager telephonyManager = (TelephonyManager) PayPal.getInstance().getParentContext().getSystemService("phone");
        String str2 = telephonyManager.getPhoneType() == 1 ? "IMEI" : "MEID";
        TextView textViewA9 = o.a(o.a.HELVETICA_16_BOLD, context);
        textViewA9.setPadding(5, 1, 5, 2);
        textViewA9.setText(com.paypal.android.a.h.a("ANDROID_debug_support"));
        linearLayout2.addView(textViewA9);
        TextView textViewA10 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA10.setPadding(5, 1, 5, 2);
        textViewA10.setText(com.paypal.android.a.h.a("ANDROID_debug_version") + ": " + PayPal.getVersionWithoutBuild());
        linearLayout2.addView(textViewA10);
        TextView textViewA11 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA11.setPadding(5, 1, 5, 2);
        textViewA11.setText(com.paypal.android.a.h.a("ANDROID_debug_build") + ": " + PayPal.getBuild());
        linearLayout2.addView(textViewA11);
        TextView textViewA12 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA12.setPadding(5, 1, 5, 2);
        textViewA12.setText(com.paypal.android.a.h.a("ANDROID_debug_platform") + ": Android");
        linearLayout2.addView(textViewA12);
        TextView textViewA13 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA13.setPadding(5, 1, 5, 2);
        textViewA13.setText(com.paypal.android.a.h.a("ANDROID_debug_model") + ": " + Build.MODEL);
        linearLayout2.addView(textViewA13);
        TextView textViewA14 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA14.setPadding(5, 1, 5, 2);
        textViewA14.setText(com.paypal.android.a.h.a("ANDROID_debug_os") + ": " + Build.VERSION.RELEASE);
        linearLayout2.addView(textViewA14);
        switch (PayPal.getInstance().getServer()) {
            case 0:
                str = "Sandbox";
                break;
            case 1:
            default:
                str = "Live";
                break;
            case 2:
                str = "Demo";
                break;
            case 3:
                str = "Stage (" + com.paypal.android.a.b.b() + ")";
                break;
        }
        TextView textViewA15 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA15.setPadding(5, 1, 5, 2);
        textViewA15.setText(com.paypal.android.a.h.a("ANDROID_debug_server") + ": " + str);
        linearLayout2.addView(textViewA15);
        TextView textViewA16 = o.a(o.a.HELVETICA_14_NORMAL, context);
        textViewA16.setPadding(5, 1, 5, 2);
        textViewA16.setText(str2 + ": " + Compat.getDeviceId(telephonyManager));
        linearLayout2.addView(textViewA16);
        linearLayout.addView(linearLayout2);
        this.a = new Button(context);
        this.a.setText(com.paypal.android.a.h.a("ANDROID_ok"));
        this.a.setLayoutParams(new RelativeLayout.LayoutParams(-1, com.paypal.android.a.d.b()));
        this.a.setGravity(17);
        this.a.setBackgroundDrawable(com.paypal.android.a.e.a());
        this.a.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        this.a.setOnClickListener(this);
        LinearLayout linearLayout3 = new LinearLayout(context);
        linearLayout3.setOrientation(1);
        linearLayout3.setLayoutParams(new RelativeLayout.LayoutParams(-1, -2));
        linearLayout3.setPadding(0, 15, 0, 0);
        linearLayout3.addView(this.a);
        linearLayout.addView(linearLayout3);
        addView(linearLayout);
    }

    @Override // com.paypal.android.b.j
    public final void b() {
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (view == this.a) {
            d.AnonymousClass1.a();
        }
    }
}
