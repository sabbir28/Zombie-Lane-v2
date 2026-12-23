package com.fortumo.android;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.telephony.SmsMessage;
import android.text.TextUtils;
import java.util.LinkedList;
import java.util.Queue;

/* JADX INFO: loaded from: classes.dex */
public final class dt extends BroadcastReceiver {
    private du a = null;
    private Queue b = new LinkedList();

    public final void a(du duVar) {
        this.a = duVar;
        if (duVar != null) {
            while (!this.b.isEmpty()) {
                duVar.a((SmsMessage) this.b.poll());
            }
        }
    }

    @Override // android.content.BroadcastReceiver
    public final void onReceive(Context context, Intent intent) {
        if (!"android.provider.Telephony.SMS_RECEIVED".equals(intent.getAction())) {
            String str = "SmsBroadcastReceiver.onReceive : invalid broadcast " + intent.getAction();
            return;
        }
        try {
            for (Object obj : (Object[]) intent.getExtras().get("pdus")) {
                SmsMessage smsMessageCreateFromPdu = SmsMessage.createFromPdu((byte[]) obj);
                if (!TextUtils.isEmpty(smsMessageCreateFromPdu.getMessageBody())) {
                    if (this.a != null) {
                        this.a.a(smsMessageCreateFromPdu);
                    } else {
                        this.b.add(smsMessageCreateFromPdu);
                    }
                }
            }
        } catch (Exception e) {
            eo.a(e);
        }
    }
}
