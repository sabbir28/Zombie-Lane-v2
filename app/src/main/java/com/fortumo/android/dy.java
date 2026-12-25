package com.fortumo.android;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.telephony.SmsMessage;
import android.text.TextUtils;
import java.util.LinkedList;

/* JADX INFO: loaded from: classes.dex */
final class dy extends BroadcastReceiver {
    private /* synthetic */ dv a;

    dy(dv dvVar) {
        this.a = dvVar;
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        try {
            LinkedList<df> linkedList = new LinkedList();
            synchronized (ct.b) {
                linkedList.addAll(ct.b);
            }
            for (Object obj : (Object[]) intent.getExtras().get("pdus")) {
                SmsMessage smsMessageCreateFromPdu = SmsMessage.createFromPdu((byte[]) obj);
                if (!TextUtils.isEmpty(smsMessageCreateFromPdu.getMessageBody())) {
                    for (df dfVar : linkedList) {
                        if (dfVar.f() == 1) {
                            String messageBody = smsMessageCreateFromPdu.getMessageBody();
                            if (messageBody.contains(dfVar.v()) || (!TextUtils.isEmpty(dfVar.y()) && messageBody.contains(dfVar.y()))) {
                                aa.a("purchase sms received");
                                synchronized (dfVar) {
                                    dfVar.a(2);
                                }
                                new ea(dfVar, this.a.c).start();
                                this.a.g.b();
                                synchronized (ct.b) {
                                    ct.b.remove(dfVar);
                                }
                            } else if ((dfVar.k() == 1 || dfVar.k() == 3) && !TextUtils.isEmpty(dfVar.l()) && messageBody.contains(dfVar.l())) {
                                synchronized (dfVar) {
                                    dfVar.a(messageBody);
                                }
                                new ea(dfVar, this.a.c).start();
                            } else if (messageBody.contains(dfVar.w()) || (!TextUtils.isEmpty(dfVar.z()) && messageBody.contains(dfVar.z()))) {
                                synchronized (dfVar) {
                                    dfVar.a(3);
                                }
                                new ea(dfVar, this.a.c).start();
                                new dk(context, dfVar.g(), dfVar.j()).a();
                                synchronized (ct.b) {
                                    ct.b.remove(dfVar);
                                }
                                this.a.g.b();
                            } else {
                                continue;
                            }
                        }
                    }
                }
            }
        } catch (Exception e) {
            eo.a(e);
        }
    }
}
