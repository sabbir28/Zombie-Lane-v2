package com.fortumo.android;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class fe extends AlertDialog.Builder {
    private fi a;
    private Context b;
    private View c;
    private View d;
    private View e;
    private View f;
    private DialogInterface.OnCancelListener g;
    private CharSequence h;
    private CharSequence i;
    private float j;
    private boolean k;

    public fe(Context context) {
        super(context);
        this.a = new fi(context);
        this.b = context;
        this.j = 0.0f;
        this.k = false;
    }

    public final AlertDialog.Builder a() {
        this.j = 120.0f;
        return this;
    }

    public final AlertDialog.Builder b() {
        this.k = true;
        return this;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.app.AlertDialog.Builder
    public final AlertDialog create() {
        ViewGroup viewGroupE = fb.e(this.b);
        ViewGroup viewGroupF = fb.f(this.b);
        ViewGroup viewGroupG = fb.g(this.b);
        if (this.k) {
            LinearLayout.LayoutParams layoutParams = (LinearLayout.LayoutParams) viewGroupG.getLayoutParams();
            int iA = eq.a(this.b, 20.0f);
            layoutParams.setMargins(iA, 0, iA, 0);
        }
        LinearLayout linearLayout = new LinearLayout(this.b);
        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, 0);
        layoutParams2.weight = 1.0f;
        if (this.k) {
            int iA2 = eq.a(this.b, 20.0f);
            layoutParams2.setMargins(iA2, 0, iA2, 0);
        }
        linearLayout.setLayoutParams(layoutParams2);
        linearLayout.setOrientation(1);
        if (this.j > 0.0f) {
            linearLayout.setMinimumWidth(eq.a(this.b, 150.0f));
        }
        if (this.c != null) {
            viewGroupG.addView(this.c);
        }
        if (this.d != null) {
            viewGroupG.addView(this.d);
        }
        if (this.e != null) {
            viewGroupG.addView(this.e);
        }
        if (this.i != null) {
            TextView textView = new TextView(this.b);
            textView.setId(5);
            textView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
            textView.setPadding(0, 0, 0, eq.a(this.b, 15.0f));
            textView.setTextSize(2, 16.0f);
            textView.setTextColor(-1);
            textView.setText(this.i);
            linearLayout.addView(textView);
        }
        if (this.h != null) {
            TextView textView2 = new TextView(this.b);
            textView2.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
            textView2.setTextSize(2, 16.0f);
            textView2.setTextColor(-1);
            textView2.setText(this.h);
            linearLayout.addView(textView2);
        }
        if (this.f != null) {
            linearLayout.addView(this.f);
        }
        if (this.g != null) {
            this.a.setOnCancelListener(this.g);
        }
        viewGroupF.addView(linearLayout);
        viewGroupF.addView(viewGroupG);
        if (this.k) {
            fb.b(this.b, viewGroupF);
        }
        viewGroupE.addView(viewGroupF);
        this.a.setView(viewGroupE);
        return this.a;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setMessage(CharSequence charSequence) {
        this.h = charSequence;
        return this;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setNegativeButton(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
        Context context = this.b;
        Button buttonA = fb.a(context, eq.a(context, 6.0f), false);
        buttonA.setOnClickListener(new ff(this, onClickListener));
        buttonA.setText(charSequence);
        buttonA.setId(7);
        this.e = buttonA;
        return this;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setNeutralButton(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
        Context context = this.b;
        Button buttonA = fb.a(context, eq.a(context, 6.0f), false);
        buttonA.setOnClickListener(new fg(this, onClickListener));
        buttonA.setText(charSequence);
        buttonA.setId(8);
        this.d = buttonA;
        return this;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setOnCancelListener(DialogInterface.OnCancelListener onCancelListener) {
        this.g = onCancelListener;
        return this;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setPositiveButton(CharSequence charSequence, DialogInterface.OnClickListener onClickListener) {
        Context context = this.b;
        Button buttonA = fb.a(context, eq.a(context, 6.0f), false);
        buttonA.setOnClickListener(new fh(this, onClickListener));
        buttonA.setText(charSequence);
        buttonA.setId(6);
        this.c = buttonA;
        return this;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setTitle(CharSequence charSequence) {
        super.setTitle(charSequence);
        this.i = charSequence;
        return this;
    }

    @Override // android.app.AlertDialog.Builder
    public final AlertDialog.Builder setView(View view) {
        this.f = view;
        return this;
    }
}
