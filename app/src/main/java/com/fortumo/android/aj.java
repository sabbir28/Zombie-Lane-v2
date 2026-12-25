package com.fortumo.android;

import android.app.Dialog;
import android.webkit.WebView;
import android.webkit.WebViewClient;

/* JADX INFO: loaded from: classes.dex */
final class aj extends WebViewClient {
    private /* synthetic */ FortumoActivity a;

    aj(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.webkit.WebViewClient
    public final boolean shouldOverrideUrlLoading(WebView webView, String str) {
        String str2 = "Url: " + str;
        if (str.equalsIgnoreCase("fortumo:dialog/terms")) {
            Dialog dialogA = this.a.a(-1);
            dialogA.setOnKeyListener(FortumoActivity.y);
            dialogA.show();
            return false;
        }
        return false;
    }
}
