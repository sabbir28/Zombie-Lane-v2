package com.fortumo.android;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import com.dchoc.idead.servlets.GetAccountInformation;
import java.io.IOException;
import java.net.URI;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class ek extends ee {
    private SQLiteDatabase c;
    private Context d;
    private String e;
    private String f;
    private String g;
    private String h;

    public ek(Context context, SQLiteDatabase sQLiteDatabase) {
        super(context);
        this.c = sQLiteDatabase;
        this.d = context;
    }

    public final void a(String str, String str2, String str3) {
        if (!TextUtils.isEmpty(str) && !TextUtils.isEmpty(str3) && !TextUtils.isEmpty(str2)) {
            this.f = str;
            this.e = str2;
            this.g = str3;
            this.h = eu.d(this.d);
            a(new eh(URI.create(String.format("%s/%s/%s/%s/%s/%s.xml", "http://api.fortumo.com/api", "in-app-payments/list-by-product", str, this.h, str3, a(str, eu.d(this.d), str3, str2))), 1, 5000, 5000, (byte) 0));
        }
    }

    @Override // com.fortumo.android.ee
    protected final void a(ez ezVar) throws IOException {
        super.a(ezVar);
        if (ezVar != null && ezVar.c == 200 && ezVar.b != null) {
            try {
                XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                xmlPullParserNewPullParser.setInput(ezVar.b, null);
                for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                    if (xmlPullParserNewPullParser.getEventType() == 2 && xmlPullParserNewPullParser.getName().equalsIgnoreCase("payment")) {
                        String attributeValue = xmlPullParserNewPullParser.getAttributeValue(null, "product_name");
                        String attributeValue2 = xmlPullParserNewPullParser.getAttributeValue(null, GetAccountInformation.ELEMENT_STATUS);
                        if (this.g.equals(attributeValue) && "CONFIRMED".equals(attributeValue2)) {
                            df dfVarA = new dg(this.f, this.e, Long.valueOf(xmlPullParserNewPullParser.getAttributeValue(null, "payment_code").split("a")[0]).longValue()).a(this.g, 1).a(this.h).a();
                            dfVarA.b(attributeValue2);
                            dfVarA.b(this.c);
                            return;
                        }
                    }
                }
                ezVar.b.close();
            } catch (Exception e) {
                if (e instanceof IOException) {
                    throw ((IOException) e);
                }
                eo.a(e);
            }
        }
        throw new IOException();
    }
}
