package com.fortumo.android;

import android.R;
import android.content.Context;
import android.graphics.Color;
import android.os.Bundle;
import android.view.View;
import android.webkit.WebView;
import android.widget.LinearLayout;
import com.dchoc.idead.servlets.Servlets;

/* JADX INFO: loaded from: classes.dex */
public final class cr extends cn {
    private String a;
    private cl b;

    public cr(String str) {
        this.a = str;
    }

    public cr(Bundle bundle) {
        this.a = bundle.getString("com.fortumo.android.key.SOURCE");
    }

    @Override // com.fortumo.android.cn
    public final View a(Context context) {
        WebView webView = new WebView(context);
        webView.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
        webView.setBackgroundColor(0);
        int color = context.getResources().getColor(R.color.primary_text_dark);
        webView.loadDataWithBaseURL("", "<font color=\"rgb(" + Color.red(color) + Servlets.VALUE_SEPARATOR + Color.green(color) + Servlets.VALUE_SEPARATOR + Color.blue(color) + ")\">" + this.a + "</font>", "text/html", "UTF-8", "");
        webView.getSettings().setJavaScriptEnabled(true);
        webView.setWebViewClient(new cs(this));
        return webView;
    }

    public final void a(cl clVar) {
        this.b = clVar;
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
    public final Bundle b(View view) {
        return b();
    }

    @Override // com.fortumo.android.cn
    public final Bundle b() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.key.SOURCE", this.a);
        return bundle;
    }

    @Override // com.fortumo.android.cn
    public final boolean c(View view) {
        return true;
    }

    @Override // com.fortumo.android.cn
    public final boolean c() {
        return false;
    }
}
