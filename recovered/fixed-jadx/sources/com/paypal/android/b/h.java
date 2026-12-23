package com.paypal.android.b;

import android.content.Context;
import android.graphics.drawable.GradientDrawable;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.paypal.android.a.o;

/* JADX INFO: loaded from: classes.dex */
public final class h extends LinearLayout {
    public h(String str, Context context) {
        super(context);
        setOrientation(1);
        setPadding(0, 0, 0, 0);
        setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        setGravity(80);
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(0);
        linearLayoutA.setPadding(0, 0, 0, 0);
        linearLayoutA.setGravity(80);
        TextView textViewA = o.a(o.a.HELVETICA_14_BOLD, context);
        textViewA.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 1.0f));
        textViewA.setPadding(5, 5, 0, 0);
        textViewA.setGravity(83);
        textViewA.setBackgroundColor(0);
        textViewA.setTextColor(-3637184);
        textViewA.setText(str);
        linearLayoutA.addView(textViewA);
        linearLayoutA.addView(com.paypal.android.a.e.a(context, "paypal_logo_22.png"));
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -2, -2);
        linearLayoutA2.setPadding(5, 5, 5, 5);
        linearLayoutA2.addView(com.paypal.android.a.e.a(context, "lock-icon.png"));
        linearLayoutA.addView(linearLayoutA2);
        addView(linearLayoutA);
        LinearLayout linearLayoutA3 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA3.setOrientation(0);
        linearLayoutA3.setPadding(5, 5, 5, 10);
        linearLayoutA3.setGravity(48);
        ImageView imageView = new ImageView(context);
        imageView.setLayoutParams(new LinearLayout.LayoutParams(-1, 2));
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{-6042131, -14993820, -6042131});
        gradientDrawable.setCornerRadius(0.0f);
        gradientDrawable.setStroke(0, 0);
        gradientDrawable.setAlpha(128);
        imageView.setBackgroundDrawable(gradientDrawable);
        linearLayoutA3.addView(imageView);
        addView(linearLayoutA3);
    }
}
