package com.paypal.android.MEP;

import android.app.Activity;
import android.content.BroadcastReceiver;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Bundle;
import android.text.Editable;
import android.view.KeyEvent;
import android.view.animation.Animation;
import android.view.animation.ScaleAnimation;
import android.widget.EditText;
import com.dchoc.compat.Compat;
import com.paypal.android.MEP.a.d;
import com.paypal.android.MEP.a.e;
import com.paypal.android.MEP.a.f;
import com.paypal.android.MEP.a.g;
import com.paypal.android.MEP.a.h;
import com.paypal.android.b.j;
import com.paypal.android.b.l;
import java.util.Hashtable;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public final class PayPalActivity extends Activity implements Animation.AnimationListener {
    public static String AUTH_SUCCESS = null;
    public static String CREATE_PAYMENT_FAIL = null;
    public static String CREATE_PAYMENT_SUCCESS = null;
    public static final String EXTRA_CORRELATION_ID = "com.paypal.android.CORRELATION_ID";
    public static final String EXTRA_ERROR_ID = "com.paypal.android.ERROR_ID";
    public static final String EXTRA_ERROR_MESSAGE = "com.paypal.android.ERROR_MESSAGE";
    public static final String EXTRA_PAYMENT_ADJUSTER = "com.paypal.android.PAYMENT_ADJUSTER";
    public static final String EXTRA_PAYMENT_INFO = "com.paypal.android.PAYPAL_PAYMENT";
    public static final String EXTRA_PAYMENT_STATUS = "com.paypal.android.PAYMENT_STATUS";
    public static final String EXTRA_PAY_KEY = "com.paypal.android.PAY_KEY";
    public static final String EXTRA_PREAPPROVAL_INFO = "com.paypal.android.PAYPAL_PREAPPROVAL";
    public static final String EXTRA_RESULT_DELEGATE = "com.paypal.android.RESULT_DELEGATE";
    public static String FATAL_ERROR = null;
    public static String LOGIN_FAIL = null;
    public static String LOGIN_SUCCESS = null;
    public static final int RESULT_FAILURE = 2;
    public static final int VIEW_ABOUT = 2;
    public static final int VIEW_CREATE_PIN = 7;
    public static final int VIEW_FATAL_ERROR = 5;
    public static final int VIEW_INFO = 1;
    public static final int VIEW_LOGIN = 0;
    public static final int VIEW_NUM_VIEWS = 9;
    public static final int VIEW_PREAPPROVAL = 6;
    public static final int VIEW_REVIEW = 3;
    public static final int VIEW_SUCCESS = 4;
    public static final int VIEW_TEST = 8;
    public static PayPal _paypal;
    public static String _popIntent;
    public static String _pushIntent;
    public static String _replaceIntent;
    public static String _updateIntent;
    private PaymentAdjuster a;
    private PayPalResultDelegate b;
    private Vector<j> d;
    private Animation e;
    private static PayPalActivity c = null;
    public static com.paypal.android.a.b _networkHandler = null;
    private static String h = null;
    private Intent f = null;
    private boolean g = false;
    public boolean transactionSuccessful = false;
    private BroadcastReceiver i = new c(this);
    private BroadcastReceiver j = new b(this);

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(int i) {
        j eVar;
        if (i == 0) {
            com.paypal.android.a.b.e().a("mpl-login");
            eVar = new d(this);
        } else if (i == 1) {
            com.paypal.android.a.b.e().a("mpl-help-binding");
            eVar = new com.paypal.android.MEP.a.b(this);
        } else if (i == 2) {
            com.paypal.android.a.b.e().a("mpl-help");
            eVar = new f(this);
        } else if (i == 3) {
            eVar = new com.paypal.android.MEP.a.a(this);
        } else if (i == 4) {
            eVar = new h(this);
        } else if (i == 5) {
            eVar = new com.paypal.android.MEP.a.c(this, this.f);
        } else if (i == 6) {
            eVar = new g(this);
        } else {
            if (i != 7) {
                return false;
            }
            com.paypal.android.a.b.e().a("mpl-create-PIN");
            eVar = new e(this);
        }
        j jVarLastElement = this.d.size() > 0 ? this.d.lastElement() : null;
        setContentView(eVar);
        this.d.add(eVar);
        if (jVarLastElement != null) {
            jVarLastElement.a();
        }
        if (i == 0) {
            ScaleAnimation scaleAnimation = new ScaleAnimation(0.0f, 1.0f, 0.0f, 1.0f, 2, 0.5f, 2, 0.5f);
            scaleAnimation.setDuration(500L);
            scaleAnimation.setRepeatCount(0);
            scaleAnimation.setAnimationListener(this);
            eVar.setAnimation(scaleAnimation);
            if (h != null) {
                ((d) eVar).a(d.a.STATE_LOGGING_OUT);
                ((d) eVar).d(h);
                h = null;
            }
        }
        return true;
    }

    static /* synthetic */ boolean a(PayPalActivity payPalActivity) {
        j jVarLastElement = c.d.lastElement();
        if (payPalActivity.d.size() != 1) {
            payPalActivity.d.remove(jVarLastElement);
            j jVarLastElement2 = payPalActivity.d.lastElement();
            if (jVarLastElement2 != null) {
                payPalActivity.setContentView(jVarLastElement2);
            }
        }
        jVarLastElement.a();
        return true;
    }

    private void b() {
        String appID = PayPal.getInstance().getAppID();
        _pushIntent = appID + "PUSH_DIALOG_";
        _popIntent = appID + "POP_DIALOG";
        _replaceIntent = appID + "REPLACE_DIALOG_";
        _updateIntent = appID + "UPDATE_VIEW";
        LOGIN_SUCCESS = appID + "LOGIN_SUCCESS";
        LOGIN_FAIL = appID + "LOGIN_FAIL";
        AUTH_SUCCESS = appID + "AUTH_SUCCESS";
        CREATE_PAYMENT_SUCCESS = appID + "CREATE_PAYMENT_SUCCESS";
        CREATE_PAYMENT_FAIL = appID + "CREATE_PAYMENT_FAIL";
        FATAL_ERROR = appID + "FATAL_ERROR";
        IntentFilter intentFilter = new IntentFilter();
        intentFilter.addAction(_popIntent);
        for (int i = 0; i < 9; i++) {
            intentFilter.addAction(_pushIntent + i);
            intentFilter.addAction(_replaceIntent + i);
        }
        intentFilter.addAction(_updateIntent);
        Compat.registerReceiver(this, this.j, intentFilter);
        IntentFilter intentFilter2 = new IntentFilter();
        intentFilter2.addAction(LOGIN_SUCCESS);
        intentFilter2.addAction(LOGIN_FAIL);
        intentFilter2.addAction(CREATE_PAYMENT_SUCCESS);
        intentFilter2.addAction(CREATE_PAYMENT_FAIL);
        intentFilter2.addAction(FATAL_ERROR);
        Compat.registerReceiver(this, this.i, intentFilter2);
        com.paypal.android.a.b.c();
    }

    static /* synthetic */ boolean b(PayPalActivity payPalActivity, int i) {
        j jVarLastElement = payPalActivity.d.lastElement();
        if (!payPalActivity.a(i)) {
            return false;
        }
        payPalActivity.d.remove(jVarLastElement);
        return true;
    }

    private void c() {
        if (this.d == null || this.d.size() <= 0) {
            finish();
            c = null;
            return;
        }
        j jVarLastElement = this.d.lastElement();
        this.e = new ScaleAnimation(1.0f, 0.0f, 1.0f, 0.0f, 2, 0.5f, 2, 0.5f);
        this.e.setDuration(500L);
        this.e.setRepeatCount(0);
        this.e.setAnimationListener(this);
        jVarLastElement.setAnimation(this.e);
        runOnUiThread(new l(jVarLastElement, this.e));
    }

    public static PayPalActivity getInstance() {
        return c;
    }

    public final MEPAmounts AdjustAmounts(MEPAddress mEPAddress, String str, String str2, String str3, String str4) {
        if (this.a != null) {
            return this.a.adjustAmount(mEPAddress, str, str2, str3, str4);
        }
        return null;
    }

    public final Vector<MEPReceiverAmounts> adjustAmountsAdvanced(MEPAddress mEPAddress, String str, Vector<MEPReceiverAmounts> vector) {
        if (this.a != null) {
            return this.a.adjustAmountsAdvanced(mEPAddress, str, vector);
        }
        return null;
    }

    public final j getDialog() {
        return this.d.lastElement();
    }

    @Override // android.app.Activity
    public final void onActivityResult(int i, int i2, Intent intent) {
        if (i == 3) {
            setResult(i2, intent);
            c();
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationEnd(Animation animation) {
        if (animation == this.e) {
            c.finish();
            c = null;
        }
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationRepeat(Animation animation) {
    }

    @Override // android.view.animation.Animation.AnimationListener
    public final void onAnimationStart(Animation animation) {
    }

    @Override // android.app.Activity
    protected final void onCreate(Bundle bundle) {
        int i = 0;
        super.onCreate(bundle);
        this.g = false;
        Hashtable hashtable = (Hashtable) getLastNonConfigurationInstance();
        if (hashtable == null) {
            Intent intent = getIntent();
            if (!intent.hasExtra(EXTRA_PAYMENT_INFO) && !intent.hasExtra(EXTRA_PREAPPROVAL_INFO)) {
                throw new NullPointerException("PayPalPayment/Preapproval object does not exist in intent");
            }
            if (intent.hasExtra(EXTRA_PAYMENT_ADJUSTER)) {
                this.a = (PaymentAdjuster) intent.getSerializableExtra(EXTRA_PAYMENT_ADJUSTER);
            }
            if (intent.hasExtra(EXTRA_RESULT_DELEGATE)) {
                this.b = (PayPalResultDelegate) intent.getSerializableExtra(EXTRA_RESULT_DELEGATE);
            }
            b();
            PayPal payPal = PayPal.getInstance();
            if (payPal.getPayType() == 3) {
                PayPalPreapproval payPalPreapproval = (PayPalPreapproval) intent.getSerializableExtra(EXTRA_PREAPPROVAL_INFO);
                if (payPalPreapproval == null) {
                    paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), "-1", com.paypal.android.a.h.a("ANDROID_no_payment"), true, true);
                    return;
                }
                if (!payPalPreapproval.isValid() || payPal.getPreapprovalKey() == null || payPal.getPreapprovalKey().length() <= 0) {
                    paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), "-1", com.paypal.android.a.h.a("ANDROID_invalid_payment"), true, true);
                    return;
                } else if (!com.paypal.android.a.b.a()) {
                    paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), "-1", com.paypal.android.a.h.a("ANDROID_application_not_authorized"), true, true);
                    return;
                }
            } else {
                PayPalAdvancedPayment payPalAdvancedPayment = (PayPalAdvancedPayment) intent.getSerializableExtra(EXTRA_PAYMENT_INFO);
                if (payPalAdvancedPayment == null) {
                    paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), "-1", com.paypal.android.a.h.a("ANDROID_no_payment"), true, true);
                    return;
                } else if (!payPalAdvancedPayment.isValid()) {
                    paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), "-1", com.paypal.android.a.h.a("ANDROID_invalid_payment"), true, true);
                    return;
                } else if (!com.paypal.android.a.b.a()) {
                    paymentFailed((String) com.paypal.android.a.b.e().c("CorrelationId"), (String) com.paypal.android.a.b.e().c("PayKey"), "-1", com.paypal.android.a.h.a("ANDROID_application_not_authorized"), true, true);
                    return;
                }
            }
            c = this;
            if (this.d != null) {
                this.d.setSize(0);
            } else {
                this.d = new Vector<>(0);
            }
            d.AnonymousClass1.a(0);
            return;
        }
        _paypal = (PayPal) hashtable.get("PayPal");
        Vector vector = (Vector) hashtable.get("ViewStack");
        this.d = new Vector<>(0);
        _networkHandler = (com.paypal.android.a.b) hashtable.get("NetworkHandler");
        if (hashtable.get("ReviewViewInfo") != null) {
            com.paypal.android.MEP.a.a.a = (Hashtable) hashtable.get("ReviewViewInfo");
        }
        j eVar = null;
        b();
        while (true) {
            int i2 = i;
            j jVar = eVar;
            if (i2 >= vector.size()) {
                break;
            }
            int iIntValue = ((Integer) vector.elementAt(i2)).intValue();
            if (iIntValue == 0) {
                eVar = new d(this);
            } else if (iIntValue == 1) {
                eVar = new com.paypal.android.MEP.a.b(this);
            } else if (iIntValue == 2) {
                eVar = new f(this);
            } else if (iIntValue == 3) {
                eVar = new com.paypal.android.MEP.a.a(this);
            } else if (iIntValue == 4) {
                eVar = new h(this);
            } else if (iIntValue == 5) {
                eVar = new com.paypal.android.MEP.a.c(this);
            } else if (iIntValue == 6) {
                eVar = new g(this);
            } else {
                eVar = iIntValue == 7 ? new e(this) : jVar;
            }
            this.d.add(eVar);
            i = i2 + 1;
        }
        Editable editable = (Editable) hashtable.get("UserString");
        EditText editText = (EditText) findViewById(5004);
        if (editText != null && editable != null && editable.length() > 0) {
            editText.setText(editable);
        }
        Editable editable2 = (Editable) hashtable.get("PasswordString");
        EditText editText2 = (EditText) findViewById(5005);
        if (editText2 != null && editable2 != null && editable2.length() > 0) {
            editText2.setText(editable2);
        }
        setContentView(this.d.lastElement());
        this.d.lastElement();
        c = this;
    }

    @Override // android.app.Activity
    protected final void onDestroy() {
        super.onDestroy();
        try {
            unregisterReceiver(this.j);
            unregisterReceiver(this.i);
        } catch (Exception e) {
        }
    }

    @Override // android.app.Activity, android.view.KeyEvent.Callback
    public final boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (i != 4) {
            return super.onKeyDown(i, keyEvent);
        }
        if (this.d.lastElement() instanceof d) {
            if (((d) this.d.lastElement()).c() != d.a.STATE_LOGGING_IN) {
                new com.paypal.android.MEP.b.f(this).show();
            }
            return true;
        }
        if (this.d.lastElement() instanceof com.paypal.android.MEP.a.a) {
            if (((com.paypal.android.MEP.a.a) this.d.lastElement()).c() != com.paypal.android.MEP.a.a.EnumC0005a.STATE_SENDING_PAYMENT && ((com.paypal.android.MEP.a.a) this.d.lastElement()).c() != com.paypal.android.MEP.a.a.EnumC0005a.STATE_UPDATING) {
                new com.paypal.android.MEP.b.f(this).show();
            }
            return true;
        }
        if (this.d.lastElement() instanceof g) {
            if (((g) this.d.lastElement()).c() != g.a.STATE_CONFIRM_PREAPPROVAL) {
                new com.paypal.android.MEP.b.f(this).show();
            }
            return true;
        }
        if ((this.d.lastElement() instanceof f) || (this.d.lastElement() instanceof com.paypal.android.MEP.a.b)) {
            d.AnonymousClass1.a();
            return true;
        }
        if (!(this.d.lastElement() instanceof h) && !(this.d.lastElement() instanceof e)) {
            return super.onKeyDown(i, keyEvent);
        }
        if (!this.g) {
            this.g = true;
            paymentSucceeded((String) _networkHandler.c("PayKey"), (String) _networkHandler.c("PaymentExecStatus"), true);
        }
        return true;
    }

    @Override // android.app.Activity
    public final Object onRetainNonConfigurationInstance() {
        Editable text;
        Editable text2;
        int i;
        Hashtable hashtable = new Hashtable();
        hashtable.put("PayPal", _paypal);
        Vector vector = new Vector();
        for (int i2 = 0; i2 < this.d.size(); i2++) {
            j jVarElementAt = this.d.elementAt(i2);
            if (jVarElementAt instanceof d) {
                i = 0;
            } else if (jVarElementAt instanceof com.paypal.android.MEP.a.b) {
                i = 1;
            } else if (jVarElementAt instanceof f) {
                i = 2;
            } else if (jVarElementAt instanceof com.paypal.android.MEP.a.a) {
                i = 3;
            } else if (jVarElementAt instanceof h) {
                i = 4;
            } else if (jVarElementAt instanceof com.paypal.android.MEP.a.c) {
                i = 5;
            } else if (jVarElementAt instanceof g) {
                i = 6;
            } else {
                i = jVarElementAt instanceof e ? 7 : 0;
            }
            vector.add(new Integer(i));
        }
        hashtable.put("ViewStack", vector);
        hashtable.put("NetworkHandler", _networkHandler);
        if (com.paypal.android.MEP.a.a.a != null) {
            hashtable.put("ReviewViewInfo", com.paypal.android.MEP.a.a.a);
        }
        EditText editText = (EditText) findViewById(5004);
        if (editText != null && (text2 = editText.getText()) != null && text2.length() > 0) {
            hashtable.put("UserString", text2);
        }
        EditText editText2 = (EditText) findViewById(5005);
        if (editText2 != null && (text = editText2.getText()) != null && text.length() > 0) {
            hashtable.put("PasswordString", text);
        }
        return hashtable;
    }

    public final void paymentCanceled() {
        if (this.transactionSuccessful) {
            paymentSucceeded((String) com.paypal.android.a.b.e().c("PayKey"), (String) com.paypal.android.a.b.e().c("PaymentExecStatus"));
            return;
        }
        if (this.b != null) {
            this.b.onPaymentCanceled("OTHER");
        }
        Intent intent = new Intent();
        intent.putExtra(EXTRA_PAYMENT_STATUS, "OTHER");
        setResult(0, intent);
        c();
    }

    public final void paymentFailed(String str, String str2, String str3, String str4, boolean z, boolean z2) {
        if (this.transactionSuccessful) {
            paymentSucceeded((String) com.paypal.android.a.b.e().c("PayKey"), (String) com.paypal.android.a.b.e().c("PaymentExecStatus"));
            return;
        }
        if (this.b != null && z2) {
            this.b.onPaymentFailed("OTHER", str, str2, str3, str4);
        }
        if (z) {
            Intent intent = new Intent();
            intent.putExtra(EXTRA_CORRELATION_ID, str);
            intent.putExtra(EXTRA_PAY_KEY, str2);
            intent.putExtra(EXTRA_ERROR_ID, str3);
            intent.putExtra(EXTRA_ERROR_MESSAGE, str4);
            intent.putExtra(EXTRA_PAYMENT_STATUS, "OTHER");
            setResult(2, intent);
            c();
        }
    }

    public final void paymentSucceeded(String str, String str2) {
        Intent intent = new Intent();
        intent.putExtra(EXTRA_PAY_KEY, str);
        intent.putExtra(EXTRA_PAYMENT_STATUS, str2);
        setResult(-1, intent);
        c();
    }

    public final void paymentSucceeded(String str, String str2, boolean z) {
        if (this.b != null) {
            this.b.onPaymentSucceeded(str, str2);
        }
        if (z) {
            paymentSucceeded(str, str2);
        }
    }

    public final void setTransactionSuccessful(boolean z) {
        this.transactionSuccessful = z;
    }
}
