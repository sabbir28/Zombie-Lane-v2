package com.fortumo.android;

import android.telephony.SmsMessage;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class du {
    private /* synthetic */ cv a;

    du(cv cvVar) {
        this.a = cvVar;
    }

    public final boolean a(SmsMessage smsMessage) {
        boolean z;
        ArrayList arrayList = new ArrayList(this.a.j.size());
        boolean z2 = false;
        for (cd cdVar : this.a.j) {
            if (cdVar.d().equalsIgnoreCase("mt") && smsMessage.getMessageBody().contains(cdVar.e())) {
                for (int i = 0; i < cdVar.c(); i++) {
                    cdVar.a(i).a(new cb("content", smsMessage.getMessageBody(), true));
                    this.a.f.a(cdVar.a(i));
                    synchronized (this.a.i) {
                        this.a.i.notify();
                    }
                }
                arrayList.add(cdVar);
                z = true;
            } else {
                z = z2;
            }
            z2 = z;
        }
        this.a.j.removeAll(arrayList);
        return z2;
    }
}
