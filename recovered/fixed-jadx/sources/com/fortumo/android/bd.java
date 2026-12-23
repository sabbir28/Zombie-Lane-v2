package com.fortumo.android;

import android.content.Intent;
import android.text.TextUtils;
import android.widget.Toast;

/* JADX INFO: loaded from: classes.dex */
final class bd implements Runnable {
    private /* synthetic */ df a;
    private /* synthetic */ FortumoActivity b;

    bd(FortumoActivity fortumoActivity, df dfVar) {
        this.b = fortumoActivity;
        this.a = dfVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        int iF = this.a == null ? 0 : this.a.f();
        if (iF == 0) {
            this.b.a(true);
            return;
        }
        Intent intent = new Intent();
        intent.putExtra(FortumoActivity.RESULT_BILLINGSTATUS, iF);
        intent.putExtra(FortumoActivity.RESULT_MESSAGEID, this.a.b());
        intent.putExtra(FortumoActivity.RESULT_PRODUCT_NAME, this.a.d());
        intent.putExtra(FortumoActivity.RESULT_SKU, this.a.A());
        intent.putExtra(FortumoActivity.RESULT_SERVICE_ID, this.a.g());
        intent.putExtra(FortumoActivity.RESULT_USER_ID, this.a.i());
        intent.putExtra(FortumoActivity.RESULT_PAYMENT_CODE, this.a.n());
        if (this.b.d != null && iF == 2) {
            intent.putExtra(FortumoActivity.RESULT_PRICE_CURRENCY, this.a.r());
            intent.putExtra(FortumoActivity.RESULT_PRICE_AMOUNT, this.a.s());
            if (this.b.d.e()) {
                intent.putExtra(FortumoActivity.RESULT_CREDIT_NAME, this.a.p());
                intent.putExtra(FortumoActivity.RESULT_CREDIT_AMOUNT, this.a.q());
            }
        }
        this.b.setResult(-1, intent);
        String str = null;
        if (this.a.e() != 2) {
            switch (iF) {
                case 1:
                    this.b.showDialog(7);
                    break;
                case 2:
                    if (this.b.d == null) {
                        str = String.format(eq.a(this.b, "nonconsumable_already_purchased", new String[0]), new Object[0]);
                    } else {
                        String strE = TextUtils.isEmpty(this.b.d.a(this.b.m).e()) ? this.b.d.a(this.b.m).a() + " " + this.b.d.a(0).b() : this.b.d.a(this.b.m).e();
                        String stringExtra = this.b.getIntent().getStringExtra(FortumoActivity.EXTRA_DISPLAY_STRING);
                        if (this.b.d.e()) {
                            stringExtra = this.a.q() + " " + this.a.p();
                        }
                        str = !TextUtils.isEmpty(stringExtra) ? String.format(eq.a(this.b, "payment_success_product", strE, stringExtra), strE, stringExtra) : String.format(eq.a(this.b, "payment_success", new String[0]), strE);
                    }
                    break;
                case 3:
                    this.b.showDialog(8);
                    break;
            }
        } else {
            this.b.showDialog(0);
            str = iF == 2 ? String.format(eq.a(this.b, "getjar_success", new String[0]), this.a.q(), this.a.p()) : String.format(eq.a(this.b, "getjar_fail", new String[0]), this.a.q(), this.a.p());
        }
        if (str != null) {
            Toast.makeText(this.b, str, 1).show();
        }
        this.b.f();
        if (iF == 1 || iF == 3) {
            return;
        }
        this.b.finish();
    }
}
