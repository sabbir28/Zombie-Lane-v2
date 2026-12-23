package com.paypal.android.a;

import android.content.Intent;
import android.util.Log;
import com.facebook.AppEventsConstants;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import java.util.Hashtable;
import junit.framework.Assert;

/* JADX INFO: loaded from: classes.dex */
final class k extends Thread {
    private /* synthetic */ b a;

    k(b bVar) {
        this.a = bVar;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() throws Throwable {
        boolean zB;
        boolean zA;
        while (!this.a.i) {
            com.paypal.android.MEP.a.b bVar = (com.paypal.android.MEP.a.b) this.a.h.get("delegate");
            switch (this.a.g) {
                case 0:
                    PayPal.logd("MPL", "start LOGIN");
                    b.e().a("mpl-review");
                    b.a(this.a, -1);
                    try {
                        zA = b.a(this.a, (String) this.a.h.get("usernameOrPhone"), (String) this.a.h.get("passwordOrPin"));
                    } catch (Exception e) {
                        PayPal.loge("Login", "Error during call to log in. " + e.getMessage());
                        zA = false;
                    }
                    if (!zA) {
                        b.b(this.a, -1);
                    }
                    if (!zA) {
                        b.a(this.a, "LOGIN", bVar);
                    } else {
                        bVar.a(0, (Object) null);
                        PayPal.logd("MPL", "end LOGIN ok");
                    }
                    break;
                case 3:
                    PayPal.logd("MPL", "start CREATE_PAYMENT");
                    b.a(this.a, -1);
                    b.e().a("FundingPlanId", AppEventsConstants.EVENT_PARAM_VALUE_NO);
                    b.e().a("FundingPlans", (Object) null);
                    b.e().a("DefaultFundingPlan", (Object) null);
                    Hashtable hashtableY = this.a.y();
                    if (hashtableY == null) {
                        b.b(this.a, -1);
                        b.a(this.a, "CREATE_PAYMENT", bVar);
                    } else {
                        if (((String) hashtableY.get("ActionType")).equals("PAY")) {
                            bVar.a(4, "-1");
                        } else {
                            bVar.a(3, hashtableY);
                        }
                        PayPal.logd("MPL", "end CREATE_PAYMENT ok");
                    }
                    break;
                case 4:
                    PayPal.logd("MPL", "start SEND_PAYMENT");
                    b.a(this.a, -1);
                    if (!this.a.s()) {
                        bVar.d(this.a.f());
                        PayPalActivity.getInstance().sendBroadcast(new Intent("CHANGE_STRING"));
                    } else {
                        String strH = b.h(this.a);
                        if (strH == null || strH.length() <= 0) {
                            b.b(this.a, -1);
                        } else {
                            this.a.a("mpl-success");
                        }
                        if (strH == null || strH.length() <= 0) {
                            b.a(this.a, "SEND_PAYMENT", bVar);
                        } else {
                            bVar.a(4, strH);
                            PayPal.logd("MPL", "end SEND_PAYMENT ok");
                        }
                        PayPalActivity.getInstance().sendBroadcast(new Intent("CHANGE_STRING"));
                    }
                    break;
                case 5:
                    PayPal.logd("MPL", "start FUNDING");
                    b.a(this.a, -1);
                    Hashtable hashtableZ = this.a.z();
                    if (hashtableZ == null) {
                        b.b(this.a, -1);
                        b.a(this.a, "FUNDING", bVar);
                    } else {
                        bVar.a(5, hashtableZ);
                        PayPal.logd("MPL", "end FUNDING ok");
                    }
                    break;
                case 6:
                    Assert.assertTrue("UPDATE_PAYMENT is supposed to be dead code", false);
                    break;
                case 7:
                    b.a(this.a, -1);
                    if (!this.a.t()) {
                        b.b(this.a, -1);
                        b.a(this.a, "GET_SHIPPING_ADDRESSES", bVar);
                    } else {
                        bVar.a(7, this.a.h);
                    }
                    break;
                case 8:
                    PayPal.logd("MPL", "start CHECK_AUTH");
                    b.a(this.a, -1);
                    if (this.a.B()) {
                        b.a.a(8, this.a.h);
                        PayPal.logd("MPL", "end CHECK_AUTH ok");
                    } else {
                        b.a(this.a, 8, b.a);
                    }
                    b.b(this.a, -1);
                    break;
                case 9:
                    Assert.assertTrue("QUICK_PAY is supposed to be dead code", false);
                    break;
                case 10:
                    b.a(this.a, -1);
                    PayPal.logd("MPL", "start QUICK_LOGIN");
                    try {
                        zB = this.a.B();
                        try {
                            zB = b.e(this.a);
                        } catch (Exception e2) {
                            e = e2;
                            Log.e("Login", "Error during call to log in. " + e.getMessage());
                        }
                    } catch (Exception e3) {
                        e = e3;
                        zB = false;
                    }
                    if (!zB) {
                        b.b(this.a, -1);
                    }
                    if (!zB) {
                        b.a(this.a, "QUICK_LOGIN", bVar);
                    } else {
                        bVar.a(10, (Object) null);
                        PayPal.logd("MPL", "end QUICK_LOGIN ok");
                    }
                    break;
                case 11:
                    PayPal.logd("MPL", "start CREATE_PIN");
                    b.a(this.a, -1);
                    if (!this.a.C()) {
                        b.b(this.a, -1);
                        b.a(this.a, "CREATE_PIN", bVar);
                    } else {
                        bVar.a(11, this.a.h);
                        PayPal.logd("MPL", "end CREATE_PIN ok");
                    }
                    break;
                case 12:
                    PayPal.logd("MPL", "start REMOVE_AUTH");
                    b.a(this.a, -1);
                    if (this.a.D()) {
                        b.b.a(12, this.a.h);
                        PayPal.logd("MPL", "end REMOVE_AUTH ok");
                    } else {
                        b.a(this.a, 12, b.b);
                    }
                    b.b(this.a, -1);
                    break;
                case 13:
                    b.a(this.a, -1);
                    if (!this.a.v()) {
                        b.b(this.a, -1);
                        b.a(this.a, "PREAPPROVAL_DETAILS", bVar);
                    } else {
                        bVar.a(13, (Object) null);
                    }
                    break;
                case 14:
                    b.a(this.a, -1);
                    if (!this.a.w()) {
                        b.b(this.a, -1);
                        b.a(this.a, "PREAPPROVAL_CONFIRM", bVar);
                    } else {
                        bVar.a(14, (Object) null);
                    }
                    break;
                case 15:
                    if (!this.a.u()) {
                        b.b(this.a, -1);
                        b.a(this.a, "CREATE_PREAPPROVAL", bVar);
                    } else {
                        bVar.a(15, (Object) null);
                    }
                    break;
            }
            try {
                Thread.sleep(100L);
            } catch (Exception e4) {
                e4.printStackTrace();
            }
        }
        PayPal.logd("NetworkHandler", "thread exiting");
    }
}
