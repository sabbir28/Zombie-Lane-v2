package com.fortumo.android;

import android.content.Context;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class fj extends fi {
    public fj(Context context) {
        super(context);
        ViewGroup viewGroupF = fb.f(context);
        ViewGroup viewGroupE = fb.e(context);
        LinearLayout linearLayout = new LinearLayout(context);
        linearLayout.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        linearLayout.setOrientation(0);
        ProgressBar progressBar = new ProgressBar(context);
        TextView textView = new TextView(context);
        textView.setTextColor(-1);
        textView.setId(101);
        textView.setText(this.b);
        textView.setTextSize(2, 16.0f);
        linearLayout.setGravity(16);
        int iA = eq.a(context, 6.0f);
        textView.setPadding(iA, iA, iA, iA);
        linearLayout.addView(progressBar);
        linearLayout.addView(textView);
        viewGroupF.addView(linearLayout);
        viewGroupE.addView(viewGroupF);
        this.a = viewGroupE;
    }

    @Override // com.fortumo.android.fi, android.app.AlertDialog
    public final void setMessage(CharSequence charSequence) {
        super.setMessage(charSequence);
        TextView textView = (TextView) this.a.findViewById(101);
        if (textView != null) {
            textView.setText(charSequence);
        }
    }
}
