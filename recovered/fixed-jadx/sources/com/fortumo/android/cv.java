package com.fortumo.android;

import android.content.IntentFilter;
import com.dchoc.compat.Compat;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public final class cv extends ct {
    private volatile boolean m;
    private final Object i = new Object();
    private List j = new Vector();
    private dt k = null;
    private Map l = Collections.synchronizedMap(new HashMap());
    private du n = new du(this);

    static /* synthetic */ boolean e(cv cvVar) {
        cvVar.m = true;
        return true;
    }

    @Override // com.fortumo.android.ct, com.fortumo.android.dl
    public final void a(df dfVar) {
        super.a(dfVar);
        this.a = new cw(this, dfVar);
        this.a.start();
    }

    @Override // com.fortumo.android.dl
    public final void a(String str, String str2) {
        this.l.put(str, str2);
    }

    @Override // com.fortumo.android.ct
    public final void b() {
        if (this.k != null) {
            return;
        }
        this.k = new dt();
        Compat.registerReceiver(this.d.getApplicationContext(), this.k, new IntentFilter("android.provider.Telephony.SMS_RECEIVED"));
    }

    @Override // com.fortumo.android.ct
    public final void c() {
        if (this.k != null) {
            try {
                this.d.getApplicationContext().unregisterReceiver(this.k);
            } catch (IllegalArgumentException e) {
            }
            this.k = null;
        }
    }

    public final void d() {
        this.m = true;
    }
}
