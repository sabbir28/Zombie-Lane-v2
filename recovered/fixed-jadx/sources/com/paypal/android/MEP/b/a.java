package com.paypal.android.MEP.b;

import android.R;
import android.content.Context;
import android.content.Intent;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.support.v4.view.ViewCompat;
import android.view.MotionEvent;
import android.view.View;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.facebook.AppEventsConstants;
import com.paypal.android.MEP.PayPal;
import com.paypal.android.MEP.PayPalActivity;
import com.paypal.android.a.a.g;
import com.paypal.android.a.h;
import com.paypal.android.a.o;
import com.paypal.android.b.k;
import java.math.BigDecimal;
import java.util.Hashtable;
import java.util.Vector;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k implements View.OnTouchListener, com.paypal.android.MEP.a.b {
    private static com.paypal.android.b.e l = null;
    private static boolean q = false;
    boolean e;
    Vector<Hashtable> f;
    private GradientDrawable g;
    private GradientDrawable h;
    private EnumC0006a i;
    private LinearLayout j;
    private LinearLayout k;
    private TextView m;
    private com.paypal.android.MEP.a.a n;
    private Vector<String> o;
    private Vector<String> p;
    private int r;
    private b s;
    private View.OnClickListener t;
    private String u;

    /* JADX INFO: renamed from: com.paypal.android.MEP.b.a$a, reason: collision with other inner class name */
    public enum EnumC0006a {
        PAYMENT_DETAILS_FUNDING,
        PAYMENT_DETAILS_FEES,
        PAYMENT_DETAILS_SHIPPING
    }

    public interface b {
        void a(a aVar, int i);
    }

    public a(Context context, EnumC0006a enumC0006a, com.paypal.android.MEP.a.a aVar) {
        super(context);
        this.k = null;
        this.m = null;
        this.n = null;
        this.o = new Vector<>(3);
        this.p = new Vector<>(3);
        this.e = false;
        this.f = null;
        this.r = 0;
        this.s = null;
        this.t = new d(this);
        this.u = null;
        setOnTouchListener(this);
        this.n = aVar;
        this.i = enumC0006a;
        setBackgroundColor(-16711681);
        a(new LinearLayout.LayoutParams(-1, -2), 0);
        a(new LinearLayout.LayoutParams(-1, -2), 1);
        this.g = com.paypal.android.a.d.a(-1, -1510918, -3154193);
        this.h = com.paypal.android.a.d.a(-1, -4336918, -3154193);
        setBackgroundDrawable(this.g);
        setGravity(16);
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-10066330, -3487030});
        gradientDrawable.setCornerRadii(new float[]{0.0f, 0.0f, 0.0f, 0.0f, 5.0f, 5.0f, 5.0f, 5.0f});
        gradientDrawable.setStroke(2, -10066330);
        c(gradientDrawable);
        a(com.paypal.android.a.e.a(111410, 464));
        b(com.paypal.android.a.e.a(118786, 430));
        this.a.setOrientation(1);
        LinearLayout linearLayoutA = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA.setOrientation(0);
        linearLayoutA.setGravity(16);
        TextView textViewA = o.a(o.a.HELVETICA_14_BOLD, context);
        textViewA.setText(this.i == EnumC0006a.PAYMENT_DETAILS_FUNDING ? h.a("ANDROID_funding") + ":" : this.i == EnumC0006a.PAYMENT_DETAILS_FEES ? h.a("ANDROID_fee") + ":" : PayPal.getInstance().getTextType() == 1 ? h.a("ANDROID_mailing_address") + ":" : h.a("ANDROID_ship_to") + ":");
        textViewA.setGravity(3);
        linearLayoutA.addView(textViewA);
        linearLayoutA.addView(this.c);
        this.c.setVisibility(0);
        this.a.addView(linearLayoutA);
        this.k = com.paypal.android.a.d.a(context, -1, -2);
        this.k.setOrientation(1);
        a(context, this.k);
        this.a.addView(this.k);
        this.j = com.paypal.android.a.d.a(context, -1, -2);
        this.j.setOrientation(0);
        this.j.setGravity(16);
        LinearLayout linearLayoutA2 = com.paypal.android.a.d.a(context, -1, -2);
        linearLayoutA2.setOrientation(1);
        linearLayoutA2.setGravity(1);
        this.m = o.a(o.a.HELVETICA_12_NORMAL, context);
        this.m.setLayoutParams(new LinearLayout.LayoutParams(-1, -1));
        this.m.setTextColor(-13408615);
        this.m.setText(h.a("ANDROID_getting_information"));
        this.m.setGravity(1);
        this.m.setSingleLine(false);
        linearLayoutA2.addView(this.m);
        if (this.i == EnumC0006a.PAYMENT_DETAILS_FUNDING) {
            if (l == null) {
                l = new com.paypal.android.b.e(context);
            } else {
                ((LinearLayout) l.getParent()).removeAllViews();
            }
            l.setGravity(1);
            this.j.addView(l);
            this.j.addView(linearLayoutA2);
            this.j.setVisibility(8);
        }
        this.a.addView(this.j);
        if (this.i == EnumC0006a.PAYMENT_DETAILS_FEES) {
            a(false);
        }
        q = false;
    }

    private Button a(Context context, String str, int i) {
        Button button = new Button(context);
        button.setText(str);
        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, com.paypal.android.a.d.b());
        layoutParams.setMargins(0, 3, 0, 2);
        button.setLayoutParams(layoutParams);
        button.setGravity(17);
        StateListDrawable stateListDrawable = new StateListDrawable();
        GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-328451, -4336918});
        GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-6702886, -11966331});
        GradientDrawable gradientDrawable3 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{-13605994, -16764058});
        GradientDrawable gradientDrawable4 = new GradientDrawable(GradientDrawable.Orientation.TOP_BOTTOM, new int[]{2140780762, 2135517317});
        gradientDrawable.setCornerRadius(5.0f);
        gradientDrawable.setStroke(1, -6307088);
        gradientDrawable2.setCornerRadius(5.0f);
        gradientDrawable2.setStroke(1, -10650469);
        gradientDrawable3.setCornerRadius(5.0f);
        gradientDrawable3.setStroke(1, -16764058);
        gradientDrawable4.setCornerRadius(5.0f);
        gradientDrawable4.setStroke(1, 2136833179);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, -16842919, -16842908}, gradientDrawable);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, -16842919, R.attr.state_focused}, gradientDrawable2);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, R.attr.state_pressed, -16842908}, gradientDrawable3);
        stateListDrawable.addState(new int[]{R.attr.state_enabled, R.attr.state_pressed, R.attr.state_focused}, gradientDrawable3);
        stateListDrawable.addState(new int[]{-16842910, -16842919, -16842908}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, -16842919, R.attr.state_focused}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, R.attr.state_pressed, -16842908}, gradientDrawable4);
        stateListDrawable.addState(new int[]{-16842910, R.attr.state_pressed, R.attr.state_focused}, gradientDrawable4);
        button.setBackgroundDrawable(stateListDrawable);
        button.setTextColor(ViewCompat.MEASURED_STATE_MASK);
        button.setFocusable(true);
        button.setOnClickListener(this.t);
        if (this.i == EnumC0006a.PAYMENT_DETAILS_FUNDING) {
            button.setId(2130706432 | i);
        } else if (this.i == EnumC0006a.PAYMENT_DETAILS_FEES) {
            button.setId(2113929216 | i);
        } else if (this.i == EnumC0006a.PAYMENT_DETAILS_SHIPPING) {
            button.setId(2097152000 | i);
        }
        return button;
    }

    private void a(Context context, LinearLayout linearLayout) {
        com.paypal.android.a.a.c cVar;
        boolean z;
        BigDecimal bigDecimalSubtract;
        BigDecimal bigDecimalSubtract2;
        Hashtable<String, Object> hashtableG = PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g();
        if (this.i != EnumC0006a.PAYMENT_DETAILS_FUNDING) {
            if (this.i == EnumC0006a.PAYMENT_DETAILS_FEES) {
                try {
                    int i = Integer.parseInt((String) hashtableG.get("FundingPlanId"));
                    Vector vector = (Vector) hashtableG.get("FundingPlans");
                    com.paypal.android.a.a.c cVar2 = (vector == null || vector.size() == 0) ? (com.paypal.android.a.a.c) hashtableG.get("DefaultFundingPlan") : (com.paypal.android.a.a.c) vector.elementAt(i);
                    if (cVar2 != null) {
                        com.paypal.android.a.a.a aVar = cVar2.b;
                        if (aVar != null) {
                            BigDecimal bigDecimalA = aVar.a();
                            String strB = aVar.b();
                            com.paypal.android.b.f fVar = new com.paypal.android.b.f(context, o.a.HELVETICA_14_NORMAL, o.a.HELVETICA_14_NORMAL);
                            if (bigDecimalA.compareTo(BigDecimal.ZERO) > 0) {
                                fVar.a(h.a("ANDROID_i_pay"));
                            } else {
                                fVar.a(h.a("ANDROID_free"));
                            }
                            fVar.b(h.a(bigDecimalA, strB));
                            linearLayout.addView(fVar);
                            if (bigDecimalA.compareTo(BigDecimal.ZERO) <= 0) {
                                a(false);
                            }
                        } else {
                            com.paypal.android.b.f fVar2 = new com.paypal.android.b.f(context, o.a.HELVETICA_14_NORMAL, o.a.HELVETICA_14_NORMAL);
                            fVar2.a(h.a("ANDROID_free"));
                            linearLayout.addView(fVar2);
                        }
                        a(false);
                        return;
                    }
                    return;
                } catch (Exception e) {
                    return;
                }
            }
            if (this.i == EnumC0006a.PAYMENT_DETAILS_SHIPPING) {
                Vector vector2 = (Vector) hashtableG.get("AvailableAddresses");
                String str = (String) hashtableG.get("ShippingAddressId");
                if (vector2 == null || vector2.size() <= 0) {
                    return;
                }
                com.paypal.android.a.a.h hVar = null;
                for (int i2 = 0; i2 < vector2.size(); i2++) {
                    hVar = (com.paypal.android.a.a.h) vector2.elementAt(i2);
                    if (hVar.h().equals(str)) {
                        break;
                    }
                }
                if (hVar != null) {
                    String strA = hVar.a();
                    String strD = hVar.d();
                    String strE = hVar.e();
                    String strB2 = hVar.b();
                    String strG = hVar.g();
                    String strF = hVar.f();
                    com.paypal.android.b.f fVar3 = new com.paypal.android.b.f(context, o.a.HELVETICA_14_NORMAL, o.a.HELVETICA_14_NORMAL);
                    StringBuffer stringBuffer = new StringBuffer();
                    if (strA != null && strA.length() > 0) {
                        stringBuffer.append(strA + "\n");
                    }
                    if (strD != null && strD.length() > 0) {
                        stringBuffer.append(strD);
                        if (strE != null && strE.length() > 0) {
                            stringBuffer.append(", ");
                        }
                    }
                    if (strE != null && strE.length() > 0) {
                        stringBuffer.append(strE);
                    }
                    if ((strD != null && strD.length() > 0) || (strE != null && strE.length() > 0)) {
                        stringBuffer.append("\n");
                    }
                    if (strB2 != null && strB2.length() > 0) {
                        stringBuffer.append(strB2);
                        if ((strG != null && strG.length() > 0) || (strF != null && strF.length() > 0)) {
                            stringBuffer.append(", ");
                        }
                    }
                    if (strG != null && strG.length() > 0) {
                        stringBuffer.append(strG);
                        if (strF != null && strF.length() > 0) {
                            stringBuffer.append(" ");
                        }
                    }
                    if (strF != null && strF.length() > 0) {
                        stringBuffer.append(strF);
                    }
                    fVar3.a(stringBuffer.toString());
                    a(vector2.size() > 1);
                    linearLayout.addView(fVar3);
                    return;
                }
                return;
            }
            return;
        }
        Vector vector3 = (Vector) hashtableG.get("FundingPlans");
        if (vector3 == null || vector3.size() == 0) {
            cVar = (com.paypal.android.a.a.c) hashtableG.get("DefaultFundingPlan");
        } else {
            com.paypal.android.a.a.c cVar3 = (com.paypal.android.a.a.c) vector3.elementAt(0);
            try {
                cVar = (com.paypal.android.a.a.c) vector3.elementAt(Integer.parseInt((String) hashtableG.get("FundingPlanId")));
            } catch (Exception e2) {
                cVar = cVar3;
            }
        }
        int i3 = 0;
        while (true) {
            int i4 = i3;
            if (i4 >= cVar.d.size()) {
                break;
            }
            com.paypal.android.a.a.k kVar = cVar.d.get(i4);
            String strB3 = kVar.a.b();
            BigDecimal bigDecimalA2 = kVar.a.a();
            String strC = kVar.b.c();
            String strB4 = kVar.b.b();
            if (strB4 == null) {
                strB4 = "";
            }
            com.paypal.android.b.f fVar4 = new com.paypal.android.b.f(context, o.a.HELVETICA_14_NORMAL, o.a.HELVETICA_14_NORMAL);
            boolean z2 = !PayPal.getInstance().getLanguage().contains("fr_");
            if (strC.indexOf("BALANCE") != -1) {
                if (z2) {
                    fVar4.a(kVar.b.a() + " (" + strB3 + "):");
                } else {
                    fVar4.a(kVar.b.a() + " (" + strB3 + ") :");
                }
            } else if (strC.equals("BANK_DELAYED")) {
                if (strB4 == null || strB4.length() <= 0) {
                    if (z2) {
                        fVar4.a(kVar.b.a() + " (" + h.a("ANDROID_echeck") + "):");
                    } else {
                        fVar4.a(kVar.b.a() + " (" + h.a("ANDROID_echeck") + ") :");
                    }
                } else if (z2) {
                    fVar4.a(kVar.b.a() + " x" + strB4 + " (" + h.a("ANDROID_echeck") + "):");
                } else {
                    fVar4.a(kVar.b.a() + " x" + strB4 + " (" + h.a("ANDROID_echeck") + ") :");
                }
            } else if (strC.equals("BANK_INSTANT")) {
                if (strB4 == null || strB4.length() <= 0) {
                    fVar4.a(kVar.b.a() + ":");
                } else {
                    fVar4.a(kVar.b.a() + " x" + strB4 + ":");
                }
            } else if (!strC.equals("CREDITCARD") && !strC.equals("DEBITCARD")) {
                fVar4.a(kVar.b.a());
            } else if (strB4 == null || strB4.length() <= 0) {
                fVar4.a(kVar.b.a() + ":");
            } else {
                fVar4.a(kVar.b.a() + " x" + strB4 + ":");
            }
            fVar4.b(h.a(bigDecimalA2, strB3));
            linearLayout.addView(fVar4);
            if (strC.equals("BANK_DELAYED")) {
                TextView textViewA = o.a(o.a.HELVETICA_12_NORMAL, context);
                textViewA.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 0.5f));
                textViewA.setPadding(2, 2, 2, 2);
                textViewA.setBackgroundColor(0);
                textViewA.setText(h.a("ANDROID_echeck_note"));
                linearLayout.addView(textViewA);
            }
            BigDecimal bigDecimal = new BigDecimal(AppEventsConstants.EVENT_PARAM_VALUE_NO);
            if (cVar.b != null && cVar.b.a() != null) {
                bigDecimal = cVar.b.a();
            }
            BigDecimal total = PayPal.getInstance().getPayment().getTotal();
            if (strB3.equals(PayPal.getInstance().getPayment().getCurrencyType())) {
                z = bigDecimalA2.compareTo(total.add(bigDecimal)) > 0;
            } else {
                BigDecimal bigDecimalSubtract3 = cVar.a.a().subtract(cVar.c.b.a());
                BigDecimal bigDecimalA3 = cVar.c.a.a();
                int i5 = 0;
                while (i5 < cVar.d.size()) {
                    com.paypal.android.a.a.k kVarElementAt = cVar.d.elementAt(i5);
                    if (cVar.a.b().equals(kVarElementAt.a.b())) {
                        BigDecimal bigDecimal2 = bigDecimalA3;
                        bigDecimalSubtract2 = bigDecimalSubtract3.subtract(kVarElementAt.a.a());
                        bigDecimalSubtract = bigDecimal2;
                    } else {
                        bigDecimalSubtract = bigDecimalA3.subtract(kVarElementAt.a.a());
                        bigDecimalSubtract2 = bigDecimalSubtract3;
                    }
                    i5++;
                    bigDecimalSubtract3 = bigDecimalSubtract2;
                    bigDecimalA3 = bigDecimalSubtract;
                }
                z = (bigDecimalSubtract3.compareTo(BigDecimal.ZERO) == 0 && bigDecimalA3.compareTo(BigDecimal.ZERO) == 0) ? false : true;
            }
            if (z) {
                TextView textViewA2 = o.a(o.a.HELVETICA_12_NORMAL, context);
                textViewA2.setLayoutParams(new LinearLayout.LayoutParams(-1, -2, 0.5f));
                textViewA2.setPadding(2, 2, 2, 2);
                textViewA2.setBackgroundColor(0);
                textViewA2.setText(h.a("ANDROID_negative_balance"));
                linearLayout.addView(textViewA2);
            }
            i3 = i4 + 1;
        }
        com.paypal.android.a.a.f fVar5 = cVar.c;
        if (fVar5 != null) {
            float f = Float.parseFloat(fVar5.a());
            com.paypal.android.b.f fVar6 = new com.paypal.android.b.f(context, o.a.HELVETICA_12_NORMAL, o.a.HELVETICA_12_NORMAL);
            fVar6.a("1 " + fVar5.a.b() + " = " + f + " " + fVar5.b.b());
            fVar6.b("");
            linearLayout.addView(fVar6);
        }
        boolean z3 = true;
        if (vector3 != null && vector3.size() > 0) {
            z3 = vector3.size() > 1;
        }
        if (cVar.d.elementAt(0).b.c().equals("BALANCE") && cVar.d.size() == 1) {
            z3 = false;
        }
        a(z3);
    }

    private void c(boolean z) {
        if (z) {
            this.k.setVisibility(8);
            this.j.setVisibility(0);
            l.a();
        } else {
            l.b();
            this.j.setVisibility(8);
            this.k.setVisibility(0);
        }
    }

    private void e() {
        this.f = new Vector<>();
        Vector vector = (Vector) (PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g()).get("FundingPlans");
        for (int i = 0; i < vector.size(); i++) {
            com.paypal.android.a.a.c cVar = (com.paypal.android.a.a.c) vector.get(i);
            com.paypal.android.a.a.k kVar = cVar.d.get(0);
            g gVar = kVar.b;
            String strC = gVar.c();
            String strA = gVar.a();
            String str = strC.equals("BALANCE") ? strA + "(" + kVar.a.b() + ")" : ((strC.equals("BANK_DELAYED") || strC.equals("BANK_INSTANT") || strC.equals("CREDITCARD") || strC.equals("DEBITCARD")) && gVar.b() != null && gVar.b().length() > 0) ? strA + " x" + gVar.b() : strA;
            if (strC.equals("BANK_DELAYED")) {
                str = str + " (" + h.a("ANDROID_echeck") + ")";
            }
            Hashtable hashtable = new Hashtable();
            hashtable.put("label", str);
            hashtable.put("plan", cVar);
            this.f.add(hashtable);
        }
        com.paypal.android.MEP.a.d.AnonymousClass1.b();
    }

    @Override // com.paypal.android.b.c, com.paypal.android.b.g
    public final void a(int i) {
        int id;
        this.r = i;
        if (i != 1) {
            d();
            this.f = null;
            super.a(i);
            return;
        }
        switch (this.i) {
            case PAYMENT_DETAILS_FUNDING:
                Vector vector = (Vector) (PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g()).get("FundingPlans");
                if (vector == null || vector.size() == 0) {
                    c(true);
                    com.paypal.android.a.b.e().a("delegate", this);
                    com.paypal.android.a.b.e().a(5);
                } else {
                    e();
                    super.a(i);
                }
                break;
            case PAYMENT_DETAILS_FEES:
                d();
                String str = (String) ((Hashtable) ((Vector) com.paypal.android.a.b.e().g().get("PricingDetails")).get(0)).get("FeeBearer");
                TextView textViewA = o.a(o.a.HELVETICA_14_NORMAL, getContext());
                textViewA.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
                textViewA.setBackgroundColor(0);
                textViewA.setText(h.a("ANDROID_choose_who_pays_the_fee") + ":");
                textViewA.setTextColor(-1);
                a(textViewA);
                if (str.compareTo("ApplyFeeToReceiver") == 0) {
                    Button buttonA = a(getContext(), h.a("ANDROID_i_pay"), 0);
                    id = buttonA.getId();
                    a(buttonA);
                    buttonA.setNextFocusUpId(getId());
                } else {
                    Button buttonA2 = a(getContext(), h.a("NDROID_recipient_pays"), 1);
                    id = buttonA2.getId();
                    a(buttonA2);
                    buttonA2.setNextFocusUpId(getId());
                }
                setNextFocusDownId(id);
                if (this.s != null) {
                    this.s.a(this, id);
                }
                super.a(i);
                break;
            case PAYMENT_DETAILS_SHIPPING:
                if (PayPal.getInstance().getServer() != 2) {
                    if (((Vector) PayPalActivity._networkHandler.g().get("AvailableAddresses")) == null) {
                        this.f = null;
                    } else {
                        this.f = new Vector<>();
                    }
                } else if (((Vector) com.paypal.android.MEP.a.a.a.get("AvailableAddresses")) == null) {
                    this.f = null;
                } else {
                    this.f = new Vector<>();
                }
                com.paypal.android.MEP.a.d.AnonymousClass1.b();
                super.a(i);
                break;
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(int i, Object obj) {
        q = false;
        try {
            switch (i) {
                case 3:
                    com.paypal.android.a.b.e().a(6);
                    break;
                case 5:
                    e();
                    if (((Vector) com.paypal.android.a.b.e().c("FundingPlans")).size() == 1) {
                        a(false);
                        PayPalActivity.getInstance().sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                    }
                    break;
                case 6:
                    if (PayPal.getInstance().getServer() != 2) {
                        com.paypal.android.MEP.a.a.a = com.paypal.android.a.b.e().g();
                    }
                    PayPalActivity.getInstance().sendBroadcast(new Intent(PayPalActivity.CREATE_PAYMENT_SUCCESS));
                    break;
            }
        } catch (Throwable th) {
        }
    }

    public final void a(b bVar) {
        this.s = bVar;
    }

    @Override // com.paypal.android.MEP.a.b
    public final void a(String str, Object obj) {
    }

    public final EnumC0006a b() {
        return this.i;
    }

    @Override // com.paypal.android.b.g
    public final void b(boolean z) {
        if (z) {
            setBackgroundDrawable(this.h);
        } else {
            setBackgroundDrawable(this.g);
        }
    }

    @Override // com.paypal.android.b.k
    public final void c() {
        boolean z;
        int i = 0;
        if (this.u != null) {
            this.n.d(this.u);
            this.u = null;
            c(false);
        }
        if (this.f != null) {
            c(false);
            super.a(1);
            d();
            switch (this.i) {
                case PAYMENT_DETAILS_FUNDING:
                    TextView textViewA = o.a(o.a.HELVETICA_14_NORMAL, getContext());
                    textViewA.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
                    textViewA.setBackgroundColor(0);
                    textViewA.setText(h.a("ANDROID_change_funding") + ":");
                    textViewA.setTextColor(-1);
                    if (this.f.size() > 0) {
                        a(textViewA);
                    }
                    int i2 = 0;
                    int i3 = 0;
                    boolean z2 = false;
                    int i4 = 0;
                    while (i2 < this.f.size()) {
                        try {
                            Hashtable hashtable = this.f.get(i2);
                            com.paypal.android.a.a.c cVar = (com.paypal.android.a.a.c) hashtable.get("plan");
                            if (!((String) (PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g()).get("FundingPlanId")).equals(cVar.a())) {
                                Button buttonA = a(getContext(), (String) hashtable.get("label"), i4);
                                int id = buttonA.getId();
                                this.p.add(cVar.a());
                                a(buttonA);
                                if (!z2) {
                                    setNextFocusDownId(id);
                                    z2 = true;
                                }
                                i4++;
                                i3 = id;
                            }
                        } catch (Throwable th) {
                        }
                        i2++;
                        z2 = z2;
                        i4 = i4;
                        i3 = i3;
                    }
                    if (i3 != 0 && this.s != null) {
                        this.s.a(this, i3);
                    }
                    if (i4 == 0) {
                        textViewA.setText(" ");
                    }
                    break;
                case PAYMENT_DETAILS_SHIPPING:
                    Hashtable<String, Object> hashtableG = PayPal.getInstance().getServer() == 2 ? com.paypal.android.MEP.a.a.a : com.paypal.android.a.b.e().g();
                    Vector vector = (Vector) hashtableG.get("AvailableAddresses");
                    String str = (String) hashtableG.get("ShippingAddressId");
                    if (vector != null && vector.size() > 1) {
                        TextView textViewA2 = o.a(o.a.HELVETICA_14_NORMAL, getContext());
                        textViewA2.setLayoutParams(new LinearLayout.LayoutParams(-2, -2));
                        textViewA2.setBackgroundColor(0);
                        if (PayPal.getInstance().getTextType() == 1) {
                            textViewA2.setText(h.a("ANDROID_change_mailing_address_to") + ":");
                        } else {
                            textViewA2.setText(h.a("ANDROID_change_shipping_to") + ":");
                        }
                        textViewA2.setTextColor(-1);
                        a(textViewA2);
                        this.o.removeAllElements();
                        int i5 = 0;
                        boolean z3 = false;
                        while (true) {
                            int i6 = i;
                            if (i5 >= vector.size()) {
                                if (this.f.size() == 0) {
                                    View view = new View(getContext());
                                    view.setMinimumWidth(10);
                                    view.setMinimumHeight(10);
                                    a(view);
                                }
                                if (i6 == 0) {
                                    textViewA2.setText(" ");
                                }
                            } else {
                                com.paypal.android.a.a.h hVar = (com.paypal.android.a.a.h) vector.elementAt(i5);
                                try {
                                    String strD = hVar.d();
                                    String strE = hVar.e();
                                    String strB = hVar.b();
                                    String strG = hVar.g();
                                    String strF = hVar.f();
                                    String str2 = strD + (strD.length() > 0 ? "\n" : "");
                                    if (strE != null) {
                                        str2 = str2 + strE + (strE.length() > 0 ? "\n" : "");
                                    }
                                    String str3 = str2 + strB;
                                    if (strG != null) {
                                        str3 = str3 + ", " + strG;
                                    }
                                    if (strF != null) {
                                        str3 = str3 + " " + strF;
                                    }
                                    if (str == null || !str.equals(hVar.h())) {
                                        Button buttonA2 = a(getContext(), str3, i6);
                                        int id2 = buttonA2.getId();
                                        this.o.add(hVar.h());
                                        a(buttonA2);
                                        if (z3) {
                                            z = z3;
                                        } else {
                                            setNextFocusDownId(id2);
                                            z = true;
                                        }
                                        boolean z4 = z;
                                        i = i6 + 1;
                                        z3 = z4;
                                    } else {
                                        i = i6;
                                    }
                                } catch (Throwable th2) {
                                    i = i6;
                                }
                                i5++;
                            }
                            break;
                        }
                    }
                    break;
            }
        }
    }

    @Override // com.paypal.android.MEP.a.b
    public final void d(String str) {
        this.u = str;
        q = false;
        com.paypal.android.MEP.a.d.AnonymousClass1.b();
    }

    @Override // com.paypal.android.MEP.a.b
    public final void l() {
        switch (this.i) {
            case PAYMENT_DETAILS_FEES:
                if (this.e) {
                    this.e = false;
                    com.paypal.android.a.b.e().a("delegate", this);
                }
                break;
            case PAYMENT_DETAILS_SHIPPING:
                com.paypal.android.a.b.e().a("delegate", this);
                if (!this.e) {
                    com.paypal.android.a.b.e().a(7);
                } else {
                    this.e = false;
                }
                break;
        }
    }

    @Override // com.paypal.android.b.c, android.view.View.OnClickListener
    public final void onClick(View view) {
        if (this.r == 0) {
            this.n.d();
        }
        super.onClick(view);
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        switch (motionEvent.getAction()) {
            case 0:
                if (isClickable()) {
                    setBackgroundDrawable(this.h);
                }
                break;
            default:
                setBackgroundDrawable(this.g);
                break;
        }
        return false;
    }
}
