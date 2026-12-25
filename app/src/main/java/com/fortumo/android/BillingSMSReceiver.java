package com.fortumo.android;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.telephony.SmsMessage;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public class BillingSMSReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) throws Throwable {
        if (!"android.provider.Telephony.SMS_RECEIVED".equals(intent.getAction())) {
            eo.c("com.fortumo.android.BillingSMSReceiver.onReceive(Context, Intent) can be called only with \"android.provider.Telephony.SMS_RECEIVED\" intent. Pleas check your manifest file.");
            return;
        }
        if (!Fortumo.isPaymentBroadcastEnabled(context)) {
            eo.c("Broadcast is disabled, there is no sense, to countinue.");
            return;
        }
        dn dnVar = new dn(context);
        if (dnVar.a() != 0) {
            int iA = dnVar.a();
            String[] strArrB = dnVar.b();
            String[] strArrC = dnVar.c();
            String[] strArrF = dnVar.f();
            String[] strArrD = dnVar.d();
            String[] strArrE = dnVar.e();
            boolean z = false;
            try {
                try {
                    Object[] objArr = (Object[]) intent.getExtras().get("pdus");
                    int length = objArr.length;
                    int i = 0;
                    boolean z2 = false;
                    while (i < length) {
                        try {
                            SmsMessage smsMessageCreateFromPdu = SmsMessage.createFromPdu((byte[]) objArr[i]);
                            String messageBody = smsMessageCreateFromPdu.getMessageBody();
                            boolean z3 = z2;
                            for (int i2 = 0; i2 < iA; i2++) {
                                if (!TextUtils.isEmpty(strArrC[i2])) {
                                    if (messageBody.contains(strArrC[i2])) {
                                        dnVar.b(strArrC[i2]);
                                        z3 = true;
                                    } else if (!TextUtils.isEmpty(strArrE[i2]) && messageBody.contains(strArrE[i2])) {
                                        dnVar.b(strArrC[i2]);
                                        z3 = true;
                                    }
                                }
                                if (!TextUtils.isEmpty(strArrB[i2])) {
                                    if (messageBody.contains(strArrB[i2])) {
                                        dnVar.a(strArrB[i2]);
                                        z3 = true;
                                    } else if (!TextUtils.isEmpty(strArrD[i2]) && messageBody.contains(strArrD[i2])) {
                                        dnVar.a(strArrB[i2]);
                                        z3 = true;
                                    }
                                }
                            }
                            for (String str : strArrF) {
                                if (!TextUtils.isEmpty(str) && smsMessageCreateFromPdu.getMessageBody().contains(str)) {
                                    dnVar.a(str, smsMessageCreateFromPdu.getMessageBody());
                                }
                            }
                            i++;
                            z2 = z3;
                        } catch (Exception e) {
                            e = e;
                            eo.a(e);
                            dnVar.h();
                            return;
                        } catch (Throwable th) {
                            th = th;
                            z = z2;
                            if (z) {
                                dnVar.h();
                            }
                            throw th;
                        }
                    }
                    if (z2) {
                        dnVar.h();
                    }
                } catch (Exception e2) {
                    e = e2;
                }
            } catch (Throwable th2) {
                th = th2;
            }
        }
    }
}
