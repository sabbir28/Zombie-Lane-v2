package com.paypal.android.MEP.b;

import android.content.Intent;
import android.view.View;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;

/* JADX INFO: loaded from: classes.dex */
final class d implements View.OnClickListener {
    private /* synthetic */ a a;

    d(a aVar) {
        this.a = aVar;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int id = view.getId();
        if (this.a.f != null || (id & 2113929216) == 2113929216) {
            if ((id & 2130706432) == 2130706432) {
                int i = id - 2130706432;
                if (this.a.f != null) {
                    (PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g()).put("FundingPlanId", this.a.p.get(i));
                    PayPalActivity.getInstance().sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                }
            } else if ((id & 2113929216) == 2113929216) {
                com.paypal.android.a.b.e().a("FeeBearer", id - 2113929216 == 0 ? "ApplyFeeToSender" : "ApplyFeeToReceiver");
            } else {
                (PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g()).put("ShippingAddressId", (String) this.a.o.get(id - 2097152000));
                if ((PayPal.getInstance().getServer() != 2 ? com.paypal.android.a.b.e().k() : 0) == 0) {
                    PayPalActivity.getInstance().sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                } else {
                    this.a.n.a(com.paypal.android.MEP.a.a.EnumC0005a.STATE_UPDATING);
                }
            }
            this.a.e = true;
            this.a.a(0);
            if (PayPal.getInstance().getServer() == 2) {
                this.a.a(6, (Object) null);
            }
            com.paypal.android.MEP.a.d.AnonymousClass1.b();
        }
    }
}
