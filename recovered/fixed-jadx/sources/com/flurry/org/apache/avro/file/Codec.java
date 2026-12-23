package com.flurry.org.apache.avro.file;

import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
abstract class Codec {
    Codec() {
    }

    abstract ByteBuffer compress(ByteBuffer byteBuffer) throws IOException;

    abstract ByteBuffer decompress(ByteBuffer byteBuffer) throws IOException;

    public abstract boolean equals(Object obj);

    abstract String getName();

    public abstract int hashCode();

    public String toString() {
        return getName();
    }
}
