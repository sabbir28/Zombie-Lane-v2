package com.flurry.android;

import android.R;
import android.support.v4.view.ViewCompat;
import android.view.View;
import android.webkit.WebChromeClient;
import android.widget.FrameLayout;

/* JADX INFO: loaded from: classes.dex */
final class bf extends WebChromeClient {
    final /* synthetic */ ap a;

    /* synthetic */ bf(ap apVar) {
        this(apVar, (byte) 0);
    }

    private bf(ap apVar, byte b) {
        this.a = apVar;
    }

    @Override // android.webkit.WebChromeClient
    public final void onShowCustomView(View view, WebChromeClient.CustomViewCallback customViewCallback) {
        if (this.a.w != null) {
            onShowCustomView(view, this.a.w.getRequestedOrientation(), customViewCallback);
        }
    }

    @Override // android.webkit.WebChromeClient
    public final void onShowCustomView(View view, int i, WebChromeClient.CustomViewCallback customViewCallback) {
        if (this.a.w != null) {
            if (this.a.j == null || this.a.i == null) {
                this.a.j = view;
                this.a.k = i;
                this.a.l = customViewCallback;
                this.a.n = new FrameLayout(this.a.v);
                this.a.n.setBackgroundColor(ViewCompat.MEASURED_STATE_MASK);
                this.a.n.addView(this.a.j, new FrameLayout.LayoutParams(-1, -1, 17));
                ((FrameLayout) this.a.w.getWindow().getDecorView()).addView(this.a.n, -1, -1);
                if (this.a.m == null) {
                    this.a.m = new t(this, this.a.v, R.style.Theme.Translucent.NoTitleBar.Fullscreen);
                    this.a.m.getWindow().setType(1000);
                    this.a.m.setOnShowListener(new s(this));
                    this.a.m.setOnDismissListener(new q(this));
                    this.a.m.setCancelable(true);
                    this.a.m.show();
                }
                this.a.w.setRequestedOrientation(i);
                return;
            }
            this.a.i.onHideCustomView();
        }
    }

    @Override // android.webkit.WebChromeClient
    public final void onHideCustomView() {
        if (this.a.w != null && this.a.j != null) {
            if (this.a.o != null) {
                this.a.o.show();
            }
            ((FrameLayout) this.a.w.getWindow().getDecorView()).removeView(this.a.n);
            this.a.n.removeView(this.a.j);
            if (this.a.m != null && this.a.m.isShowing()) {
                this.a.m.hide();
                this.a.m.setOnDismissListener(null);
                this.a.m.dismiss();
            }
            this.a.m = null;
            this.a.l.onCustomViewHidden();
            this.a.w.setRequestedOrientation(this.a.k);
            this.a.l = null;
            this.a.n = null;
            this.a.j = null;
        }
    }
}
