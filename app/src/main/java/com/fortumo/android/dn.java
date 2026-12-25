package com.fortumo.android;

import android.content.Context;
import android.content.SharedPreferences;
import android.database.sqlite.SQLiteDatabase;
import android.text.TextUtils;
import java.io.IOException;
import java.util.ArrayList;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;

/* JADX INFO: loaded from: classes.dex */
public final class dn {
    private Context a;

    public dn() {
    }

    public static boolean a(XmlPullParser xmlPullParser, String str, boolean z) {
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (!TextUtils.isEmpty(attributeValue)) {
            return Boolean.parseBoolean(attributeValue);
        }
        return z;
    }

    public static int a(XmlPullParser xmlPullParser, String str, int i) {
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (!TextUtils.isEmpty(attributeValue)) {
            try {
                return Integer.parseInt(attributeValue);
            } catch (NumberFormatException e) {
                return i;
            }
        }
        return i;
    }

    public dn(Context context) {
        this.a = context;
    }

    public static long a(XmlPullParser xmlPullParser, String str) {
        String attributeValue = xmlPullParser.getAttributeValue(null, str);
        if (TextUtils.isEmpty(attributeValue)) {
            return 180L;
        }
        try {
            return Long.parseLong(attributeValue);
        } catch (NumberFormatException e) {
            return 180L;
        }
    }

    public final int a() {
        return this.a.getSharedPreferences("com.fortumo.android.PREFS_PENDING", 0).getInt("count", 0);
    }

    public static void a(XmlPullParser xmlPullParser) throws XmlPullParserException, IOException {
        int next = xmlPullParser.next();
        while (next != 1 && next != 3) {
            next = xmlPullParser.next();
        }
    }

    public final String[] b() {
        return c("confirm");
    }

    public final String[] c() {
        return c("error");
    }

    public final String[] d() {
        return c("confirm_pattern");
    }

    public final String[] e() {
        return c("failed_pattern");
    }

    public final String[] f() {
        return c("optin");
    }

    public final void a(String str, String str2) {
        df dfVarB = b(str, "optin");
        dfVarB.a(str2);
        dfVarB.b(bw.a(this.a.getApplicationContext()).a());
        bw.a(this.a).b();
    }

    public final void a(String str) {
        a(b(str, "confirm"), 2);
    }

    public final void b(String str) {
        a(b(str, "error"), 3);
    }

    public final df[] g() {
        SharedPreferences sharedPreferences = this.a.getSharedPreferences("com.fortumo.android.PREFS_PENDING", 0);
        int i = sharedPreferences.getInt("count", 0);
        df[] dfVarArr = new df[i];
        if (i > 0) {
            SQLiteDatabase sQLiteDatabaseA = bw.a(this.a.getApplicationContext()).a();
            for (int i2 = 0; i2 < dfVarArr.length; i2++) {
                dfVarArr[i2] = df.a(sQLiteDatabaseA, sharedPreferences.getLong("id" + i2, -1L));
            }
            bw.a(this.a).b();
        }
        return dfVarArr;
    }

    public final void h() {
        int i = 0;
        ArrayList arrayListA = df.a(bw.a(this.a.getApplicationContext()).a());
        bw.a(this.a.getApplicationContext()).b();
        SharedPreferences.Editor editorEdit = this.a.getSharedPreferences("com.fortumo.android.PREFS_PENDING", 0).edit();
        editorEdit.clear();
        editorEdit.putInt("count", arrayListA.size());
        while (true) {
            int i2 = i;
            if (i2 < arrayListA.size()) {
                df dfVar = (df) arrayListA.get(i2);
                editorEdit.putLong("id" + i2, dfVar.b());
                editorEdit.putString("confirm" + i2, dfVar.v());
                editorEdit.putString("error" + i2, dfVar.w());
                editorEdit.putString("optin" + i2, dfVar.l());
                editorEdit.putString("confirm_pattern", dfVar.y());
                editorEdit.putString("failed_pattern", dfVar.w());
                i = i2 + 1;
            } else {
                es.a(editorEdit);
                return;
            }
        }
    }

    private String[] c(String str) {
        SharedPreferences sharedPreferences = this.a.getSharedPreferences("com.fortumo.android.PREFS_PENDING", 0);
        String[] strArr = new String[sharedPreferences.getInt("count", 0)];
        for (int i = 0; i < strArr.length; i++) {
            strArr[i] = sharedPreferences.getString(str + i, null);
        }
        return strArr;
    }

    private void a(df dfVar, int i) {
        if (dfVar != null) {
            String str = "Payment #" + dfVar.b() + " status changed to " + i;
            SQLiteDatabase sQLiteDatabaseA = bw.a(this.a.getApplicationContext()).a();
            dfVar.a(i);
            dfVar.b(sQLiteDatabaseA);
            dfVar.a(this.a);
            bw.a(this.a.getApplicationContext()).b();
        }
    }

    private df b(String str, String str2) {
        if (TextUtils.isEmpty(str)) {
            return null;
        }
        String[] strArrC = c(str2);
        int i = 0;
        while (true) {
            if (i >= strArrC.length) {
                i = -1;
                break;
            }
            if (str.equals(strArrC[i])) {
                break;
            }
            i++;
        }
        if (i < 0) {
            return null;
        }
        df dfVarA = df.a(bw.a(this.a.getApplicationContext()).a(), this.a.getSharedPreferences("com.fortumo.android.PREFS_PENDING", 0).getLong("id" + i, -1L));
        bw.a(this.a).b();
        return dfVarA;
    }
}
