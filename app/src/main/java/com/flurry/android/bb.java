package com.flurry.android;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
final class bb {
    private int a;
    private long b;
    private String c;
    private String d;
    private String e;

    public bb(int i, long j, String str, String str2, String str3) {
        this.a = i;
        this.b = j;
        this.c = str;
        this.d = str2;
        this.e = str3;
    }

    public final byte[] a() throws Throwable {
        DataOutputStream dataOutputStream;
        Throwable th;
        byte[] byteArray;
        try {
            try {
                ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                dataOutputStream = new DataOutputStream(byteArrayOutputStream);
                try {
                    dataOutputStream.writeShort(this.a);
                    dataOutputStream.writeLong(this.b);
                    dataOutputStream.writeUTF(this.c);
                    dataOutputStream.writeUTF(this.d);
                    dataOutputStream.writeUTF(this.e);
                    dataOutputStream.flush();
                    byteArray = byteArrayOutputStream.toByteArray();
                    ac.a(dataOutputStream);
                } catch (IOException e) {
                    byteArray = new byte[0];
                    ac.a(dataOutputStream);
                }
            } catch (IOException e2) {
                dataOutputStream = null;
            } catch (Throwable th2) {
                dataOutputStream = null;
                th = th2;
                ac.a(dataOutputStream);
                throw th;
            }
            return byteArray;
        } catch (Throwable th3) {
            th = th3;
            ac.a(dataOutputStream);
            throw th;
        }
    }

    public final String b() {
        return this.c;
    }
}
