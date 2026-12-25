package com.fortumo.android;

import java.io.DataInput;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
final class n extends k {
    byte a;

    n() {
    }

    n(DataInput dataInput) throws IOException {
        this.a = dataInput.readByte();
        dataInput.readUTF();
        dataInput.readLong();
        dataInput.readLong();
        dataInput.readUTF();
        dataInput.readUnsignedShort();
        dataInput.readInt();
        dataInput.readUTF();
        dataInput.readUnsignedShort();
        dataInput.readInt();
        dataInput.readUTF();
        dataInput.readUnsignedShort();
        dataInput.readInt();
    }
}
