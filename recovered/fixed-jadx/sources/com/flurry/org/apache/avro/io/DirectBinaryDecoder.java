package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.util.ByteBufferInputStream;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
class DirectBinaryDecoder extends BinaryDecoder {
    private final byte[] buf = new byte[8];
    private ByteReader byteReader;
    private InputStream in;

    private class ByteReader {
        private ByteReader() {
        }

        public ByteBuffer read(ByteBuffer byteBuffer, int i) throws IOException {
            ByteBuffer byteBufferAllocate;
            if (byteBuffer == null || i > byteBuffer.capacity()) {
                byteBufferAllocate = ByteBuffer.allocate(i);
            } else {
                byteBufferAllocate = byteBuffer;
                byteBufferAllocate.clear();
            }
            DirectBinaryDecoder.this.doReadBytes(byteBufferAllocate.array(), byteBufferAllocate.position(), i);
            byteBufferAllocate.limit(i);
            return byteBufferAllocate;
        }
    }

    private class ReuseByteReader extends ByteReader {
        private final ByteBufferInputStream bbi;

        public ReuseByteReader(ByteBufferInputStream byteBufferInputStream) {
            super();
            this.bbi = byteBufferInputStream;
        }

        @Override // com.flurry.org.apache.avro.io.DirectBinaryDecoder.ByteReader
        public ByteBuffer read(ByteBuffer byteBuffer, int i) throws IOException {
            return byteBuffer != null ? super.read(byteBuffer, i) : this.bbi.readBuffer(i);
        }
    }

    DirectBinaryDecoder(InputStream inputStream) {
        configure(inputStream);
    }

    DirectBinaryDecoder configure(InputStream inputStream) {
        this.in = inputStream;
        this.byteReader = inputStream instanceof ByteBufferInputStream ? new ReuseByteReader((ByteBufferInputStream) inputStream) : new ByteReader();
        return this;
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder
    protected void doReadBytes(byte[] bArr, int i, int i2) throws IOException {
        while (true) {
            int i3 = this.in.read(bArr, i, i2);
            if (i3 == i2 || i2 == 0) {
                return;
            }
            if (i3 < 0) {
                throw new EOFException();
            }
            i += i3;
            i2 -= i3;
        }
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder
    protected void doSkipBytes(long j) throws IOException {
        while (j > 0) {
            long jSkip = this.in.skip(j);
            if (jSkip <= 0) {
                throw new EOFException();
            }
            j -= jSkip;
        }
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder
    public InputStream inputStream() {
        return this.in;
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder
    public boolean isEnd() throws IOException {
        throw new UnsupportedOperationException();
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder, com.flurry.org.apache.avro.io.Decoder
    public boolean readBoolean() throws IOException {
        int i = this.in.read();
        if (i < 0) {
            throw new EOFException();
        }
        return i == 1;
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder, com.flurry.org.apache.avro.io.Decoder
    public ByteBuffer readBytes(ByteBuffer byteBuffer) throws IOException {
        return this.byteReader.read(byteBuffer, readInt());
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder, com.flurry.org.apache.avro.io.Decoder
    public double readDouble() throws IOException {
        doReadBytes(this.buf, 0, 8);
        return Double.longBitsToDouble((((long) this.buf[0]) & 255) | ((((long) this.buf[1]) & 255) << 8) | ((((long) this.buf[2]) & 255) << 16) | ((((long) this.buf[3]) & 255) << 24) | ((((long) this.buf[4]) & 255) << 32) | ((((long) this.buf[5]) & 255) << 40) | ((((long) this.buf[6]) & 255) << 48) | ((((long) this.buf[7]) & 255) << 56));
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder, com.flurry.org.apache.avro.io.Decoder
    public float readFloat() throws IOException {
        doReadBytes(this.buf, 0, 4);
        return Float.intBitsToFloat((this.buf[0] & 255) | ((this.buf[1] & 255) << 8) | ((this.buf[2] & 255) << 16) | ((this.buf[3] & 255) << 24));
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder, com.flurry.org.apache.avro.io.Decoder
    public int readInt() throws IOException {
        int i = 0;
        int i2 = 0;
        do {
            int i3 = this.in.read();
            if (i3 < 0) {
                throw new EOFException();
            }
            i |= (i3 & 127) << i2;
            if ((i3 & 128) == 0) {
                return (i >>> 1) ^ (-(i & 1));
            }
            i2 += 7;
        } while (i2 < 32);
        throw new IOException("Invalid int encoding");
    }

    @Override // com.flurry.org.apache.avro.io.BinaryDecoder, com.flurry.org.apache.avro.io.Decoder
    public long readLong() throws IOException {
        long j = 0;
        int i = 0;
        do {
            int i2 = this.in.read();
            if (i2 < 0) {
                throw new EOFException();
            }
            j |= (((long) i2) & 127) << i;
            if ((i2 & 128) == 0) {
                return (j >>> 1) ^ (-(1 & j));
            }
            i += 7;
        } while (i < 64);
        throw new IOException("Invalid long encoding");
    }
}
