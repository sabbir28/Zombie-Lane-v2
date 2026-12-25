package com.fortumo.android;

import android.content.Context;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.idead.servlets.Servlets;
import java.io.IOException;
import java.io.InputStream;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class en {
    private cy a;
    private Context b;
    private df c;

    public en(Context context, cy cyVar, df dfVar) {
        this.b = context;
        this.a = cyVar;
        this.c = dfVar;
    }

    public final void a(InputStream inputStream) {
        bx bxVarA;
        try {
            XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
            xmlPullParserNewPullParser.setInput(inputStream, null);
            for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                if (xmlPullParserNewPullParser.getEventType() == 2 && xmlPullParserNewPullParser.getName().equalsIgnoreCase("payment")) {
                    String attributeValue = xmlPullParserNewPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_STATUS);
                    if (Boolean.parseBoolean(xmlPullParserNewPullParser.getAttributeValue(null, "final"))) {
                        this.c.b(a(attributeValue));
                    } else {
                        for (int eventType2 = xmlPullParserNewPullParser.getEventType(); eventType2 != 1; eventType2 = xmlPullParserNewPullParser.next()) {
                            if (xmlPullParserNewPullParser.getEventType() == 2) {
                                if (xmlPullParserNewPullParser.getName().equalsIgnoreCase(GetAccountInformation.ELEMENT_ACTION)) {
                                    bx bxVarA2 = a(xmlPullParserNewPullParser);
                                    if (bxVarA2 != null) {
                                        if ("cancel".equalsIgnoreCase(bxVarA2.b())) {
                                            this.a.b(bxVarA2);
                                        } else {
                                            this.a.a(bxVarA2);
                                        }
                                    }
                                } else if (xmlPullParserNewPullParser.getName().equalsIgnoreCase("events")) {
                                    for (int eventType3 = xmlPullParserNewPullParser.getEventType(); eventType3 != 1 && eventType3 != 3; eventType3 = xmlPullParserNewPullParser.next()) {
                                        if (xmlPullParserNewPullParser.getEventType() == 2 && xmlPullParserNewPullParser.getName().equalsIgnoreCase("event")) {
                                            cd cdVarA = bz.a(xmlPullParserNewPullParser);
                                            for (int eventType4 = xmlPullParserNewPullParser.getEventType(); eventType4 != 1 && eventType4 != 3; eventType4 = xmlPullParserNewPullParser.next()) {
                                                if (xmlPullParserNewPullParser.getEventType() == 2 && xmlPullParserNewPullParser.getName().equalsIgnoreCase(GetAccountInformation.ELEMENT_ACTION) && (bxVarA = a(xmlPullParserNewPullParser)) != null) {
                                                    cdVarA.a(bxVarA);
                                                }
                                            }
                                            this.a.a((bx) cdVarA);
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            if (e instanceof IOException) {
                throw ((IOException) e);
            }
            throw new ed(false, -5, "reason: " + e.getMessage());
        }
    }

    private bx a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        bx bxVarA = bz.a(this.b, xmlPullParser);
        String str = "Action: " + bxVarA.b();
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            if (xmlPullParser.getEventType() == 2 && xmlPullParser.getName().equalsIgnoreCase("params")) {
                a(xmlPullParser, bxVarA);
            }
            next = xmlPullParser.next();
        }
        return bxVarA;
    }

    private static void a(XmlPullParser xmlPullParser, bx bxVar) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            if (xmlPullParser.getEventType() == 2 && xmlPullParser.getName().equalsIgnoreCase("param")) {
                String attributeValue = xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME);
                String attributeValue2 = xmlPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_VALUE);
                String attributeValue3 = xmlPullParser.getAttributeValue(null, "required");
                bxVar.a(new cb(attributeValue, attributeValue2, attributeValue3 != null && Boolean.parseBoolean(attributeValue3)));
                int next2 = xmlPullParser.next();
                while (next2 != 1 && next2 != 3) {
                    next2 = xmlPullParser.next();
                }
            }
            next = xmlPullParser.next();
        }
    }

    public static String a(String str) {
        if (str.equalsIgnoreCase("ok")) {
            return "CONFIRMED";
        }
        if (str.equalsIgnoreCase("failed")) {
            return "BILLFAIL";
        }
        return "NOTCONFIRMED";
    }
}
