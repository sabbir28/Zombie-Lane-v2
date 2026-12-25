package com.fortumo.android;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
final class dz extends BroadcastReceiver {
    private /* synthetic */ dv a;

    dz(dv dvVar) {
        this.a = dvVar;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        boolean z;
        long longExtra = intent.getLongExtra("com.fortumo.android.extra.MESSAGE_ID", -1L);
        if (longExtra != -1) {
            int resultCode = getResultCode();
            switch (resultCode) {
                case -1:
                    eo.a("SMS sent");
                    break;
                case 1:
                    eo.b("SMS not sent - generic failure");
                    break;
                case 2:
                    eo.b("SMS not sent - radio off");
                    break;
                case 3:
                    eo.b("SMS not sent - null pdu");
                    break;
                case 4:
                    eo.b("SMS not sent - no service");
                    break;
            }
            if (resultCode != -1) {
                synchronized (ct.b) {
                    Iterator it = ct.b.iterator();
                    while (true) {
                        if (it.hasNext()) {
                            df dfVar = (df) it.next();
                            if (dfVar.b() == longExtra) {
                                synchronized (dfVar) {
                                    dfVar.a(3);
                                }
                                z = true;
                            }
                        } else {
                            z = false;
                        }
                    }
                }
                if (z) {
                    this.a.g.b();
                }
            }
        }
    }
}
