package com.fortumo.android;

import java.io.DataInput;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
final class x extends k {
    long a;
    String b;
    long c;
    byte[] d;

    x() {
    }

    x(DataInput dataInput) throws IOException {
        this.a = dataInput.readLong();
        dataInput.readLong();
        this.b = dataInput.readUTF();
        dataInput.readUTF();
        this.c = dataInput.readLong();
        Long.valueOf(dataInput.readLong());
        this.d = new byte[dataInput.readUnsignedByte()];
        dataInput.readFully(this.d);
    }

    private static String a(byte[] bArr) {
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < bArr.length; i++) {
            int i2 = (bArr[i] >> 4) & 15;
            if (i2 < 10) {
                sb.append((char) (i2 + 48));
            } else {
                sb.append((char) ((i2 + 65) - 10));
            }
            int i3 = bArr[i] & 15;
            if (i3 < 10) {
                sb.append((char) (i3 + 48));
            } else {
                sb.append((char) ((i3 + 65) - 10));
            }
        }
        return sb.toString();
    }

    public final String toString() {
        return "ad {id=" + this.a + ", name='" + this.b + "', cookie: '" + a(this.d) + "'}";
    }
}
