package com.fortumo.android;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import java.io.IOException;
import java.net.URI;

/* JADX INFO: loaded from: classes.dex */
public final class ei extends ee {
    private ej c;
    private Bitmap d;
    private int e;

    public ei(Context context) {
        super(context);
    }

    public final void a(ej ejVar, int i, String str) {
        this.c = ejVar;
        this.d = null;
        this.e = i;
        b(new eh(URI.create(str), 13, 2500, 3, (byte) 0));
    }

    @Override // com.fortumo.android.ee
    protected final void a(ez ezVar) throws IOException {
        if (ezVar.a == null) {
            this.d = BitmapFactory.decodeStream(ezVar.b);
            if (this.d != null) {
                String str = "Width:" + this.d.getWidth() + " Height: " + this.d.getHeight();
            }
        }
        ezVar.b.close();
    }

    @Override // com.fortumo.android.ee
    protected final void b(ez ezVar) {
        try {
            if (this.c == null || this.d == null || ezVar.a != null) {
                return;
            }
            this.c.a(this.e, this.d);
        } catch (Exception e) {
            eo.a(e);
        }
    }
}
