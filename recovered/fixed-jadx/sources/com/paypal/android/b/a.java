package com.paypal.android.b;

import android.R;
import android.content.Context;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.widget.CheckBox;
import android.widget.LinearLayout;
import com.paypal.android.MEP.PayPal;

/* JADX INFO: loaded from: classes.dex */
public final class a extends CheckBox {
    private StateListDrawable a;

    public a(Context context) throws Throwable {
        super(context);
        Drawable drawableA = com.paypal.android.a.e.a(97389, 842);
        Drawable drawableA2 = com.paypal.android.a.e.a(167861, 1154);
        GradientDrawable gradientDrawable = new GradientDrawable();
        gradientDrawable.setVisible(false, false);
        this.a = new StateListDrawable();
        this.a.addState(new int[]{-16842912}, drawableA);
        this.a.addState(new int[]{R.attr.state_checked}, drawableA2);
        setLayoutParams(new LinearLayout.LayoutParams((int) (((double) drawableA.getIntrinsicWidth()) * Math.pow(PayPal.getInstance().getDensity(), 2.0d)), (int) (((double) drawableA.getIntrinsicHeight()) * Math.pow(PayPal.getInstance().getDensity(), 2.0d))));
        setBackgroundDrawable(this.a);
        setButtonDrawable(gradientDrawable);
    }
}
