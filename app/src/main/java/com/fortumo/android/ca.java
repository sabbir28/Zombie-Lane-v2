package com.fortumo.android;

import android.content.Context;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.dchoc.hud.HUDButton;
import java.io.IOException;
import java.net.URI;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Locale;
import java.util.Map;
import java.util.TreeMap;

/* JADX INFO: loaded from: classes.dex */
public final class ca extends ee implements bx {
    private volatile boolean c;
    private String d;
    private String e;
    private Context f;
    private String g;
    private int h;
    private boolean i;
    private TreeMap j;

    public final void c() {
        this.h = 1;
    }

    public ca(Context context, Bundle bundle) {
        this(context, bundle.getString("com.fortumo.android.bundle.URL"), bundle.getString("com.fortumo.android.bundle.METHOD"), bundle.getString("com.fortumo.android.bundle.NAME"), bundle.getInt("com.fortumo.android.bundle.RESPONSE_TYPE", 1));
        this.i = bundle.getBoolean("com.fortumo.android.bundle.SIGNATURE", false);
        HashMap map = (HashMap) bundle.getSerializable("com.fortumo.android.bundle.PARAMS");
        for (String str : map.keySet()) {
            this.j.put(str, map.get(str));
        }
    }

    public ca(Context context, String str, String str2, String str3, int i) {
        super(context);
        this.i = false;
        this.j = new TreeMap(String.CASE_INSENSITIVE_ORDER);
        String str4 = "New httpAction[" + str2 + ", " + str + "]";
        this.d = str;
        this.e = str2;
        this.f = context;
        this.g = str3;
        this.h = i;
    }

    public final cb a(String str) {
        return (cb) this.j.get(str);
    }

    @Override // com.fortumo.android.bx
    public final void a(cb cbVar) {
        if ("sig".equalsIgnoreCase(cbVar.a())) {
            this.i = true;
        } else {
            String str = "Added param " + cbVar.a() + " = " + cbVar.b();
            this.j.put(cbVar.a(), cbVar);
        }
    }

    @Override // com.fortumo.android.bx
    public final Bundle a() {
        Bundle bundle = new Bundle();
        bundle.putString("com.fortumo.android.bundle.URL", this.d);
        bundle.putString("com.fortumo.android.bundle.METHOD", this.e);
        bundle.putString("com.fortumo.android.bundle.NAME", this.g);
        bundle.putString("com.fortumo.android.bundle.TYPE", "http_request");
        bundle.putInt("com.fortumo.android.bundle.RESPONSE_TYPE", this.h);
        bundle.putBoolean("com.fortumo.android.bundle.SIGNATURE", this.i);
        HashMap map = new HashMap(this.j.size());
        for (String str : this.j.keySet()) {
            map.put(str, this.j.get(str));
        }
        bundle.putSerializable("com.fortumo.android.bundle.PARAMS", map);
        return bundle;
    }

    @Override // com.fortumo.android.bx
    public final String b() {
        return this.g;
    }

    private void a(String str, String str2) {
        cb cbVar = (cb) this.j.get(str);
        if (cbVar != null && TextUtils.isEmpty(cbVar.b())) {
            cbVar.a(str2);
        }
    }

    @Override // com.fortumo.android.bx
    public final void a(cy cyVar, df dfVar, dm dmVar) throws ed {
        a("network_type", eu.e(this.f));
        a("service_id", dfVar.g());
        a("payment_code", dfVar.n());
        a("price_code", dfVar.h());
        a("product_name", dfVar.d());
        a("service_name", cyVar.d());
        a("user_id", dfVar.i());
        a("multiplier", String.format(Locale.ENGLISH, "%.2f", Double.valueOf(dfVar.B())));
        a("sku", dfVar.A());
        Uri.Builder builderBuildUpon = Uri.parse(this.d).buildUpon();
        for (cb cbVar : this.j.values()) {
            String strB = cbVar.b();
            if (!TextUtils.isEmpty(strB)) {
                cbVar.a(strB);
                builderBuildUpon.appendQueryParameter(cbVar.a(), strB);
            } else if (cbVar.c()) {
                String str = "Required param(" + cbVar.a() + " left empty.";
            }
        }
        if (this.i) {
            builderBuildUpon.appendQueryParameter("sig", a(cyVar));
        }
        eh ehVar = new eh(URI.create(builderBuildUpon.build().toString()), 1, HUDButton.BUTTON_WINDOW_OUT_OF_AMMO_CLOSE, 1);
        this.c = true;
        ez ezVarA = a(ehVar);
        String str2 = "response received, statusCode" + ezVarA.c;
        if (this.h == 1) {
            en enVar = new en(this.f, cyVar, dfVar);
            try {
                if (ezVarA.a != null) {
                    throw ezVarA.a;
                }
                if (ezVarA.c == 200 && ezVarA.b != null) {
                    enVar.a(ezVarA.b);
                } else {
                    eo.a("Server didn't returned code 200 OK.");
                    throw new ed(true, 8, "Server didn't returned code 200 OK");
                }
            } catch (IOException e) {
                throw new ed(true, 8, "Timeout");
            }
        }
        this.c = false;
    }

    private String a(cy cyVar) {
        StringBuilder sb = new StringBuilder();
        Iterator it = this.j.entrySet().iterator();
        while (it.hasNext()) {
            cb cbVar = (cb) ((Map.Entry) it.next()).getValue();
            if (!TextUtils.isEmpty(cbVar.b())) {
                sb.append(cbVar.a()).append('=').append(cbVar.b());
            }
        }
        sb.append(cyVar.c());
        String strA = ck.a(sb.toString());
        String str = "hashed string: " + sb.toString();
        String str2 = "hash: " + strA;
        return strA;
    }

    @Override // com.fortumo.android.ee
    public final synchronized void d() {
        if (this.c) {
            super.d();
        }
    }
}
