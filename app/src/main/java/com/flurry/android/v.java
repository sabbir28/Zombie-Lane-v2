package com.flurry.android;

import com.dchoc.idead.servlets.ServletRequest;
import com.tapjoy.TapjoyConstants;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class v {
    private static String a = "FlurryAgent";
    private bo b;

    v(bo boVar) {
        this.b = boVar;
    }

    private static boolean a(String str, String str2) {
        return str2.equals("%{" + str + "}");
    }

    final String a(bl blVar, AdUnit adUnit, String str, String str2) {
        String str3;
        if (a("fids", str2)) {
            String str4 = "0:" + this.b.e();
            bm.a(a, "Replacing param fids with: " + str4);
            return str.replace(str2, ac.b(str4));
        }
        if (a("sid", str2)) {
            String strValueOf = String.valueOf(this.b.b());
            bm.a(a, "Replacing param sid with: " + strValueOf);
            return str.replace(str2, ac.b(strValueOf));
        }
        if (a("lid", str2)) {
            String strValueOf2 = String.valueOf(blVar.a());
            bm.a(a, "Replacing param lid with: " + strValueOf2);
            return str.replace(str2, ac.b(strValueOf2));
        }
        if (a(TapjoyConstants.TJC_GUID, str2)) {
            String strB = blVar.b();
            bm.a(a, "Replacing param guid with: " + strB);
            return str.replace(str2, ac.b(strB));
        }
        if (a("ats", str2)) {
            String strValueOf3 = String.valueOf(System.currentTimeMillis());
            bm.a(a, "Replacing param ats with: " + strValueOf3);
            return str.replace(str2, ac.b(strValueOf3));
        }
        if (a("apik", str2)) {
            String strC = this.b.c();
            bm.a(a, "Replacing param apik with: " + strC);
            return str.replace(str2, ac.b(strC));
        }
        if (a("hid", str2)) {
            String string = adUnit.a().toString();
            bm.a(a, "Replacing param hid with: " + string);
            return str.replace(str2, ac.b(string));
        }
        if (a("eso", str2)) {
            String string2 = Long.toString(System.currentTimeMillis() - this.b.b());
            bm.a(a, "Replacing param eso with: " + string2);
            return str.replace(str2, ac.b(string2));
        }
        if (a("uc", str2)) {
            String str5 = "";
            Iterator<Map.Entry<String, String>> it = this.b.i().entrySet().iterator();
            while (true) {
                str3 = str5;
                if (!it.hasNext()) {
                    break;
                }
                Map.Entry<String, String> next = it.next();
                str5 = str3 + "c_" + ac.b(next.getKey()) + ServletRequest.VALUE_SEPARATOR + ac.b(next.getValue()) + ServletRequest.PARAMS_SEPARATOR;
            }
            bm.a(a, "Replacing param uc with: " + str3);
            String strReplace = str.replace(str2, str3);
            if (str3.equals("") && strReplace.length() > 0) {
                return strReplace.substring(0, strReplace.length() - 1);
            }
            return strReplace;
        }
        bm.a(a, "Unknown param: " + str2);
        return str.replace(str2, "");
    }
}
