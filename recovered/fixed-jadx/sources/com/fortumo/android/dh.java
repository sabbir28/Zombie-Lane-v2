package com.fortumo.android;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import java.io.IOException;
import java.net.URI;

/* JADX INFO: loaded from: classes.dex */
public final class dh extends ee {
    private dj c;
    private cz[] d;
    private cy e;
    private URI f;
    private Object g;
    private volatile boolean h;

    public dh(Context context, cy cyVar, URI uri, dj djVar) {
        super(context);
        this.g = new Object();
        this.h = false;
        this.e = cyVar;
        this.f = uri;
        this.c = djVar;
        this.d = null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void b() {
        if (this.c != null) {
            if (this.d != null) {
                this.c.b(this.d);
            } else {
                this.c.c();
            }
        }
    }

    public final void a() {
        synchronized (this.g) {
            if (this.d != null) {
                new Handler(Looper.getMainLooper()).post(new di(this));
            } else if (!this.h) {
                b(new eh(this.f, 13, 2500, 3, (byte) 0));
                this.h = true;
            }
        }
    }

    @Override // com.fortumo.android.ee
    protected final void a(ez ezVar) throws IOException {
        super.a(ezVar);
        cz[] czVarArrA = new ep(this.b, this.e).a(ezVar.b);
        ezVar.b.close();
        synchronized (this.g) {
            if (czVarArrA != null) {
                this.d = czVarArrA;
                this.h = false;
            }
        }
    }

    @Override // com.fortumo.android.ee
    protected final void b(ez ezVar) {
        b();
    }
}
