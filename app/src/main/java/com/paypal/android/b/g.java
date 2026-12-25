package com.paypal.android.b;

import android.content.Context;
import android.view.View;
import android.widget.LinearLayout;

/* JADX INFO: loaded from: classes.dex */
public class g extends LinearLayout implements View.OnFocusChangeListener {
    private LinearLayout.LayoutParams[] a;
    private a b;
    private int c;
    protected int d;

    public interface a {
        void a(g gVar, int i);
    }

    public g(Context context) {
        super(context);
        setOnFocusChangeListener(this);
        setFocusable(true);
        this.d = 0;
        this.c = 2;
        setOrientation(1);
    }

    public void a(int i) {
        if (i == this.d) {
            return;
        }
        if (i < 0 || i >= this.c) {
            throw new IllegalArgumentException("State " + i + " is outside the acceptable range 0-" + (this.c - 1));
        }
        this.d = i;
        setLayoutParams(this.a[this.d]);
        if (this.b != null) {
            this.b.a(this, i);
        }
    }

    public final void a(LinearLayout.LayoutParams layoutParams, int i) {
        if (this.a == null) {
            this.a = new LinearLayout.LayoutParams[this.c];
        }
        this.a[i] = layoutParams;
        if (i == this.d) {
            setLayoutParams(layoutParams);
        }
    }

    public final void a(a aVar) {
        this.b = aVar;
    }

    public void b(boolean z) {
    }

    @Override // android.view.View.OnFocusChangeListener
    public void onFocusChange(View view, boolean z) {
        b(z);
    }
}
