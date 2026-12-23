package com.fortumo.android;

import java.io.DataInput;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class a extends k {
    long a;
    private byte[] b;

    a() {
    }

    a(DataInput dataInput) throws IOException {
        this.a = dataInput.readLong();
        dataInput.readInt();
        dataInput.readInt();
        dataInput.readUTF();
        this.b = new byte[dataInput.readInt()];
        dataInput.readFully(this.b);
    }
}
