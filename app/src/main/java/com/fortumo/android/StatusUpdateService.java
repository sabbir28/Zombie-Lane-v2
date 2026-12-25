package com.fortumo.android;

import android.app.AlarmManager;
import android.app.IntentService;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.database.sqlite.SQLiteDatabase;
import com.tapjoy.TapjoyConstants;
import java.sql.Time;

/* JADX INFO: loaded from: classes.dex */
public class StatusUpdateService extends IntentService {
    private static final long[] a = {TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL, TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL, TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL, TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL, TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL, TapjoyConstants.THROTTLE_GET_TAP_POINTS_INTERVAL, 180000, 180000, 180000, 600000, 600000, 600000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000, 10800000};

    public StatusUpdateService() {
        super("com.fortumo.android.StatusUpdateService");
    }

    @Override // android.app.IntentService
    protected void onHandleIntent(Intent intent) {
        if (!Fortumo.isPaymentBroadcastEnabled(this)) {
            eo.c("Broadcast is disabled, there is no sense, to countinue.");
            return;
        }
        int intExtra = intent.getIntExtra("counter", Integer.MAX_VALUE);
        String str = "counter = " + intExtra;
        dn dnVar = new dn(this);
        if (dnVar.a() > 0) {
            SQLiteDatabase sQLiteDatabaseA = bw.a(getApplicationContext()).a();
            for (df dfVar : dnVar.g()) {
                if (dfVar.f() == 1) {
                    try {
                        eb ebVar = new eb(this, sQLiteDatabaseA);
                        ebVar.a();
                        ebVar.a(dfVar, null, true, 1);
                    } catch (Exception e) {
                    }
                } else {
                    String str2 = "Payment " + dfVar.n() + " is already in final state.";
                }
                boolean z = dfVar.f() == 2;
                boolean z2 = dfVar.f() == 3;
                if (z || z2) {
                    dfVar.b(sQLiteDatabaseA);
                    dfVar.a(this);
                }
            }
            bw.a(getApplicationContext()).b();
            dnVar.h();
            if (dnVar.a() > 0) {
                a(this, intExtra + 1);
            }
        }
    }

    public static void a(Context context) {
        a(context, 0);
    }

    private static void a(Context context, int i) {
        if (i >= 0 && i < a.length) {
            long jCurrentTimeMillis = System.currentTimeMillis() + a[i];
            eo.a("StatusUpdateService : billing status check scheduled to " + new Time(jCurrentTimeMillis));
            Intent intent = new Intent();
            intent.setClass(context, StatusUpdateService.class);
            intent.putExtra("counter", i);
            ((AlarmManager) context.getSystemService("alarm")).set(0, jCurrentTimeMillis, PendingIntent.getService(context, 0, intent, 134217728));
        }
    }
}
