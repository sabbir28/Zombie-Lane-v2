package com.flurry.org.apache.avro.util;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.ByteBuffer;
import java.util.Iterator;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class ByteBufferOutputStream extends OutputStream {
    public static final int BUFFER_SIZE = 8192;
    private List<ByteBuffer> buffers;

    public ByteBufferOutputStream() {
        reset();
    }

    public void append(List<ByteBuffer> list) {
        for (ByteBuffer byteBuffer : list) {
            byteBuffer.position(byteBuffer.limit());
        }
        this.buffers.addAll(list);
    }

    public List<ByteBuffer> getBufferList() {
        List<ByteBuffer> list = this.buffers;
        reset();
        Iterator<ByteBuffer> it = list.iterator();
        while (it.hasNext()) {
            it.next().flip();
        }
        return list;
    }

    public void prepend(List<ByteBuffer> list) {
        for (ByteBuffer byteBuffer : list) {
            byteBuffer.position(byteBuffer.limit());
        }
        this.buffers.addAll(0, list);
    }

    public void reset() {
        this.buffers = new LinkedList();
        this.buffers.add(ByteBuffer.allocate(8192));
    }

    @Override // java.io.OutputStream
    public void write(int i) {
        ByteBuffer byteBufferAllocate = this.buffers.get(this.buffers.size() - 1);
        if (byteBufferAllocate.remaining() < 1) {
            byteBufferAllocate = ByteBuffer.allocate(8192);
            this.buffers.add(byteBufferAllocate);
        }
        byteBufferAllocate.put((byte) i);
    }

    public void write(ByteBuffer byteBuffer) {
        this.buffers.add(byteBuffer);
    }

    @Override // java.io.OutputStream
    public void write(byte[] bArr, int i, int i2) {
        ByteBuffer byteBufferAllocate = this.buffers.get(this.buffers.size() - 1);
        int iRemaining = byteBufferAllocate.remaining();
        while (i2 > iRemaining) {
            byteBufferAllocate.put(bArr, i, iRemaining);
            i2 -= iRemaining;
            i += iRemaining;
            byteBufferAllocate = ByteBuffer.allocate(8192);
            this.buffers.add(byteBufferAllocate);
            iRemaining = byteBufferAllocate.remaining();
        }
        byteBufferAllocate.put(bArr, i, i2);
    }

    public void writeBuffer(ByteBuffer byteBuffer) throws IOException {
        if (byteBuffer.remaining() < 8192) {
            write(byteBuffer.array(), byteBuffer.position(), byteBuffer.remaining());
            return;
        }
        ByteBuffer byteBufferDuplicate = byteBuffer.duplicate();
        byteBufferDuplicate.position(byteBuffer.limit());
        this.buffers.add(byteBufferDuplicate);
    }
}
