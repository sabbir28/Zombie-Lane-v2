package com.fortumo.android;

import android.content.Context;
import android.text.TextUtils;
import java.io.IOException;
import java.net.URI;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class el extends ee {
    private ds c;
    private cy d;
    private String e;
    private String f;
    private Context g;
    private String h;
    private boolean i;

    public el(Context context, boolean z) {
        super(context);
        this.d = null;
        this.g = context;
        this.i = z;
    }

    public final void a(ds dsVar, String str, String str2, int i, int i2, String str3) {
        URI uriCreate;
        int i3;
        int i4;
        this.c = dsVar;
        this.e = str;
        this.f = str2;
        this.h = str3;
        String strA = a(str, str2);
        Locale locale = this.g.getResources().getConfiguration().locale;
        String str4 = locale.getLanguage().toLowerCase() + "_" + locale.getCountry().toUpperCase();
        if (TextUtils.isEmpty(str3)) {
            uriCreate = URI.create(String.format("%s/%s/%s.%s.xml?mcc=%d&mnc=%d&locale=%s&network_type=%s", "http://api.fortumo.com/api", "services/7", str, strA, Integer.valueOf(i), Integer.valueOf(i2), str4, eu.e(this.g)));
        } else {
            uriCreate = URI.create(String.format("%s/%s/%s.%s.xml?mcc=%d&mnc=%d&locale=%s&network_type=%s&sku=%s", "http://api.fortumo.com/api", "services/7", str, strA, Integer.valueOf(i), Integer.valueOf(i2), str4, eu.e(this.g), this.h));
        }
        if (this.i) {
            i3 = 2;
            i4 = 10000;
        } else {
            i3 = 1;
            i4 = 5000;
        }
        b(new eh(uriCreate, i3, i4, 5000, (byte) 0));
    }

    @Override // com.fortumo.android.ee
    protected final void a(ez ezVar) throws IOException {
        super.a(ezVar);
        et etVar = new et(this.g, this.e, this.f);
        etVar.a(this.h);
        this.d = etVar.a(ezVar.b);
        ezVar.b.close();
    }

    @Override // com.fortumo.android.ee
    protected final void b(ez ezVar) {
        try {
            if (this.d != null && ezVar.a == null && this.c != null) {
                this.c.a(this.d);
            } else {
                this.c.a(ezVar.a);
            }
        } catch (Exception e) {
            eo.a(e);
            if (this.c != null) {
                this.c.a(new IOException(e.getClass().getName() + ": " + e.getMessage()));
            }
        }
    }
}
