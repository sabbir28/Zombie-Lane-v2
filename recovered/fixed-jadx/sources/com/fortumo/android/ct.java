package com.fortumo.android;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import com.tapjoy.TapjoyConstants;
import java.util.Hashtable;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class ct implements dl {
    protected static List b = new LinkedList();
    protected SQLiteDatabase c;
    protected Context d;
    protected cy f;
    protected volatile ca h;
    private bw j;
    private Thread i = null;
    protected Thread a = null;
    protected dm e = null;
    protected em g = new em(180000);

    static /* synthetic */ void a(df dfVar, cy cyVar) {
        Hashtable hashtable = new Hashtable();
        int iF = dfVar.f();
        hashtable.put("time", String.valueOf(10 * ((System.currentTimeMillis() - dfVar.o()) / TapjoyConstants.TIMER_INCREMENT)));
        hashtable.put("Double opt-in", Boolean.toString(dfVar.k() != 0));
        hashtable.put("service id", cyVar.b());
        if (dfVar.k() != 0) {
            if (iF == 2 && dfVar.k() == 3) {
                hashtable.put("Double opt-in status", Integer.toString(0));
            } else {
                hashtable.put("Double opt-in status", Integer.toString(dfVar.k()));
            }
        }
        if (cyVar != null) {
            switch (cyVar.m()) {
                case 0:
                    hashtable.put("billing type", "mt");
                    break;
                case 1:
                    hashtable.put("billing type", "dcb");
                    break;
                case 2:
                    hashtable.put("billing type", "cmcc");
                    break;
            }
        }
        switch (iF) {
            case 1:
                aa.a("Purchase pending", hashtable);
                break;
            case 2:
                aa.a("Purchase successful", hashtable);
                break;
            case 3:
                aa.a("Purchase failed", hashtable);
                break;
        }
    }

    @Override // com.fortumo.android.dl
    public final void a() {
        c();
        if (this.h != null) {
            this.h.d();
        }
        try {
            this.g.b();
            if (this.a != null) {
                this.a.interrupt();
            }
            if (this.i != null) {
                this.i.interrupt();
                this.i.join(500L);
            }
        } catch (Exception e) {
        }
        this.j.b();
        this.d = null;
    }

    @Override // com.fortumo.android.dl
    public final void a(Context context, bw bwVar) {
        this.j = bwVar;
        this.d = context;
        if (this.c == null || !this.c.isOpen()) {
            this.c = bwVar.a();
        }
        b();
    }

    @Override // com.fortumo.android.dl
    public final void a(cy cyVar) {
        String str = "BasePaymentProcessor.setService " + (cyVar == null ? null : cyVar.b());
        this.f = cyVar;
    }

    @Override // com.fortumo.android.dl
    public void a(df dfVar) {
        synchronized (b) {
            b.add(dfVar);
        }
        if (this.i != null) {
            this.i.isAlive();
        }
        if (this.f != null) {
            this.g = new em(this.f.x() * 1000);
        } else {
            this.g = new em(180000L);
        }
        this.i = new Thread(new cu(this, dfVar));
        this.i.start();
    }

    @Override // com.fortumo.android.dl
    public final void a(dm dmVar) {
        this.e = dmVar;
    }

    protected abstract void b();

    protected abstract void c();
}
