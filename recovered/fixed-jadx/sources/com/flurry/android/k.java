package com.flurry.android;

import android.os.AsyncTask;
import java.io.DataInputStream;
import java.io.FileInputStream;

/* JADX INFO: loaded from: classes.dex */
final class k extends AsyncTask<Void, Void, Void> {
    private /* synthetic */ bo a;

    k(bo boVar) {
        this.a = boVar;
    }

    private Void a() {
        DataInputStream dataInputStream;
        try {
            try {
                if (this.a.l.exists()) {
                    try {
                        dataInputStream = new DataInputStream(new FileInputStream(this.a.l));
                        try {
                            if (dataInputStream.readUnsignedShort() == 46586) {
                                this.a.a(dataInputStream);
                            }
                            ac.a(dataInputStream);
                        } catch (Throwable th) {
                            th = th;
                            bm.b(bo.a, "Error when loading persistent file", th);
                            ac.a(dataInputStream);
                        }
                    } catch (Throwable th2) {
                        th = th2;
                        dataInputStream = null;
                    }
                    try {
                        if (this.a.k || !this.a.l.delete()) {
                        }
                    } catch (Throwable th3) {
                        bm.b(bo.a, "", th3);
                    }
                }
            } catch (Throwable th4) {
                th = th4;
            }
        } catch (Throwable th5) {
            th5.printStackTrace();
        }
        return null;
    }

    @Override // android.os.AsyncTask
    protected final /* bridge */ /* synthetic */ Void doInBackground(Void[] voidArr) {
        return a();
    }
}
