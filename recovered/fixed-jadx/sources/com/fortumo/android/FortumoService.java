package com.fortumo.android;

import android.app.Service;
import android.content.Intent;
import android.database.sqlite.SQLiteDatabase;
import android.os.Binder;
import android.os.Bundle;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.text.TextUtils;
import com.facebook.AppEventsConstants;
import java.net.URI;
import java.net.URISyntaxException;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class FortumoService extends Service implements dj, dm {
    private cy e;
    private dh i;
    private final Binder a = new bu(this);
    private final Handler b = new Handler(Looper.getMainLooper());
    private dl c = null;
    private dm d = null;
    private Object f = new Object();
    private Object g = new Object();
    private volatile boolean h = false;

    private boolean a(bw bwVar, df dfVar) {
        if (dfVar != null) {
            if (dfVar.f() == 2) {
                this.b.post(new bp(this, dfVar));
                bwVar.b();
                return true;
            }
            if (dfVar.f() == 1 && System.currentTimeMillis() - dfVar.o() < 43200000) {
                new eb(this, bwVar.a()).a(dfVar);
                if (dfVar.f() == 1 || dfVar.f() == 2) {
                    this.b.post(new bq(this, dfVar));
                    bwVar.b();
                    return true;
                }
            }
        }
        bwVar.b();
        return false;
    }

    private void d() {
        if (this.c != null) {
            this.c.a();
            this.c.a((dm) null);
            this.c = null;
        }
    }

    public final dm a() {
        return this.d;
    }

    @Override // com.fortumo.android.dm
    public final void a(cg cgVar) {
        this.b.post(new br(this, cgVar));
        synchronized (this.f) {
            try {
                this.f.wait();
            } catch (InterruptedException e) {
            }
        }
    }

    public final void a(cz czVar, String str) {
        try {
            d();
            this.c = new dc();
            this.c.a(this);
            this.c.a(this.e);
            this.c.a(this, bw.a(this));
            Cdo cdo = new Cdo();
            cdo.c(czVar.a());
            cdo.g(Integer.toString(czVar.h()));
            cdo.h(this.e.w());
            cdo.a(AppEventsConstants.EVENT_PARAM_VALUE_NO);
            cdo.a(true);
            cdo.f("GETJAR");
            cdo.e("0000");
            dg dgVar = new dg(this.e);
            dgVar.a(eu.d(this)).a(cdo);
            dgVar.a(str, 2);
            df dfVarA = dgVar.a();
            ((ca) this.e.t().a(0)).a(new cb("app_id", czVar.b(), true));
            String str2 = "Amount: " + dfVarA.s();
            this.c.a(dfVarA);
        } catch (Exception e) {
            eo.a(e);
        }
    }

    @Override // com.fortumo.android.dm
    public final void a(df dfVar) {
        dfVar.a(this);
        dn dnVar = new dn(this);
        dnVar.h();
        if (dnVar.a() > 0) {
            StatusUpdateService.a(this);
        }
        this.b.post(new bn(this, dfVar));
    }

    public final void a(dm dmVar) {
        this.d = dmVar;
    }

    @Override // com.fortumo.android.dm
    public final void a(String str, String str2, String str3, String str4, String str5, boolean z, int i) {
        this.b.post(new bo(this, str, str2, str3, str4, str5, z, i));
        synchronized (this.f) {
            try {
                this.f.wait();
            } catch (InterruptedException e) {
            }
        }
    }

    public final void a(Map map) {
        for (String str : map.keySet()) {
            this.c.a(str, (String) map.get(str));
        }
        synchronized (this.f) {
            this.f.notify();
        }
    }

    @Override // com.fortumo.android.dm
    public final void a(cz[] czVarArr) {
    }

    public final boolean a(String str, String str2, String str3) {
        bw bwVarA = bw.a(getApplicationContext());
        SQLiteDatabase sQLiteDatabaseA = bwVarA.a();
        df dfVarA = df.a(sQLiteDatabaseA, str2, str);
        if (dfVarA != null) {
            return a(bwVarA, dfVarA);
        }
        new ek(this, sQLiteDatabaseA).a(str2, str3, str);
        return a(bwVarA, df.a(sQLiteDatabaseA, str2, str));
    }

    public final void b() {
        synchronized (this.g) {
            this.h = true;
            try {
                if (this.i == null && !TextUtils.isEmpty(this.e.q())) {
                    this.i = new dh(this, this.e, new URI(this.e.q()), this);
                }
            } catch (URISyntaxException e) {
            }
        }
        this.i.a();
    }

    public final void b(df dfVar) {
        this.c.a(dfVar);
    }

    @Override // com.fortumo.android.dj
    public final void b(cz[] czVarArr) {
        this.e.a(czVarArr);
        synchronized (this.g) {
            if (this.h) {
                this.b.post(new bs(this));
            }
        }
    }

    @Override // com.fortumo.android.dj
    public final void c() {
        synchronized (this.g) {
            if (this.h) {
                this.b.post(new bt(this));
            }
        }
    }

    public final void c(df dfVar) {
        synchronized (dfVar) {
            if (this.e.m() == 1) {
                dfVar.a(0);
            }
        }
        if (this.c != null) {
            if (this.c instanceof cv) {
                ((cv) this.c).d();
            }
            this.c.a();
        }
    }

    @Override // android.app.Service
    public IBinder onBind(Intent intent) {
        return this.a;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
    }

    @Override // android.app.Service
    public void onDestroy() {
        super.onDestroy();
        d();
    }

    @Override // android.app.Service
    public void onStart(Intent intent, int i) {
        super.onStart(intent, i);
        Bundle bundleExtra = intent.getBundleExtra("com.fortumo.android.extra.SERVICE");
        if (bundleExtra != null) {
            this.e = new cy(this, bundleExtra);
            if (this.e.j() <= 0) {
                if (this.e.q() != null) {
                    b();
                    return;
                }
                return;
            }
            String str = "Service is DCB? " + (this.e.m() == 1);
            if (this.c != null) {
                d();
            }
            if (this.c == null) {
                if (this.e.m() == 1) {
                    this.c = new cv();
                } else if (this.e.m() == 2) {
                    eo.b("CMCC SDK is not included!");
                } else {
                    this.c = new dv();
                }
                this.c.a(this, bw.a(getApplicationContext()));
                this.c.a(this.e);
                this.c.a(this);
            }
            ew ewVarC = eu.c(this);
            this.c.a("mcc", Integer.toString(ewVarC.a));
            this.c.a("mnc", Integer.toString(ewVarC.b));
            try {
                if (this.i != null || TextUtils.isEmpty(this.e.q())) {
                    return;
                }
                this.i = new dh(this, this.e, new URI(this.e.q()), this);
                this.i.a();
            } catch (URISyntaxException e) {
            }
        }
    }
}
