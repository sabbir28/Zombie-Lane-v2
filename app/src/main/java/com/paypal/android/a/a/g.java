package com.paypal.android.a.a;

import com.paypal.android.a.m;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

/* JADX INFO: loaded from: classes.dex */
public final class g {
    private String a;
    private String b;

    public static g a(Element element) {
        if (element == null) {
            return null;
        }
        g gVar = new g();
        NodeList elementsByTagName = element.getElementsByTagName("type");
        if (elementsByTagName.getLength() != 1) {
            return null;
        }
        gVar.b = m.a(((Element) elementsByTagName.item(0)).getChildNodes());
        NodeList elementsByTagName2 = element.getElementsByTagName("lastFourOfAccountNumber");
        if (elementsByTagName2.getLength() == 1) {
            gVar.a = m.a(((Element) elementsByTagName2.item(0)).getChildNodes());
        }
        NodeList elementsByTagName3 = element.getElementsByTagName("displayName");
        if (elementsByTagName3.getLength() == 1) {
            m.a(((Element) elementsByTagName3.item(0)).getChildNodes());
        }
        return gVar;
    }

    public final String a() {
        if (this.b == null) {
            return "";
        }
        if (this.b.equals("BALANCE")) {
            return com.paypal.android.a.h.a("ANDROID_balance");
        }
        if (this.b.equals("BANK_DELAYED") || this.b.equals("BANK_INSTANT")) {
            return com.paypal.android.a.h.a("ANDROID_bank");
        }
        return (this.b.equals("CREDITCARD") || this.b.equals("DEBITCARD")) ? com.paypal.android.a.h.a("ANDROID_card") : this.b;
    }

    public final void a(String str) {
        this.a = str;
    }

    public final String b() {
        return this.a;
    }

    public final void b(String str) {
        this.b = str;
    }

    public final String c() {
        return this.b;
    }
}
