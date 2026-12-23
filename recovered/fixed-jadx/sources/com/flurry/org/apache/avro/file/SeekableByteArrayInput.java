package com.flurry.org.apache.avro.file;

import java.io.ByteArrayInputStream;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class SeekableByteArrayInput extends ByteArrayInputStream implements SeekableInput {
    public SeekableByteArrayInput(byte[] bArr) {
        super(bArr);
    }

    @Override // com.flurry.org.apache.avro.file.SeekableInput
    public long length() throws IOException {
        return this.count;
    }

    @Override // com.flurry.org.apache.avro.file.SeekableInput
    public void seek(long j) throws IOException {
        reset();
        skip(j);
    }

    @Override // com.flurry.org.apache.avro.file.SeekableInput
    public long tell() throws IOException {
        return this.pos;
    }
}
