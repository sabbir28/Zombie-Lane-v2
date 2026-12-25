package com.flurry.android;

import android.content.Context;
import android.content.Intent;
import com.facebook.internal.NativeProtocol;

/* JADX INFO: loaded from: classes.dex */
final class c extends an {
    private /* synthetic */ String a;
    private /* synthetic */ Context b;
    private /* synthetic */ boolean c;
    private /* synthetic */ bo d;

    c(bo boVar, String str, Context context, boolean z) {
        this.d = boVar;
        this.a = str;
        this.b = context;
        this.c = z;
    }

    @Override // com.flurry.android.an
    public final void a() {
        if (this.a != null) {
            if (this.a.startsWith("market://")) {
                this.d.b(this.b, this.a);
                return;
            }
            if (this.a.startsWith("http")) {
                Intent intent = new Intent(this.b, (Class<?>) FlurryFullscreenTakeoverActivity.class);
                intent.putExtra(NativeProtocol.IMAGE_URL_KEY, this.a);
                if (this.c && ac.a(this.b, intent)) {
                    this.b.startActivity(intent);
                    return;
                } else {
                    bm.b(bo.a, "Unable to launch FlurryFullscreenTakeoverActivity, falling back to browser. Fix by declaring this Activity in your AndroidManifest.xml");
                    ac.a(this.b, this.a);
                    return;
                }
            }
            if (!ac.a(this.b, this.a)) {
                bm.d(bo.a, "Failed to launch intent for:" + this.a);
                return;
            }
            return;
        }
        bm.d(bo.a, "Unable to launch intent for: " + this.a);
    }
}
