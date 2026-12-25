package com.fortumo.android;

import android.content.Context;
import android.os.Bundle;
import android.text.TextUtils;
import android.view.View;
import android.widget.CheckBox;

/* JADX INFO: loaded from: classes.dex */
public final class cf extends cn {
    private boolean a;
    private boolean b;
    private int c;
    private String d;
    private String e;
    private String f;
    private int g;

    protected cf(String str, String str2, boolean z, int i, String str3, boolean z2) {
        this.f = str;
        this.e = str2;
        this.b = z;
        this.c = i;
        this.d = str3;
        this.a = z2;
    }

    protected cf(Bundle bundle) {
        this.f = bundle.getString("com.fortumo.android.key.LABEL");
        this.e = bundle.getString("com.fortumo.android.key.PARAM");
        this.b = bundle.getBoolean("com.fortumo.android.key.CHECKED");
        this.c = bundle.getInt("com.fortumo.adnroid.key.EXPECTED", 0);
        this.d = bundle.getString("com.fortumo.android.key.ERROR_LABEL");
        this.a = bundle.getBoolean("com.fortumo.android.key.REMEMBER");
    }

    @Override // com.fortumo.android.cn
    public final View a(Context context) {
        String strA = cg.a(context, this.e);
        if (!TextUtils.isEmpty(strA)) {
            this.b = Boolean.parseBoolean(strA);
        }
        CheckBox checkBox = new CheckBox(context);
        checkBox.setText(this.f);
        checkBox.setChecked(this.b);
        int iC = cg.c();
        this.g = iC;
        checkBox.setId(iC);
        return checkBox;
    }

    @Override // com.fortumo.android.cn
    public final String a() {
        return this.e;
    }

    @Override // com.fortumo.android.cn
    public final String a(View view) {
        return Boolean.toString(((CheckBox) view.findViewById(this.g)).isChecked());
    }

    @Override // com.fortumo.android.cn
    public final Bundle b(View view) {
        CheckBox checkBox = (CheckBox) view.findViewById(this.g);
        if (checkBox != null) {
            this.b = checkBox.isChecked();
        }
        return b();
    }

    @Override // com.fortumo.android.cn
    public final Bundle b() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.key.LABEL", this.f);
        bundle.putString("com.fortumo.android.key.PARAM", this.e);
        bundle.putBoolean("com.fortumo.android.key.CHECKED", this.b);
        bundle.putInt("com.fortumo.adnroid.key.EXPECTED", this.c);
        bundle.putString("com.fortumo.android.key.ERROR_LABEL", this.d);
        bundle.putBoolean("com.fortumo.android.key.REMEMBER", this.a);
        return bundle;
    }

    @Override // com.fortumo.android.cn
    public final boolean c(View view) {
        CheckBox checkBox = (CheckBox) view.findViewById(this.g);
        if (this.c == 0 || checkBox == null || TextUtils.isEmpty(this.d)) {
            return true;
        }
        boolean z = checkBox.isChecked() && this.c == 1;
        boolean z2 = !checkBox.isChecked() && this.c == 2;
        if (z || z2) {
            checkBox.setError(null);
            return true;
        }
        checkBox.setError(this.d);
        return false;
    }

    @Override // com.fortumo.android.cn
    public final boolean c() {
        return this.a;
    }
}
