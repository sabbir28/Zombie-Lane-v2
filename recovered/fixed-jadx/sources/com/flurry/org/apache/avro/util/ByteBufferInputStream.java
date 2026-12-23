package com.flurry.org.apache.avro.util;

import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ByteBufferInputStream extends InputStream {
    private List<ByteBuffer> buffers;
    private int current;

    public ByteBufferInputStream(List<ByteBuffer> list) {
        this.buffers = list;
    }

    private ByteBuffer getBuffer() throws IOException {
        while (this.current < this.buffers.size()) {
            ByteBuffer byteBuffer = this.buffers.get(this.current);
            if (byteBuffer.hasRemaining()) {
                return byteBuffer;
            }
            this.current++;
        }
        throw new EOFException();
    }

    @Override // java.io.InputStream
    public int read() throws IOException {
        return getBuffer().get() & 255;
    }

    @Override // java.io.InputStream
    public int read(byte[] bArr, int i, int i2) throws IOException {
        if (i2 == 0) {
            return 0;
        }
        ByteBuffer buffer = getBuffer();
        int iRemaining = buffer.remaining();
        if (i2 > iRemaining) {
            buffer.get(bArr, i, iRemaining);
            return iRemaining;
        }
        buffer.get(bArr, i, i2);
        return i2;
    }

    public ByteBuffer readBuffer(int i) throws IOException {
        if (i == 0) {
            return ByteBuffer.allocate(0);
        }
        ByteBuffer buffer = getBuffer();
        if (buffer.remaining() == i) {
            this.current++;
            return buffer;
        }
        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i);
        int i2 = 0;
        while (i2 < i) {
            i2 += read(byteBufferAllocate.array(), i2, i - i2);
        }
        return byteBufferAllocate;
    }
}
