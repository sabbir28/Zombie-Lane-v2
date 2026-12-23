package com.fortumo.android;

import android.R;
import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.ArrayAdapter;
import android.widget.LinearLayout;
import android.widget.Spinner;
import android.widget.SpinnerAdapter;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class cp extends cn {
    private ck[] a;
    private int b;
    private String c;
    private int d;
    private String e;
    private boolean f;
    private int g = -1;
    private int h = -1;

    protected cp(Bundle bundle) {
        this.c = bundle.getString("com.fortumo.android.key.PARAM");
        this.b = bundle.getInt("com.fortumo.android.key.SELECTED");
        this.d = bundle.getInt("com.fortumo.android.key.EXPECTED", -1);
        this.e = bundle.getString("com.fortumo.android.key.ERROR_LABEL");
        this.f = bundle.getBoolean("com.fortumo.android.key.REMEMBER");
        int i = bundle.getInt("com.fortumo.android.key.COUNT");
        this.a = new ck[i];
        for (int i2 = 0; i2 < i; i2++) {
            this.a[i2] = new ck(bundle.getString("com.fortumo.android.key.LABEL" + i2), bundle.getString("com.fortumo.android.key.VALUE" + i2));
        }
    }

    protected cp(String str, ck[] ckVarArr, int i, int i2, String str2, boolean z) {
        this.c = str;
        this.a = ckVarArr;
        this.b = i;
        this.d = i2;
        this.e = str2;
        this.f = z;
    }

    @Override // com.fortumo.android.cn
    public final View a(Context context) {
        String strA = cg.a(context, this.c);
        eo.a("stored valie: " + strA);
        if (!TextUtils.isEmpty(strA)) {
            for (int i = 0; i < this.a.length; i++) {
                if (strA.equals(this.a[i].b)) {
                    this.b = i;
                    break;
                }
            }
        }
        LinearLayout linearLayout = new LinearLayout(context);
        Spinner spinner = new Spinner(context);
        int iC = cg.c();
        this.g = iC;
        spinner.setId(iC);
        String[] strArr = new String[this.a.length];
        for (int i2 = 0; i2 < strArr.length; i2++) {
            strArr[i2] = this.a[i2].a;
        }
        ArrayAdapter arrayAdapter = new ArrayAdapter(context, R.layout.simple_spinner_item, strArr);
        arrayAdapter.setDropDownViewResource(R.layout.simple_spinner_dropdown_item);
        spinner.setAdapter((SpinnerAdapter) arrayAdapter);
        if (this.b >= 0 && this.b < this.a.length) {
            spinner.setSelection(this.b);
        }
        linearLayout.setOrientation(1);
        linearLayout.addView(spinner);
        if (this.e != null) {
            TextView textView = new TextView(context);
            textView.setTextColor(-65536);
            textView.setText(this.e);
            int iC2 = cg.c();
            this.h = iC2;
            textView.setId(iC2);
            textView.setVisibility(8);
            linearLayout.addView(textView);
        }
        return linearLayout;
    }

    @Override // com.fortumo.android.cn
    public final String a() {
        return this.c;
    }

    @Override // com.fortumo.android.cn
    public final String a(View view) {
        Spinner spinner = (Spinner) view.findViewById(this.g);
        if (spinner == null) {
            return null;
        }
        return this.a[spinner.getSelectedItemPosition()].b;
    }

    @Override // com.fortumo.android.cn
    public final Bundle b() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.key.PARAM", this.c);
        bundle.putInt("com.fortumo.android.key.SELECTED", this.b);
        bundle.putInt("com.fortumo.android.key.EXPECTED", this.d);
        bundle.putString("com.fortumo.android.key.ERROR_LABEL", this.e);
        bundle.putBoolean("com.fortumo.android.key.REMEMBER", this.f);
        bundle.putInt("com.fortumo.android.key.COUNT", this.a.length);
        for (int i = 0; i < this.a.length; i++) {
            bundle.putString("com.fortumo.android.key.LABEL" + i, this.a[i].a);
            bundle.putString("com.fortumo.android.key.VALUE" + i, this.a[i].b);
        }
        return bundle;
    }

    @Override // com.fortumo.android.cn
    public final Bundle b(View view) {
        Spinner spinner = (Spinner) view.findViewById(this.g);
        if (spinner != null) {
            this.b = spinner.getSelectedItemPosition();
        }
        return b();
    }

    @Override // com.fortumo.android.cn
    public final boolean c() {
        return this.f;
    }

    @Override // com.fortumo.android.cn
    public final boolean c(View view) {
        Spinner spinner = (Spinner) view.findViewById(this.g);
        TextView textView = (TextView) view.findViewById(this.h);
        if (textView == null || spinner == null) {
            return true;
        }
        if (this.d == -1 || TextUtils.isEmpty(this.e)) {
            return true;
        }
        if (spinner.getSelectedItemPosition() == this.d) {
            textView.setVisibility(8);
            return true;
        }
        textView.setVisibility(0);
        return false;
    }
}
