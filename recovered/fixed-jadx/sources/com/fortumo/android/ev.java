package com.fortumo.android;

import android.telephony.PhoneStateListener;
import android.telephony.ServiceState;

/* JADX INFO: loaded from: classes.dex */
final class ev extends PhoneStateListener {
    public boolean a;
    public int b;

    /* synthetic */ ev() {
        this((byte) 0);
    }

    private ev(byte b) {
        this.a = false;
        this.b = 0;
    }

    @Override // android.telephony.PhoneStateListener
    public final void onServiceStateChanged(ServiceState serviceState) {
        this.a = true;
        this.b = serviceState.getState();
    }
}
