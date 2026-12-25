package com.fortumo.android;

import java.io.DataInput;

/* JADX INFO: loaded from: classes.dex */
final class p extends k {
    String a;
    private byte b;
    private byte c;

    p() {
    }

    p(DataInput dataInput) {
        this.a = dataInput.readUTF();
        this.b = dataInput.readByte();
        this.c = dataInput.readByte();
    }

    public final String toString() {
        return "{name: " + this.a + ", blockId: " + ((int) this.b) + ", themeId: " + ((int) this.c);
    }
}
