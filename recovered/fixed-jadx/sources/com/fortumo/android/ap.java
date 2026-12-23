package com.fortumo.android;

import android.content.ComponentName;
import android.content.ServiceConnection;
import android.os.IBinder;

/* JADX INFO: loaded from: classes.dex */
final class ap implements ServiceConnection {
    final /* synthetic */ FortumoActivity a;

    ap(FortumoActivity fortumoActivity) {
        this.a = fortumoActivity;
    }

    @Override // android.content.ServiceConnection
    public final void onServiceConnected(ComponentName componentName, IBinder iBinder) {
        if (iBinder instanceof bu) {
            this.a.n = ((bu) iBinder).a;
            this.a.n.a(this.a);
            if (this.a.d != null || this.a.o) {
                return;
            }
            new Thread(new aq(this)).start();
        }
    }

    @Override // android.content.ServiceConnection
    public final void onServiceDisconnected(ComponentName componentName) {
    }
}
