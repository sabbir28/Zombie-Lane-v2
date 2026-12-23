package com.fortumo.android;

import java.io.ByteArrayOutputStream;
import java.io.DataOutputStream;
import java.io.IOException;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
class f {
    private String a;
    private Map b;
    private long c;

    f() {
    }

    public f(String str, Map map, long j) {
        this.a = str;
        this.b = map;
        this.c = j;
    }

    public byte[] a() throws Throwable {
        DataOutputStream dataOutputStream;
        Throwable th;
        DataOutputStream dataOutputStream2;
        byte[] byteArray;
        try {
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            dataOutputStream = new DataOutputStream(byteArrayOutputStream);
            try {
                dataOutputStream.writeUTF(this.a);
                if (this.b == null) {
                    dataOutputStream.writeShort(0);
                } else {
                    dataOutputStream.writeShort(this.b.size());
                    for (Map.Entry entry : this.b.entrySet()) {
                        dataOutputStream.writeUTF(c.a((String) entry.getKey(), 255));
                        dataOutputStream.writeUTF(c.a((String) entry.getValue(), 255));
                    }
                }
                dataOutputStream.writeLong(this.c);
                dataOutputStream.writeLong(0L);
                dataOutputStream.flush();
                byteArray = byteArrayOutputStream.toByteArray();
                c.a(dataOutputStream);
            } catch (IOException e) {
                dataOutputStream2 = dataOutputStream;
                try {
                    byteArray = new byte[0];
                    c.a(dataOutputStream2);
                } catch (Throwable th2) {
                    th = th2;
                    dataOutputStream = dataOutputStream2;
                    c.a(dataOutputStream);
                    throw th;
                }
            } catch (Throwable th3) {
                th = th3;
                c.a(dataOutputStream);
                throw th;
            }
        } catch (IOException e2) {
            dataOutputStream2 = null;
        } catch (Throwable th4) {
            dataOutputStream = null;
            th = th4;
        }
        return byteArray;
    }
}
