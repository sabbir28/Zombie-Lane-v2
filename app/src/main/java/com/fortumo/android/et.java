package com.fortumo.android;

import android.content.Context;
import android.text.TextUtils;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.idead.servlets.Servlets;
import com.facebook.internal.NativeProtocol;
import com.facebook.internal.ServerProtocol;
import java.io.IOException;
import java.io.InputStream;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class et {
    private static final String[] a = {"6.0", "7.0"};
    private cy b;
    private Context c;
    private String d;

    public et(Context context, String str, String str2) {
        this.b = new cy(str, str2);
        this.c = context;
    }

    public final cy a(InputStream inputStream) throws IOException {
        boolean z;
        try {
            XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
            xmlPullParserNewPullParser.setInput(inputStream, null);
            for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                if (xmlPullParserNewPullParser.getEventType() == 2) {
                    if (xmlPullParserNewPullParser.getName().equalsIgnoreCase("mobile_inapp_response")) {
                        String attributeValue = xmlPullParserNewPullParser.getAttributeValue(null, ServerProtocol.FALLBACK_DIALOG_PARAM_VERSION);
                        String[] strArr = a;
                        int length = strArr.length;
                        int i = 0;
                        while (true) {
                            if (i >= length) {
                                z = false;
                                break;
                            }
                            if (strArr[i].equalsIgnoreCase(attributeValue)) {
                                z = true;
                                break;
                            }
                            i++;
                        }
                        if (!z) {
                            throw new ed(true, -6, "small XML has version=" + attributeValue + ", supported=" + TextUtils.join(Servlets.VALUE_SEPARATOR, a));
                        }
                        for (int next = xmlPullParserNewPullParser.next(); next != 1 && next != 3; next = xmlPullParserNewPullParser.next()) {
                            if (xmlPullParserNewPullParser.getEventType() == 2) {
                                if (xmlPullParserNewPullParser.getName().equalsIgnoreCase(GetAccountInformation.ELEMENT_STATUS)) {
                                    Integer numValueOf = Integer.valueOf(Integer.parseInt(xmlPullParserNewPullParser.getAttributeValue(null, "code")));
                                    if (numValueOf.intValue() != 0) {
                                        throw new ed(true, numValueOf.intValue(), xmlPullParserNewPullParser.getAttributeValue(null, "message"));
                                    }
                                    b(xmlPullParserNewPullParser);
                                } else if (xmlPullParserNewPullParser.getName().equalsIgnoreCase("service")) {
                                    a(xmlPullParserNewPullParser);
                                } else {
                                    a(xmlPullParserNewPullParser, "readMobileInappResponse");
                                }
                            }
                        }
                    } else {
                        a(xmlPullParserNewPullParser, "readDocument");
                    }
                }
            }
            if (!TextUtils.isEmpty(this.d) && this.b.j() == 0) {
                eo.b("Product with SKU = " + this.d + " isn't found.");
            }
            this.b.a();
            return this.b;
        } catch (Exception e) {
            e.printStackTrace();
            if (e instanceof IOException) {
                throw ((IOException) e);
            }
            throw new ed(false, -5, "reason: " + e.getMessage());
        }
    }

    private void a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        if (!this.b.b().equals(xmlPullParser.getAttributeValue(null, "id"))) {
            throw new ed(true, -3, "Service ID does not match the one received from server. discarding.");
        }
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            if (xmlPullParser.getEventType() == 2) {
                if (xmlPullParser.getName().equalsIgnoreCase("country")) {
                    this.b.a(Boolean.parseBoolean(xmlPullParser.getAttributeValue(null, "virtual_credit_sales")));
                    this.b.m(xmlPullParser.getAttributeValue(null, "virtual_credit_name"));
                    this.b.h(xmlPullParser.getAttributeValue(null, "vat"));
                    this.b.a(dn.a(xmlPullParser, "timeout"));
                    b(xmlPullParser);
                } else if (xmlPullParser.getName().equalsIgnoreCase("prices")) {
                    int next2 = xmlPullParser.next();
                    while (next2 != 1 && next2 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("price")) {
                                Cdo cdo = new Cdo();
                                cdo.a(xmlPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_AMOUNT));
                                cdo.b(xmlPullParser.getAttributeValue(null, "currency"));
                                cdo.c(xmlPullParser.getAttributeValue(null, "code"));
                                cdo.a(Boolean.parseBoolean(xmlPullParser.getAttributeValue(null, "vat_included")));
                                cdo.d(xmlPullParser.getAttributeValue(null, ServerProtocol.DIALOG_PARAM_DISPLAY));
                                cdo.q(xmlPullParser.getAttributeValue(null, "sku"));
                                int next3 = xmlPullParser.next();
                                while (next3 != 1 && next3 != 3) {
                                    if (xmlPullParser.getEventType() == 2) {
                                        if (xmlPullParser.getName().equalsIgnoreCase("message_profile")) {
                                            cdo.e(xmlPullParser.getAttributeValue(null, "shortcode"));
                                            cdo.f(xmlPullParser.getAttributeValue(null, "keyword"));
                                            int next4 = xmlPullParser.next();
                                            while (next4 != 1 && next4 != 3) {
                                                if (xmlPullParser.getEventType() == 2) {
                                                    if (xmlPullParser.getName().equalsIgnoreCase("confirmation_profile")) {
                                                        cdo.n(xmlPullParser.getAttributeValue(null, "failed_pattern"));
                                                        cdo.o(xmlPullParser.getAttributeValue(null, "confirmation_pattern"));
                                                        b(xmlPullParser);
                                                    } else {
                                                        a(xmlPullParser, "readMessageProfile");
                                                    }
                                                }
                                                next4 = xmlPullParser.next();
                                            }
                                        } else if (xmlPullParser.getName().equalsIgnoreCase("credits")) {
                                            cdo.g(xmlPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_AMOUNT));
                                            cdo.h(xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME));
                                            cdo.i(xmlPullParser.getAttributeValue(null, ServerProtocol.DIALOG_PARAM_DISPLAY));
                                            cdo.p(xmlPullParser.getAttributeValue(null, "description"));
                                            cdo.c(dn.a(xmlPullParser, "multiplier", true));
                                            b(xmlPullParser);
                                        } else if (xmlPullParser.getName().equalsIgnoreCase("opt_in_profile")) {
                                            cdo.j(xmlPullParser.getAttributeValue(null, "shortcode"));
                                            cdo.k(xmlPullParser.getAttributeValue(null, "keyword"));
                                            cdo.l(xmlPullParser.getAttributeValue(null, "mt_pattern"));
                                            cdo.m(xmlPullParser.getAttributeValue(null, "mo_pattern"));
                                            cdo.b(Boolean.parseBoolean(xmlPullParser.getAttributeValue(null, "optional")));
                                            b(xmlPullParser);
                                        } else {
                                            a(xmlPullParser, "readPrice");
                                        }
                                    }
                                    next3 = xmlPullParser.next();
                                }
                                this.b.a(cdo);
                            } else {
                                a(xmlPullParser, "readPrices");
                            }
                        }
                        next2 = xmlPullParser.next();
                    }
                } else if (xmlPullParser.getName().equalsIgnoreCase("operator")) {
                    String attributeValue = xmlPullParser.getAttributeValue(null, "billing_type");
                    if ("dcb".equalsIgnoreCase(attributeValue)) {
                        this.b.b(1);
                    } else if ("cmcc".equalsIgnoreCase(attributeValue)) {
                        this.b.b(2);
                    } else {
                        this.b.b(0);
                    }
                    int next5 = xmlPullParser.next();
                    while (next5 != 1 && next5 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("cmcc_config")) {
                                this.b.n(xmlPullParser.getAttributeValue(null, "cpid"));
                                this.b.o(xmlPullParser.getAttributeValue(null, NativeProtocol.IMAGE_URL_KEY));
                                this.b.p(xmlPullParser.getAttributeValue(null, "shortcode"));
                                b(xmlPullParser);
                            } else if (xmlPullParser.getName().equalsIgnoreCase("confirmation_html")) {
                                this.b.s(xmlPullParser.nextText());
                            } else if (xmlPullParser.getName().equalsIgnoreCase("confirmation_text")) {
                                this.b.i(xmlPullParser.nextText());
                            } else {
                                a(xmlPullParser, "readOperator");
                            }
                        }
                        next5 = xmlPullParser.next();
                    }
                } else if (xmlPullParser.getName().equalsIgnoreCase("support")) {
                    this.b.a(xmlPullParser.getAttributeValue(null, "website"));
                    this.b.c(xmlPullParser.getAttributeValue(null, "phone"));
                    this.b.b(xmlPullParser.getAttributeValue(null, "email"));
                    b(xmlPullParser);
                } else if (xmlPullParser.getName().equalsIgnoreCase("info_text")) {
                    int next6 = xmlPullParser.next();
                    while (next6 != 1 && next6 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("local")) {
                                this.b.e(xmlPullParser.nextText());
                            } else if (xmlPullParser.getName().equalsIgnoreCase("english")) {
                                this.b.d(xmlPullParser.nextText());
                            } else {
                                a(xmlPullParser, "readInfoText");
                            }
                        }
                        next6 = xmlPullParser.next();
                    }
                } else if (xmlPullParser.getName().equalsIgnoreCase("legal_text")) {
                    int next7 = xmlPullParser.next();
                    while (next7 != 1 && next7 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("local")) {
                                this.b.g(xmlPullParser.nextText());
                            } else if (xmlPullParser.getName().equalsIgnoreCase("english")) {
                                this.b.f(xmlPullParser.nextText());
                            } else {
                                a(xmlPullParser, "readLegalText");
                            }
                        }
                        next7 = xmlPullParser.next();
                    }
                } else if (xmlPullParser.getName().equalsIgnoreCase("pending_text")) {
                    int next8 = xmlPullParser.next();
                    while (next8 != 1 && next8 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("local")) {
                                this.b.r(xmlPullParser.nextText());
                            } else if (xmlPullParser.getName().equalsIgnoreCase("english")) {
                                this.b.q(xmlPullParser.nextText());
                            }
                        }
                        next8 = xmlPullParser.next();
                    }
                } else if (xmlPullParser.getName().equalsIgnoreCase("direct_carrier_billing")) {
                    int next9 = xmlPullParser.next();
                    while (next9 != 1 && next9 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase(GetAccountInformation.ELEMENT_ACTION)) {
                                bx bxVarA = bz.a(this.c, xmlPullParser);
                                if (!(bxVarA instanceof by)) {
                                    int next10 = xmlPullParser.next();
                                    while (next10 != 1 && next10 != 3) {
                                        if (xmlPullParser.getEventType() == 2) {
                                            if (xmlPullParser.getName().equalsIgnoreCase("params")) {
                                                int next11 = xmlPullParser.next();
                                                while (next11 != 1 && next11 != 3) {
                                                    if (xmlPullParser.getEventType() == 2) {
                                                        if (xmlPullParser.getName().equalsIgnoreCase("param")) {
                                                            String attributeValue2 = xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME);
                                                            String attributeValue3 = xmlPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_VALUE);
                                                            String attributeValue4 = xmlPullParser.getAttributeValue(null, "required");
                                                            bxVarA.a(new cb(attributeValue2, attributeValue3, attributeValue4 != null && Boolean.parseBoolean(attributeValue4)));
                                                            b(xmlPullParser);
                                                        } else {
                                                            a(xmlPullParser, "readParams");
                                                        }
                                                    }
                                                    next11 = xmlPullParser.next();
                                                }
                                            } else {
                                                a(xmlPullParser, "readAction");
                                            }
                                        }
                                        next10 = xmlPullParser.next();
                                    }
                                }
                                this.b.a(bxVarA);
                            } else {
                                a(xmlPullParser, "readDirectCarrierBilling");
                            }
                        }
                        next9 = xmlPullParser.next();
                    }
                } else if (xmlPullParser.getName().equalsIgnoreCase("offers")) {
                    this.b.j(xmlPullParser.getAttributeValue(null, NativeProtocol.IMAGE_URL_KEY));
                    String str = "Offer url:" + this.b.q();
                    int next12 = xmlPullParser.next();
                    while (next12 != 1 && next12 != 3) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("description")) {
                                this.b.k(xmlPullParser.nextText());
                            } else {
                                a(xmlPullParser, "readOffers");
                            }
                        }
                        next12 = xmlPullParser.next();
                    }
                } else {
                    a(xmlPullParser, "readService");
                }
            }
            next = xmlPullParser.next();
        }
    }

    private static void b(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            next = xmlPullParser.next();
        }
    }

    private static void a(XmlPullParser xmlPullParser, String str) throws XmlPullParserException, IOException {
        eo.c("Unexpected tag " + xmlPullParser.getName() + " at " + str);
        eo.c(xmlPullParser.getPositionDescription());
        b(xmlPullParser);
    }

    public final void a(String str) {
        this.d = str;
    }
}
