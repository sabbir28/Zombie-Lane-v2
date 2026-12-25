package com.paypal.android.b;

import android.content.Context;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class d extends b implements View.OnClickListener {
    private a a;

    public interface a {
        void a();
    }

    public d(Context context) {
        super(context);
        setOnClickListener(this);
    }

    public final void a(a aVar) {
        this.a = aVar;
    }

    @Override // com.paypal.android.b.b, android.widget.TextView, android.view.View
    protected final void drawableStateChanged() {
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        if (view == this) {
            a(a() == 0 ? 1 : 0);
            if (this.a != null) {
                this.a.a();
            }
        }
    }
}
