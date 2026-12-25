package com.fortumo.android;

import android.content.Context;
import android.os.Bundle;
import android.telephony.SmsManager;
import android.text.TextUtils;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.idead.servlets.Servlets;
import com.facebook.internal.NativeProtocol;
import org.xmlpull.v1.XmlPullParser;

/* JADX INFO: loaded from: classes.dex */
public final class bz implements bx {
    private final String a;
    private final String b;
    private final String c;

    public bz() {
    }

    public static bx a(Context context, cy cyVar, Bundle bundle) {
        String string = bundle.getString("com.fortumo.android.bundle.TYPE");
        if ("http_request".equalsIgnoreCase(string)) {
            return new ca(context, bundle);
        }
        if ("payment".equalsIgnoreCase(string)) {
            return new cc(bundle);
        }
        if ("trigger".equalsIgnoreCase(string)) {
            return new cd(context, cyVar, bundle);
        }
        if ("mo".equalsIgnoreCase(string)) {
            return new bz(bundle);
        }
        if ("ui_prompt".equalsIgnoreCase(string)) {
            return new ce(bundle);
        }
        if ("ui_dialog".equalsIgnoreCase(string)) {
            return new by(bundle);
        }
        throw new IllegalArgumentException("xpp contains an unknown action");
    }

    private bz(String str, String str2, String str3) {
        this.a = str;
        this.b = str2;
        this.c = str3;
    }

    private bz(Bundle bundle) {
        this(bundle.getString("com.fortumo.android.bundle.NAME"), bundle.getString("com.fortumo.android.bundle.SHORTCODE"), bundle.getString("com.fortumo.android.bundle.CONTENT"));
    }

    public static bx a(Context context, XmlPullParser xmlPullParser) {
        int i;
        String attributeValue = xmlPullParser.getAttributeValue(null, "type");
        if ("http_request".equalsIgnoreCase(attributeValue)) {
            String attributeValue2 = xmlPullParser.getAttributeValue(null, NativeProtocol.IMAGE_URL_KEY);
            String attributeValue3 = xmlPullParser.getAttributeValue(null, "method");
            String attributeValue4 = xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME);
            String attributeValue5 = xmlPullParser.getAttributeValue(null, "response");
            return new ca(context, attributeValue2, attributeValue3, attributeValue4, ("DCB_XML".equalsIgnoreCase(attributeValue5) || !"UNKNOWN".equalsIgnoreCase(attributeValue5)) ? 1 : 0);
        }
        if ("payment".equalsIgnoreCase(attributeValue)) {
            return new cc(xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME), xmlPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_STATUS));
        }
        if ("mo".equalsIgnoreCase(attributeValue)) {
            return new bz(xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME), xmlPullParser.getAttributeValue(null, "shortcode"), xmlPullParser.getAttributeValue(null, "content"));
        }
        if ("ui_prompt".equalsIgnoreCase(attributeValue)) {
            String attributeValue6 = xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME);
            String attributeValue7 = xmlPullParser.getAttributeValue(null, "param");
            String attributeValue8 = xmlPullParser.getAttributeValue(null, "pattern");
            String attributeValue9 = xmlPullParser.getAttributeValue(null, "label");
            String attributeValue10 = xmlPullParser.getAttributeValue(null, "error_label");
            String attributeValue11 = xmlPullParser.getAttributeValue(null, "display_error");
            String attributeValue12 = xmlPullParser.getAttributeValue(null, "remember");
            boolean z = !TextUtils.isEmpty(attributeValue12) ? Boolean.getBoolean(attributeValue12) : true;
            String attributeValue13 = xmlPullParser.getAttributeValue(null, "input_type");
            if (TextUtils.isEmpty(attributeValue13)) {
                i = 1;
            } else {
                try {
                    i = Integer.parseInt(attributeValue13);
                } catch (NumberFormatException e) {
                    String str = "invalid inputType:" + attributeValue13;
                    i = 1;
                }
            }
            return new ce(attributeValue6, attributeValue7, attributeValue8, attributeValue9, attributeValue10, attributeValue11, z, i);
        }
        if ("ui_dialog".equalsIgnoreCase(attributeValue)) {
            try {
                return new by(xmlPullParser);
            } catch (Exception e2) {
                eo.a(e2);
                return null;
            }
        }
        throw new IllegalArgumentException("xpp contains an unknown action " + attributeValue);
    }

    @Override // com.fortumo.android.bx
    public final void a(cy cyVar, df dfVar, dm dmVar) {
        String str = "Sending message to number: " + this.b + " with content: " + this.c;
        SmsManager.getDefault().sendTextMessage(this.b, null, this.c, null, null);
    }

    @Override // com.fortumo.android.bx
    public final void a(cb cbVar) {
    }

    @Override // com.fortumo.android.bx
    public final String b() {
        return this.a;
    }

    @Override // com.fortumo.android.bx
    public final Bundle a() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.bundle.NAME", this.a);
        bundle.putString("com.fortumo.android.bundle.SHORTCODE", this.b);
        bundle.putString("com.fortumo.android.bundle.CONTENT", this.c);
        bundle.putString("com.fortumo.android.bundle.TYPE", "mo");
        return bundle;
    }

    public static cd a(XmlPullParser xmlPullParser) {
        return new cd(xmlPullParser.getAttributeValue(null, "type"), xmlPullParser.getAttributeValue(null, "pattern"));
    }
}
