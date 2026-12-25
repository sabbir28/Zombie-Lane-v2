package com.flurry.org.apache.avro.file;

import java.io.Closeable;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface SeekableInput extends Closeable {
    long length() throws IOException;

    int read(byte[] bArr, int i, int i2) throws IOException;

    void seek(long j) throws IOException;

    long tell() throws IOException;
}
