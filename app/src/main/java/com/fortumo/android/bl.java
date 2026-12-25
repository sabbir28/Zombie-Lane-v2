package com.fortumo.android;

import android.app.Dialog;

/* JADX INFO: loaded from: classes.dex */
final class bl implements cl {
    private /* synthetic */ FortumoActivity a;

    bl(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // com.fortumo.android.cl
    public final void a(String str) {
        String str2 = "Event: " + str;
        if (str.equalsIgnoreCase("fortumo:dialog/terms")) {
            Dialog dialogA = this.a.a(-1);
            dialogA.setOnKeyListener(FortumoActivity.y);
            dialogA.show();
        }
    }
}
