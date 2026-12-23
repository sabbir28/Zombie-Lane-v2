package com.fortumo.android;

import android.webkit.WebView;
import android.webkit.WebViewClient;

/* JADX INFO: loaded from: classes.dex */
final class cs extends WebViewClient {
    private /* synthetic */ cr a;

    cs(cr crVar) {
        this.a = crVar;
    }

    @Override // android.webkit.WebViewClient
    public final boolean shouldOverrideUrlLoading(WebView webView, String str) {
        String str2 = "Url: " + str;
        if (!str.startsWith("fortumo:") || this.a.b == null) {
            return false;
        }
        this.a.b.a(str);
        return true;
    }
}
