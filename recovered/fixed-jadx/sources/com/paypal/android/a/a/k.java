package com.paypal.android.a.a;

import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

/* JADX INFO: loaded from: classes.dex */
public final class k {
    public a a = null;
    public g b = null;

    public static k a(Element element) {
        g gVarA;
        if (element == null) {
            return null;
        }
        k kVar = new k();
        kVar.a = null;
        kVar.b = null;
        NodeList childNodes = element.getChildNodes();
        int length = childNodes.getLength();
        for (int i = 0; i < length; i++) {
            Element element2 = (Element) childNodes.item(i);
            String tagName = element2.getTagName();
            if (tagName.equals("charge")) {
                a aVarA = a.a(element2);
                if (aVarA != null) {
                    kVar.a = aVarA;
                }
            } else if (tagName.equals("fundingSource") && (gVarA = g.a(element2)) != null) {
                kVar.b = gVarA;
            }
        }
        if (kVar.a == null || kVar.b == null) {
            return null;
        }
        return kVar;
    }
}
