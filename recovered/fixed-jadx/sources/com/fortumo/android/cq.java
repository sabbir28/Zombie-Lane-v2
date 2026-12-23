package com.fortumo.android;

import android.content.Context;
import android.os.Bundle;
import android.text.Html;
import android.view.View;
import android.widget.TextView;

/* JADX INFO: loaded from: classes.dex */
public final class cq extends cn {
    private String a;

    protected cq(Bundle bundle) {
        this.a = bundle.getString("com.fortumo.android.key.TEXT");
    }

    protected cq(String str) {
        this.a = str;
    }

    @Override // com.fortumo.android.cn
    public final View a(Context context) {
        TextView textView = new TextView(context);
        textView.setText(Html.fromHtml(this.a));
        return textView;
    }

    @Override // com.fortumo.android.cn
    public final String a() {
        return null;
    }

    @Override // com.fortumo.android.cn
    public final String a(View view) {
        return null;
    }

    @Override // com.fortumo.android.cn
    public final Bundle b() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.key.TEXT", this.a);
        return bundle;
    }

    @Override // com.fortumo.android.cn
    public final Bundle b(View view) {
        return b();
    }

    @Override // com.fortumo.android.cn
    public final boolean c() {
        return false;
    }

    @Override // com.fortumo.android.cn
    public final boolean c(View view) {
        return true;
    }
}
