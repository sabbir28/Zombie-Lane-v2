package com.fortumo.android;

import android.content.Context;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.URI;

/* JADX INFO: loaded from: classes.dex */
public final class dk extends ee {
    private final String c;
    private final String d;
    private final File e;
    private final File f;
    private String g;

    public dk(Context context, String str, String str2) {
        super(context);
        this.c = str;
        this.d = str2;
        this.f = context.getFileStreamPath(str + ".xml");
        this.e = context.getFileStreamPath(str + ".lock");
    }

    public final cy a(int i, int i2) throws Throwable {
        InputStream inputStream;
        Throwable th;
        Exception exc;
        ed edVar;
        cy cyVarA;
        InputStream inputStreamC = null;
        try {
            try {
                if (this.e.exists()) {
                    cyVarA = null;
                } else {
                    inputStreamC = c();
                    try {
                        fb fbVar = new fb(this.c, this.d, i, i2);
                        fbVar.a(this.g);
                        cyVarA = fbVar.a(inputStreamC);
                    } catch (ed e) {
                        edVar = e;
                        if (edVar.b()) {
                            a();
                            throw edVar;
                        }
                        throw edVar;
                    } catch (Exception e2) {
                        exc = e2;
                        eo.a("Exception while offline xml parsing occured:", exc);
                        a();
                        throw new ed(false, -1, "Unknown error while offline xml parsing occured.");
                    } catch (Throwable th2) {
                        inputStream = inputStreamC;
                        th = th2;
                        a(inputStream);
                        throw th;
                    }
                }
                a(inputStreamC);
                return cyVarA;
            } catch (ed e3) {
                edVar = e3;
            } catch (Exception e4) {
                exc = e4;
            } catch (Throwable th3) {
                inputStream = null;
                th = th3;
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    private InputStream c() {
        InputStream resourceAsStream;
        if (!this.f.exists() || !this.f.canRead()) {
            resourceAsStream = null;
        } else {
            String str = "Trying to load offline XML from cache file " + this.f.getAbsolutePath() + " ...";
            try {
                resourceAsStream = new FileInputStream(this.f);
            } catch (FileNotFoundException e) {
                resourceAsStream = null;
            }
        }
        if (resourceAsStream == null) {
            String str2 = "Trying to load offline XML from fortumo_res/xml/" + this.c + ".xml ...";
            resourceAsStream = dp.class.getResourceAsStream("/fortumo_res/xml/" + this.c + ".xml");
        }
        if (resourceAsStream == null) {
            return dp.class.getResourceAsStream("/fortumo_res/xml/service.xml");
        }
        return resourceAsStream;
    }

    private static void a(InputStream inputStream) {
        if (inputStream != null) {
            try {
                inputStream.close();
            } catch (IOException e) {
                eo.b("Error while closing input stream.", e);
            }
        }
    }

    public final boolean a() {
        try {
            this.e.createNewFile();
            return true;
        } catch (Exception e) {
            eo.a("Unexpected exception:", e);
            return false;
        }
    }

    public final void b() {
        boolean z = System.currentTimeMillis() - this.f.lastModified() > 604800000;
        if (this.e.exists() || !this.f.exists() || z) {
            a(new eh(URI.create(String.format("%s/%s/%s.%s.xml", "http://api.fortumo.com/api", "services/7", this.c, a(this.c, this.d))), 4, 10000, 5000, (byte) 0));
        }
    }

    @Override // com.fortumo.android.ee
    protected final void a(ez ezVar) throws IOException {
        super.a(ezVar);
        if (ezVar.b != null && ezVar.a == null) {
            FileOutputStream fileOutputStream = new FileOutputStream(this.f, false);
            a(ezVar.b, fileOutputStream);
            fileOutputStream.close();
            if (this.e.exists()) {
                this.e.delete();
            }
        }
    }

    private static void a(InputStream inputStream, OutputStream outputStream) throws IOException {
        byte[] bArr = new byte[2048];
        while (true) {
            int i = inputStream.read(bArr);
            if (i != -1) {
                outputStream.write(bArr, 0, i);
            } else {
                return;
            }
        }
    }

    public final void a(String str) {
        this.g = str;
    }
}
