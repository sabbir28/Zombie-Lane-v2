package com.fortumo.android;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.RadioButton;
import android.widget.RadioGroup;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class co extends cn {
    private boolean a;
    private ck[] b;
    private int c;
    private String d;
    private int e;
    private String f;
    private int g = -1;
    private int h = -1;
    private int[] i;

    protected co(String str, ck[] ckVarArr, int i, int i2, String str2, boolean z) {
        this.d = str;
        this.b = ckVarArr;
        this.c = i;
        this.e = i2;
        this.f = str2;
        this.i = new int[ckVarArr.length];
        this.a = z;
    }

    protected co(Bundle bundle) {
        this.d = bundle.getString("com.fortumo.android.key.PARAM");
        this.c = bundle.getInt("com.fortumo.android.key.SELECTED");
        this.e = bundle.getInt("com.fortumo.android.key.EXPECTED", -1);
        this.f = bundle.getString("com.fortumo.android.key.ERROR_LABEL");
        this.a = bundle.getBoolean("com.fortumo.android.key.REMEMBER");
        int i = bundle.getInt("com.fortumo.android.key.COUNT");
        this.b = new ck[i];
        this.i = new int[i];
        for (int i2 = 0; i2 < i; i2++) {
            this.b[i2] = new ck(bundle.getString("com.fortumo.android.key.LABEL" + i2), bundle.getString("com.fortumo.android.key.VALUE" + i2));
        }
    }

    @Override // com.fortumo.android.cn
    public final View a(Context context) {
        String strA = cg.a(context, this.d);
        if (!TextUtils.isEmpty(strA)) {
            for (int i = 0; i < this.b.length; i++) {
                if (strA.equals(this.b[i].b)) {
                    this.c = i;
                    break;
                }
            }
        }
        RadioGroup radioGroup = new RadioGroup(context);
        int iC = cg.c();
        this.g = iC;
        radioGroup.setId(iC);
        for (int i2 = 0; i2 < this.b.length; i2++) {
            RadioButton radioButton = new RadioButton(context);
            radioButton.setText(this.b[i2].a);
            int[] iArr = this.i;
            int iC2 = cg.c();
            iArr[i2] = iC2;
            radioButton.setId(iC2);
            radioGroup.addView(radioButton);
            if (this.c == i2) {
                radioButton.setChecked(true);
            }
        }
        if (this.f != null) {
            TextView textView = new TextView(context);
            textView.setTextColor(-65536);
            textView.setText(this.f);
            int iC3 = cg.c();
            this.h = iC3;
            textView.setId(iC3);
            textView.setVisibility(8);
            radioGroup.addView(textView);
        }
        return radioGroup;
    }

    @Override // com.fortumo.android.cn
    public final String a() {
        return this.d;
    }

    @Override // com.fortumo.android.cn
    public final String a(View view) {
        ck ckVar;
        RadioGroup radioGroup = (RadioGroup) view.findViewById(this.g);
        if (radioGroup != null && (ckVar = this.b[a(radioGroup)]) != null) {
            return ckVar.b;
        }
        return null;
    }

    @Override // com.fortumo.android.cn
    public final Bundle b(View view) {
        RadioGroup radioGroup = (RadioGroup) view.findViewById(this.g);
        if (radioGroup != null) {
            this.c = a(radioGroup);
        }
        return b();
    }

    private int a(RadioGroup radioGroup) {
        int checkedRadioButtonId = radioGroup.getCheckedRadioButtonId();
        for (int i = 0; i < this.i.length; i++) {
            if (this.i[i] == checkedRadioButtonId) {
                return i;
            }
        }
        return 0;
    }

    @Override // com.fortumo.android.cn
    public final Bundle b() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.key.PARAM", this.d);
        bundle.putInt("com.fortumo.android.key.SELECTED", this.c);
        bundle.putInt("com.fortumo.android.key.EXPECTED", this.e);
        bundle.putString("com.fortumo.android.key.ERROR_LABEL", this.f);
        bundle.putBoolean("com.fortumo.android.key.REMEMBER", this.a);
        bundle.putInt("com.fortumo.android.key.COUNT", this.b.length);
        for (int i = 0; i < this.b.length; i++) {
            bundle.putString("com.fortumo.android.key.LABEL" + i, this.b[i].a);
            bundle.putString("com.fortumo.android.key.VALUE" + i, this.b[i].b);
        }
        return bundle;
    }

    @Override // com.fortumo.android.cn
    public final boolean c(View view) {
        RadioGroup radioGroup = (RadioGroup) view.findViewById(this.g);
        TextView textView = (TextView) view.findViewById(this.h);
        if (textView == null || radioGroup == null) {
            return true;
        }
        if (this.e == -1 || TextUtils.isEmpty(this.f)) {
            return true;
        }
        if (a(radioGroup) == this.e) {
            textView.setVisibility(8);
            return true;
        }
        textView.setVisibility(0);
        return false;
    }

    @Override // com.fortumo.android.cn
    public final boolean c() {
        return this.a;
    }
}
