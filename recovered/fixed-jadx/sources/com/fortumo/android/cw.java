package com.fortumo.android;

import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
final class cw extends Thread {
    private /* synthetic */ df a;
    private /* synthetic */ cv b;

    cw(cv cvVar, df dfVar) {
        this.b = cvVar;
        this.a = dfVar;
    }

    /* JADX WARN: Code duplicated, block: B:67:0x0198 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:70:0x01a2 A[Catch: all -> 0x01db, TryCatch #6 {, blocks: (B:68:0x019a, B:70:0x01a2, B:71:0x01bd), top: B:98:0x019a }] */
    /* JADX WARN: Code duplicated, block: B:98:0x019a A[EXC_TOP_SPLITTER, SYNTHETIC] */
    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        boolean z = false;
        while (!isInterrupted() && this.b.f != null && this.b.f.k() > 0) {
            synchronized (this.a) {
                this.a.a(0);
                this.a.b(this.b.c);
            }
            bx bxVarL = this.b.f.l();
            String str = "Acting upon " + bxVarL.b();
            if (this.b.d != null && bxVarL.b().equalsIgnoreCase("start")) {
                ew ewVarC = eu.c(this.b.d);
                bxVarL.a(new cb("mcc", Integer.toString(ewVarC.a), true));
                bxVarL.a(new cb("mnc", Integer.toString(ewVarC.b), true));
            }
            if (bxVarL instanceof ca) {
                this.b.h = (ca) bxVarL;
                ca caVar = (ca) bxVarL;
                Set<String> setKeySet = this.b.l.keySet();
                synchronized (this.b.l) {
                    for (String str2 : setKeySet) {
                        if (caVar.a(str2) != null) {
                            caVar.a(new cb(str2, (String) this.b.l.get(str2), true));
                        }
                    }
                }
            }
            try {
                z = "confirm".equalsIgnoreCase(bxVarL.b()) ? true : z;
                try {
                    if ((bxVarL instanceof cd) && this.b.k != null) {
                        String str3 = "Waiting for trigger[" + bxVarL.b() + "][" + ((cd) bxVarL).e() + "]";
                        this.b.j.add((cd) bxVarL);
                        this.b.k.a(this.b.n);
                    } else if ((bxVarL instanceof ce) || (bxVarL instanceof by)) {
                        this.b.g.c();
                        bxVarL.a(this.b.f, this.a, this.b.e);
                        this.b.g.d();
                    } else {
                        bxVarL.a(this.b.f, this.a, this.b.e);
                    }
                    if (this.b.f != null && this.b.f.k() == 0 && !this.b.j.isEmpty()) {
                        synchronized (this.b.i) {
                            try {
                                this.b.i.wait();
                            } catch (InterruptedException e) {
                            }
                        }
                    }
                } catch (ed e2) {
                    z = z;
                    if (z) {
                        cv.e(this.b);
                    }
                    synchronized (this.a) {
                        if (z) {
                            if (this.b.m) {
                                this.a.a(0);
                                new Thread(new cx(this.b, this.b.f, this.a)).start();
                            }
                        }
                        this.b.g.b();
                    }
                }
            } catch (ed e3) {
            }
        }
        synchronized (this.a) {
            if (z) {
                if (this.b.m) {
                    this.a.a(0);
                    new Thread(new cx(this.b, this.b.f, this.a)).start();
                }
            }
        }
        this.b.g.b();
    }
}
