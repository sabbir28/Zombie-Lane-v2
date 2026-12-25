package com.paypal.android.b;

import android.content.Context;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.LinearLayout;
import com.paypal.android.MEP.PayPal;

/* JADX INFO: loaded from: classes.dex */
public class c extends g implements View.OnClickListener, d.a {
    protected LinearLayout a;
    protected LinearLayout b;
    protected d c;

    public c(Context context) {
        super(context);
        setOnClickListener(this);
        setOnFocusChangeListener(this);
        this.a = new LinearLayout(context);
        this.a.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
        this.a.setOrientation(0);
        this.a.setGravity(5);
        this.a.setPadding(5, 5, 5, 5);
        this.b = new LinearLayout(context);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
        layoutParams.gravity = 1;
        this.b.setLayoutParams(layoutParams);
        this.b.setPadding(5, 0, 5, 5);
        addView(this.a);
        addView(this.b);
        this.b.setVisibility(8);
        this.c = new d(context);
        this.c.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        this.c.a(this);
        this.c.setGravity(16);
        this.c.setVisibility(8);
        this.c.setClickable(false);
        this.c.setFocusable(false);
    }

    @Override // com.paypal.android.b.d.a
    public final void a() {
        a(this.d == 1 ? 0 : 1);
    }

    @Override // com.paypal.android.b.g
    public void a(int i) {
        super.a(i);
        if (i == 1) {
            this.b.setVisibility(0);
            this.c.a(1);
        } else {
            this.b.setVisibility(8);
            this.c.a(0);
        }
    }

    public final void a(Drawable drawable) {
        if (this.c == null) {
            return;
        }
        float fPow = (float) Math.pow(PayPal.getInstance().getDensity(), 2.0d);
        int minimumWidth = (int) (drawable.getMinimumWidth() * fPow);
        int minimumHeight = (int) (fPow * drawable.getMinimumHeight());
        this.c.a(1, drawable);
        this.c.setLayoutParams(new LinearLayout.LayoutParams(minimumWidth, minimumHeight));
    }

    public final void a(boolean z) {
        if (z) {
            setClickable(true);
            setFocusable(true);
            this.c.setVisibility(0);
        } else {
            setClickable(false);
            setFocusable(false);
            this.c.setVisibility(8);
            this.b.setVisibility(8);
        }
    }

    public final void b(Drawable drawable) {
        if (this.c == null) {
            return;
        }
        float fPow = (float) Math.pow(PayPal.getInstance().getDensity(), 2.0d);
        int minimumWidth = (int) (drawable.getMinimumWidth() * fPow);
        int minimumHeight = (int) (fPow * drawable.getMinimumHeight());
        this.c.a(0, drawable);
        this.c.setLayoutParams(new LinearLayout.LayoutParams(minimumWidth, minimumHeight));
    }

    public void onClick(View view) {
        this.c.onClick(this.c);
    }
}
