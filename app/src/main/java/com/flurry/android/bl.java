package com.flurry.android;

import java.io.DataInput;
import java.io.DataOutput;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
final class bl {
    private static int a = 1;
    private final int b;
    private final long c;
    private final String d;
    private List<at> e;

    bl(long j, String str) {
        int i = a;
        a = i + 1;
        this.b = i;
        this.c = j;
        this.d = str;
        this.e = new ArrayList();
    }

    bl(DataInput dataInput) throws IOException {
        this.b = dataInput.readInt();
        this.c = dataInput.readLong();
        this.d = dataInput.readUTF();
        this.e = new ArrayList();
        short s = dataInput.readShort();
        for (short s2 = 0; s2 < s; s2 = (short) (s2 + 1)) {
            this.e.add(new at(dataInput));
        }
    }

    final void a(at atVar) {
        this.e.add(atVar);
    }

    final void a(DataOutput dataOutput) throws IOException {
        dataOutput.writeInt(this.b);
        dataOutput.writeLong(this.c);
        dataOutput.writeUTF(this.d);
        dataOutput.writeShort(this.e.size());
        Iterator<at> it = this.e.iterator();
        while (it.hasNext()) {
            it.next().a(dataOutput);
        }
    }

    final int a() {
        return this.b;
    }

    final String b() {
        return this.d;
    }

    final long c() {
        return this.c;
    }

    final List<at> d() {
        return this.e;
    }
}
