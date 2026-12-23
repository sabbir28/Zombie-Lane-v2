package com.flurry.android;

import android.app.Dialog;
import android.content.Context;
import android.view.MotionEvent;

/* JADX INFO: loaded from: classes.dex */
final class t extends Dialog {
    private /* synthetic */ bf a;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    t(bf bfVar, Context context, int i) {
        super(context, i);
        this.a = bfVar;
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (this.a.a.w != null) {
            return this.a.a.w.dispatchTouchEvent(motionEvent);
        }
        return false;
    }

    @Override // android.app.Dialog, android.view.Window.Callback
    public final boolean dispatchTrackballEvent(MotionEvent motionEvent) {
        if (this.a.a.w != null) {
            return this.a.a.w.dispatchTrackballEvent(motionEvent);
        }
        return false;
    }
}
