package com.fortumo.android;

import android.content.Context;
import com.dchoc.idead.servlets.GetAccountInformation;
import com.dchoc.idead.servlets.Servlets;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class ep {
    private ArrayList a;
    private cy b;
    private Context c;

    public ep(Context context, cy cyVar) {
        this.c = context;
        this.b = cyVar;
    }

    private void a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int eventType = xmlPullParser.getEventType();
        while (eventType != 1) {
            if (xmlPullParser.getEventType() == 2) {
                if (xmlPullParser.getName().equalsIgnoreCase("offers_response")) {
                    int next = xmlPullParser.next();
                    while (next != 1) {
                        if (xmlPullParser.getEventType() == 2) {
                            if (xmlPullParser.getName().equalsIgnoreCase("error")) {
                                this.b.l(xmlPullParser.getText());
                            } else if (xmlPullParser.getName().equalsIgnoreCase("offers")) {
                                int next2 = xmlPullParser.next();
                                while (next2 != 1) {
                                    if (xmlPullParser.getEventType() == 2) {
                                        if (xmlPullParser.getName().equalsIgnoreCase("event")) {
                                            int next3 = xmlPullParser.next();
                                            cd cdVarA = bz.a(xmlPullParser);
                                            while (next3 != 1 && next3 != 3) {
                                                if (xmlPullParser.getEventType() == 2) {
                                                    if (xmlPullParser.getName().equalsIgnoreCase(GetAccountInformation.ELEMENT_ACTION)) {
                                                        bx bxVarA = bz.a(this.c, xmlPullParser);
                                                        String str = "Action: " + bxVarA.b();
                                                        int next4 = xmlPullParser.next();
                                                        while (next4 != 1 && next4 != 3) {
                                                            if (xmlPullParser.getEventType() == 2 && xmlPullParser.getName().equalsIgnoreCase("params")) {
                                                                a(xmlPullParser, bxVarA);
                                                            }
                                                            next4 = xmlPullParser.next();
                                                        }
                                                        if (bxVarA != null) {
                                                            cdVarA.a(bxVarA);
                                                        }
                                                    } else {
                                                        d(xmlPullParser);
                                                    }
                                                }
                                                next3 = xmlPullParser.next();
                                            }
                                            this.b.a(cdVarA);
                                        } else if (xmlPullParser.getName().equalsIgnoreCase("apps")) {
                                            b(xmlPullParser);
                                        } else {
                                            d(xmlPullParser);
                                        }
                                    }
                                    next2 = xmlPullParser.next();
                                }
                            } else {
                                d(xmlPullParser);
                            }
                        }
                        next = xmlPullParser.next();
                    }
                } else {
                    d(xmlPullParser);
                }
            }
            eventType = xmlPullParser.next();
        }
    }

    private static void a(XmlPullParser xmlPullParser, bx bxVar) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            if (xmlPullParser.getEventType() == 2 && xmlPullParser.getName().equalsIgnoreCase("param")) {
                String attributeValue = xmlPullParser.getAttributeValue(null, Servlets.PARAMETER_NAME);
                String attributeValue2 = xmlPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_VALUE);
                String attributeValue3 = xmlPullParser.getAttributeValue(null, "required");
                bxVar.a(new cb(attributeValue, attributeValue2, attributeValue3 != null && Boolean.parseBoolean(attributeValue3)));
                c(xmlPullParser);
            }
            next = xmlPullParser.next();
        }
    }

    private void b(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            if (xmlPullParser.getEventType() == 2) {
                if (xmlPullParser.getName().equalsIgnoreCase("app")) {
                    cz czVar = new cz();
                    czVar.a(xmlPullParser.getAttributeValue(null, "id"));
                    czVar.e(xmlPullParser.getAttributeValue(null, "price_code"));
                    try {
                        czVar.a(Integer.parseInt(xmlPullParser.getAttributeValue(null, "credits")));
                        int next2 = xmlPullParser.next();
                        while (next2 != 1 && next2 != 3) {
                            if (xmlPullParser.getEventType() == 2) {
                                if (xmlPullParser.getName().equalsIgnoreCase("title")) {
                                    czVar.b(xmlPullParser.nextText().trim());
                                    String str = "OfferParser: offer name - " + czVar.c();
                                } else if (xmlPullParser.getName().equalsIgnoreCase("description")) {
                                    czVar.c(xmlPullParser.nextText().trim());
                                    String str2 = "OfferParser: offer description - " + czVar.d();
                                } else if (xmlPullParser.getName().equalsIgnoreCase("category")) {
                                    xmlPullParser.nextText();
                                } else if (xmlPullParser.getName().equalsIgnoreCase("download_url")) {
                                    czVar.d(xmlPullParser.nextText().trim());
                                } else if (xmlPullParser.getName().equalsIgnoreCase("image_url")) {
                                    czVar.f(xmlPullParser.nextText().trim());
                                } else {
                                    d(xmlPullParser);
                                }
                            }
                            next2 = xmlPullParser.next();
                        }
                        this.a.add(czVar);
                    } catch (NumberFormatException e) {
                        throw new ed(false, -5, "offers_response/apps/app@credits should be integer value");
                    }
                } else {
                    d(xmlPullParser);
                }
            }
            next = xmlPullParser.next();
        }
    }

    private static void c(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            next = xmlPullParser.next();
        }
    }

    private static void d(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        c(xmlPullParser);
    }

    public final cz[] a(InputStream inputStream) throws IOException {
        try {
            XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
            xmlPullParserNewPullParser.setInput(inputStream, null);
            this.a = new ArrayList();
            a(xmlPullParserNewPullParser);
            cz[] czVarArr = new cz[this.a.size()];
            String str = "OfferParser: " + this.a.size() + " offers found";
            return (cz[]) this.a.toArray(czVarArr);
        } catch (Exception e) {
            e.printStackTrace();
            if (e instanceof IOException) {
                throw ((IOException) e);
            }
            throw new ed(false, -5, "reason: " + e.getMessage());
        }
    }
}
