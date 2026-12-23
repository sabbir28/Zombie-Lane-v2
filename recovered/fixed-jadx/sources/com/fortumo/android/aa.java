package com.fortumo.android;

import android.content.Context;
import com.facebook.internal.ServerProtocol;
import com.tapjoy.TapjoyConstants;
import java.util.Hashtable;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class aa {
    private static boolean a = true;
    private static boolean b = false;
    private static long c = 0;

    protected static void a() {
        if (a) {
            d.b();
        }
    }

    protected static void a(Context context) {
        if (a) {
            b = true;
            d.a("7.2.330");
            d.a(context, "NTG3FSKG5K3L2HKFID9G");
        }
    }

    public static void a(String str) {
        if (a) {
            a(str, new Hashtable());
        }
    }

    public static void a(String str, Map map) {
        if (a && b) {
            if ("Fetching started".equals(str)) {
                c = System.currentTimeMillis();
            } else {
                map.put("performed at", String.valueOf(((System.currentTimeMillis() - c) / TapjoyConstants.TIMER_INCREMENT) * 10));
            }
            map.put(ServerProtocol.FALLBACK_DIALOG_PARAM_VERSION, "7.2.330");
            if (map.size() > 0) {
                d.a(str, map);
            } else {
                d.b(str);
            }
        }
    }

    protected static void a(boolean z) {
        a = z;
    }

    protected static void b() {
        if (a) {
            d.a();
        }
    }

    protected static void b(Context context) {
        if (a) {
            b = false;
            new Thread(new ab(context)).start();
        }
    }
}
