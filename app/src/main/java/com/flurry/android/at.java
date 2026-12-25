package com.flurry.android;

import java.io.DataInput;
import java.io.DataOutput;
import java.io.IOException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
final class at {
    private static List<String> a = Arrays.asList("requested", "filled", "unfilled", "rendered", "clicked", "videoStart", "videoCompleted", "videoProgressed", "sentToUrl", "adClosed", "adWillClose", "renderFailed", "requestAdComponents");
    private final String b;
    private final boolean c;
    private final long d;
    private final Map<String, String> e;

    at(String str, boolean z, long j, Map<String, String> map) {
        if (!a.contains(str)) {
            bm.a("FlurryAgent", "AdEvent initialized with unrecognized type: " + str);
        }
        this.b = str;
        this.c = z;
        this.d = j;
        if (map == null) {
            this.e = new HashMap();
        } else {
            this.e = map;
        }
    }

    at(DataInput dataInput) throws IOException {
        this.b = dataInput.readUTF();
        this.c = dataInput.readBoolean();
        this.d = dataInput.readLong();
        this.e = new HashMap();
        short s = dataInput.readShort();
        for (short s2 = 0; s2 < s; s2 = (short) (s2 + 1)) {
            this.e.put(dataInput.readUTF(), dataInput.readUTF());
        }
    }

    final void a(DataOutput dataOutput) throws IOException {
        dataOutput.writeUTF(this.b);
        dataOutput.writeBoolean(this.c);
        dataOutput.writeLong(this.d);
        dataOutput.writeShort(this.e.size());
        for (Map.Entry<String, String> entry : this.e.entrySet()) {
            dataOutput.writeUTF(entry.getKey());
            dataOutput.writeUTF(entry.getValue());
        }
    }

    final String a() {
        return this.b;
    }

    final boolean b() {
        return this.c;
    }

    final long c() {
        return this.d;
    }

    final Map<String, String> d() {
        return this.e;
    }
}
