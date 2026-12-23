package com.fortumo.android;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import com.dchoc.idead.servlets.GetAccountInformation;
import java.io.IOException;
import java.net.URI;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserFactory;

/* JADX INFO: loaded from: classes.dex */
public final class eb extends ee {
    private SQLiteDatabase c;
    private ec d;
    private df e;
    private boolean f;

    public eb(Context context, SQLiteDatabase sQLiteDatabase) {
        super(context);
        this.c = null;
        this.d = null;
        this.e = null;
        this.c = sQLiteDatabase;
        this.f = false;
    }

    public final void a() {
        this.f = true;
    }

    public final void a(df dfVar) {
        a(dfVar, null, true, 1);
    }

    public final void a(df dfVar, ec ecVar, boolean z, int i) {
        if (dfVar == null) {
            return;
        }
        this.e = dfVar;
        this.d = ecVar;
        eh ehVar = new eh(URI.create(String.format("%s/%s/%s/%s/%s/%s.xml", "http://api.fortumo.com/api", "in-app-payments/confirm", dfVar.g(), dfVar.i(), dfVar.n(), a(dfVar.g(), dfVar.i(), dfVar.n(), dfVar.j()))), i, 5000, 5000, (byte) 0);
        if (z) {
            a(ehVar);
        } else {
            b(ehVar);
        }
    }

    @Override // com.fortumo.android.ee
    protected final void a(ez ezVar) throws IOException {
        super.a(ezVar);
        int iF = this.e.f();
        if (this.f && (iF == 2 || iF == 3)) {
            String str = "Aborting BillingStatusPoller because of local final billing status (" + iF + ")";
            return;
        }
        if (this.e != null && ezVar != null && ezVar.c == 200 && ezVar.b != null) {
            try {
                XmlPullParser xmlPullParserNewPullParser = XmlPullParserFactory.newInstance().newPullParser();
                xmlPullParserNewPullParser.setInput(ezVar.b, null);
                for (int eventType = xmlPullParserNewPullParser.getEventType(); eventType != 1; eventType = xmlPullParserNewPullParser.next()) {
                    if (xmlPullParserNewPullParser.getEventType() == 2 && xmlPullParserNewPullParser.getName().equalsIgnoreCase(GetAccountInformation.ELEMENT_STATUS)) {
                        String strNextText = xmlPullParserNewPullParser.nextText();
                        if (strNextText.equalsIgnoreCase("SECERR") || strNextText.equalsIgnoreCase("NOREQ") || strNextText.equalsIgnoreCase("NOTCONFIRMED")) {
                            throw new IOException();
                        }
                        if (this.e.b(strNextText)) {
                            this.e.c(this.c);
                            return;
                        }
                        return;
                    }
                }
                ezVar.b.close();
            } catch (IOException e) {
                throw e;
            } catch (Exception e2) {
                eo.a(e2);
            }
        }
        throw new IOException();
    }

    @Override // com.fortumo.android.ee
    protected final void b(ez ezVar) {
        try {
            if (ezVar.a != null || this.d == null || this.e == null) {
                return;
            }
            this.d.a(this.e);
        } catch (Exception e) {
            eo.a(e);
        }
    }
}
