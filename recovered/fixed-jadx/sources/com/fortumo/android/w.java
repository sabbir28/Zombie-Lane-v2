package com.fortumo.android;

import android.content.Context;
import android.os.SystemClock;
import android.view.View;
import com.dchoc.idead.servlets.ServletRequest;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/* JADX INFO: loaded from: classes.dex */
final class w implements View.OnClickListener {
    private static volatile long j;
    private long e;
    private String g;
    private List i;
    private static volatile String b = "market://";
    private static volatile String c = "market://details?id=";
    private static volatile String d = "https://market.android.com/details?id=";
    static String a = "FlurryAgent";
    private boolean f = true;
    private Map h = new HashMap();

    static {
        new Random(System.currentTimeMillis());
        j = 0L;
    }

    public w() {
        new HashMap();
        this.i = new ArrayList();
        new HashMap();
        new z();
    }

    private synchronized String a(v vVar) {
        StringBuilder sbAppend;
        x xVar = vVar.b;
        sbAppend = new StringBuilder().append("?apik=").append((String) null).append("&cid=").append(xVar.c).append("&adid=").append(xVar.a).append("&pid=").append(this.g).append("&iid=").append(0L).append("&sid=").append(0L).append("&its=").append(vVar.a()).append("&hid=").append(c.a(vVar.a)).append("&ac=").append(a(xVar.d));
        if (this.h != null && !this.h.isEmpty()) {
            for (Map.Entry entry : this.h.entrySet()) {
                sbAppend.append(ServletRequest.PARAMS_SEPARATOR).append("c_" + c.a((String) entry.getKey())).append(ServletRequest.VALUE_SEPARATOR).append(c.a((String) entry.getValue()));
            }
        }
        sbAppend.append("&ats=").append(System.currentTimeMillis());
        return sbAppend.toString();
    }

    private static String a(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < bArr.length; i++) {
            int i2 = (bArr[i] >> 4) & 15;
            if (i2 < 10) {
                sb.append((char) (i2 + 48));
            } else {
                sb.append((char) ((i2 + 65) - 10));
            }
            int i3 = bArr[i] & 15;
            if (i3 < 10) {
                sb.append((char) (i3 + 48));
            } else {
                sb.append((char) ((i3 + 65) - 10));
            }
        }
        return sb.toString();
    }

    private synchronized void a(Context context, v vVar, String str) {
        i.d(a, "AppCircle is not initialized");
        if (this.g == null) {
            i.d(a, "Cannot identify UDID.");
        }
    }

    private synchronized v b(v vVar) {
        if (!this.i.contains(vVar)) {
            v vVar2 = new v(vVar, a());
            this.i.add(vVar2);
            vVar = vVar2;
        }
        vVar.a(new q((byte) 4, a()));
        return vVar;
    }

    final synchronized long a() {
        long jElapsedRealtime = SystemClock.elapsedRealtime() - 0;
        if (jElapsedRealtime <= this.e) {
            jElapsedRealtime = this.e + 1;
            this.e = jElapsedRealtime;
        }
        this.e = jElapsedRealtime;
        return this.e;
    }

    final void a(String str) {
        this.g = str;
    }

    @Override // android.view.View.OnClickListener
    public final synchronized void onClick(View view) {
        y yVar = (y) view;
        v vVarB = b(yVar.a());
        yVar.a(vVarB);
        a(view.getContext(), vVarB, ((String) null) + a(vVarB));
    }

    public final String toString() {
        StringBuilder sb = new StringBuilder();
        sb.append("[adLogs=").append(this.i).append("]");
        return sb.toString();
    }
}
