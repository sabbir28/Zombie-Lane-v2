package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.util.Utf8;
import java.io.EOFException;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class BinaryDecoder extends Decoder {
    private ByteSource source = null;
    private byte[] buf = null;
    private int minPos = 0;
    private int pos = 0;
    private int limit = 0;
    private final Utf8 scratchUtf8 = new Utf8();

    static class BufferAccessor {
        private byte[] buf;
        private final BinaryDecoder decoder;
        boolean detached;
        private int limit;
        private int pos;

        private BufferAccessor(BinaryDecoder binaryDecoder) {
            this.detached = false;
            this.decoder = binaryDecoder;
        }

        void detach() {
            this.buf = this.decoder.buf;
            this.pos = this.decoder.pos;
            this.limit = this.decoder.limit;
            this.detached = true;
        }

        byte[] getBuf() {
            return this.detached ? this.buf : this.decoder.buf;
        }

        int getLim() {
            return this.detached ? this.limit : this.decoder.limit;
        }

        int getPos() {
            return this.detached ? this.pos : this.decoder.pos;
        }

        void setBuf(byte[] bArr, int i, int i2) {
            if (this.detached) {
                this.buf = bArr;
                this.limit = i + i2;
                this.pos = i;
            } else {
                this.decoder.buf = bArr;
                this.decoder.limit = i + i2;
                this.decoder.pos = i;
                this.decoder.minPos = i;
            }
        }

        void setLimit(int i) {
            if (this.detached) {
                this.limit = i;
            } else {
                this.decoder.limit = i;
            }
        }

        void setPos(int i) {
            if (this.detached) {
                this.pos = i;
            } else {
                this.decoder.pos = i;
            }
        }
    }

    private static class ByteArrayByteSource extends ByteSource {
        private boolean compacted;
        private byte[] data;
        private int max;
        private int position;

        private ByteArrayByteSource(byte[] bArr, int i, int i2) {
            this.compacted = false;
            if (bArr.length >= 16 && i2 >= 16) {
                this.data = bArr;
                this.position = i;
                this.max = i + i2;
            } else {
                this.data = new byte[16];
                System.arraycopy(bArr, i, this.data, 0, i2);
                this.position = 0;
                this.max = i2;
            }
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected void attach(int i, BinaryDecoder binaryDecoder) {
            binaryDecoder.buf = this.data;
            binaryDecoder.pos = this.position;
            binaryDecoder.minPos = this.position;
            binaryDecoder.limit = this.max;
            this.ba = new BufferAccessor();
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.ba.setPos(this.ba.getLim());
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected void compactAndFill(byte[] bArr, int i, int i2, int i3) throws IOException {
            if (this.compacted) {
                return;
            }
            byte[] bArr2 = new byte[i3 + 16];
            System.arraycopy(bArr, i, bArr2, 0, i3);
            this.ba.setBuf(bArr2, 0, i3);
            this.compacted = true;
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        public boolean isEof() {
            return this.ba.getLim() - this.ba.getPos() == 0;
        }

        @Override // java.io.InputStream
        public int read() throws IOException {
            this.max = this.ba.getLim();
            this.position = this.ba.getPos();
            if (this.position >= this.max) {
                return -1;
            }
            byte[] buf = this.ba.getBuf();
            int i = this.position;
            this.position = i + 1;
            int i2 = buf[i] & 255;
            this.ba.setPos(this.position);
            return i2;
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected void readRaw(byte[] bArr, int i, int i2) throws IOException {
            if (tryReadRaw(bArr, i, i2) < i2) {
                throw new EOFException();
            }
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected void skipSourceBytes(long j) throws IOException {
            if (trySkipBytes(j) < j) {
                throw new EOFException();
            }
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected int tryReadRaw(byte[] bArr, int i, int i2) throws IOException {
            return 0;
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected long trySkipBytes(long j) throws IOException {
            this.max = this.ba.getLim();
            this.position = this.ba.getPos();
            long j2 = this.max - this.position;
            if (j2 >= j) {
                this.position = (int) (((long) this.position) + j);
                this.ba.setPos(this.position);
                return j;
            }
            this.position = (int) (((long) this.position) + j2);
            this.ba.setPos(this.position);
            return j2;
        }
    }

    static abstract class ByteSource extends InputStream {
        protected BufferAccessor ba;

        protected ByteSource() {
        }

        protected void attach(int i, BinaryDecoder binaryDecoder) {
            binaryDecoder.buf = new byte[i];
            binaryDecoder.pos = 0;
            binaryDecoder.minPos = 0;
            binaryDecoder.limit = 0;
            this.ba = new BufferAccessor();
        }

        @Override // java.io.InputStream
        public int available() throws IOException {
            return this.ba.getLim() - this.ba.getPos();
        }

        protected void compactAndFill(byte[] bArr, int i, int i2, int i3) throws IOException {
            System.arraycopy(bArr, i, bArr, i2, i3);
            this.ba.setPos(i2);
            this.ba.setLimit(i3 + tryReadRaw(bArr, i2 + i3, bArr.length - i3));
        }

        protected void detach() {
            this.ba.detach();
        }

        abstract boolean isEof();

        @Override // java.io.InputStream
        public int read(byte[] bArr, int i, int i2) throws IOException {
            int lim = this.ba.getLim();
            int pos = this.ba.getPos();
            byte[] buf = this.ba.getBuf();
            int i3 = lim - pos;
            if (i3 >= i2) {
                System.arraycopy(buf, pos, bArr, i, i2);
                this.ba.setPos(pos + i2);
                return i2;
            }
            System.arraycopy(buf, pos, bArr, i, i3);
            this.ba.setPos(pos + i3);
            int iTryReadRaw = i3 + tryReadRaw(bArr, i + i3, i2 - i3);
            if (iTryReadRaw == 0) {
                return -1;
            }
            return iTryReadRaw;
        }

        protected abstract void readRaw(byte[] bArr, int i, int i2) throws IOException;

        @Override // java.io.InputStream
        public long skip(long j) throws IOException {
            int lim = this.ba.getLim();
            int pos = this.ba.getPos();
            int i = lim - pos;
            if (i <= j) {
                this.ba.setPos(lim);
                return trySkipBytes(j - ((long) i)) + ((long) i);
            }
            this.ba.setPos((int) (((long) pos) + j));
            return j;
        }

        protected abstract void skipSourceBytes(long j) throws IOException;

        protected abstract int tryReadRaw(byte[] bArr, int i, int i2) throws IOException;

        protected abstract long trySkipBytes(long j) throws IOException;
    }

    private static class InputStreamByteSource extends ByteSource {
        private InputStream in;
        protected boolean isEof;

        private InputStreamByteSource(InputStream inputStream) {
            this.isEof = false;
            this.in = inputStream;
        }

        @Override // java.io.InputStream, java.io.Closeable, java.lang.AutoCloseable
        public void close() throws IOException {
            this.in.close();
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        public boolean isEof() {
            return this.isEof;
        }

        @Override // java.io.InputStream
        public int read() throws IOException {
            if (this.ba.getLim() - this.ba.getPos() == 0) {
                return this.in.read();
            }
            int pos = this.ba.getPos();
            int i = this.ba.getBuf()[pos] & 255;
            this.ba.setPos(pos + 1);
            return i;
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected void readRaw(byte[] bArr, int i, int i2) throws IOException {
            while (i2 > 0) {
                int i3 = this.in.read(bArr, i, i2);
                if (i3 < 0) {
                    this.isEof = true;
                    throw new EOFException();
                }
                i2 -= i3;
                i += i3;
            }
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected void skipSourceBytes(long j) throws IOException {
            boolean z = false;
            while (j > 0) {
                long jSkip = this.in.skip(j);
                if (jSkip > 0) {
                    j -= jSkip;
                } else {
                    if (jSkip != 0) {
                        this.isEof = true;
                        throw new EOFException();
                    }
                    if (z) {
                        this.isEof = true;
                        throw new EOFException();
                    }
                    z = true;
                }
            }
        }

        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected int tryReadRaw(byte[] bArr, int i, int i2) throws IOException {
            int i3 = i2;
            while (i3 > 0) {
                try {
                    int i4 = this.in.read(bArr, i, i3);
                    if (i4 < 0) {
                        this.isEof = true;
                        break;
                    }
                    i3 -= i4;
                    i += i4;
                } catch (EOFException e) {
                    this.isEof = true;
                }
            }
            return i2 - i3;
        }

        /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:18:0x0028 -> B:12:0x001e). Please report as a decompilation issue!!! */
        @Override // com.flurry.org.apache.avro.io.BinaryDecoder.ByteSource
        protected long trySkipBytes(long j) throws IOException {
            long j2 = j;
            boolean z = false;
            while (j2 > 0) {
                try {
                    long jSkip = this.in.skip(j);
                    if (jSkip <= 0) {
                        if (jSkip != 0) {
                            this.isEof = true;
                            break;
                        }
                        if (z) {
                            this.isEof = true;
                            break;
                        }
                        z = true;
                    } else {
                        j2 -= jSkip;
                    }
                } catch (EOFException e) {
                    this.isEof = true;
                }
            }
            return j - j2;
        }
    }

    protected BinaryDecoder() {
    }

    BinaryDecoder(InputStream inputStream, int i) {
        configure(inputStream, i);
    }

    BinaryDecoder(byte[] bArr, int i, int i2) {
        configure(bArr, i, i2);
    }

    private void configureSource(int i, ByteSource byteSource) {
        if (this.source != null) {
            this.source.detach();
        }
        byteSource.attach(i, this);
        this.source = byteSource;
    }

    private long doSkipItems() throws IOException {
        int i = readInt();
        while (true) {
            long j = i;
            if (j >= 0) {
                return j;
            }
            doSkipBytes(readLong());
            i = readInt();
        }
    }

    private void ensureBounds(int i) throws IOException {
        int i2 = this.limit - this.pos;
        if (i2 < i) {
            this.source.compactAndFill(this.buf, this.pos, this.minPos, i2);
        }
    }

    private long innerLongDecode(long j) throws IOException {
        int i = 1;
        int i2 = this.buf[this.pos] & 255;
        long j2 = j ^ ((((long) i2) & 127) << 28);
        if (i2 > 127) {
            int i3 = 1 + 1;
            int i4 = this.buf[this.pos + 1] & 255;
            j2 ^= (((long) i4) & 127) << 35;
            if (i4 > 127) {
                i = i3 + 1;
                int i5 = this.buf[this.pos + 2] & 255;
                j2 ^= (((long) i5) & 127) << 42;
                if (i5 > 127) {
                    i++;
                    int i6 = this.buf[this.pos + 3] & 255;
                    j2 ^= (((long) i6) & 127) << 49;
                    if (i6 > 127) {
                        i++;
                        int i7 = this.buf[this.pos + 4] & 255;
                        j2 ^= (((long) i7) & 127) << 56;
                        if (i7 > 127) {
                            i++;
                            int i8 = this.buf[this.pos + 5] & 255;
                            j2 ^= (((long) i8) & 127) << 63;
                            if (i8 > 127) {
                                throw new IOException("Invalid long encoding");
                            }
                        }
                    }
                }
            } else {
                i = i3;
            }
        }
        this.pos += i;
        return j2;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long arrayNext() throws IOException {
        return doReadItemCount();
    }

    BinaryDecoder configure(InputStream inputStream, int i) {
        configureSource(i, new InputStreamByteSource(inputStream));
        return this;
    }

    BinaryDecoder configure(byte[] bArr, int i, int i2) {
        configureSource(8192, new ByteArrayByteSource(bArr, i, i2));
        return this;
    }

    protected void doReadBytes(byte[] bArr, int i, int i2) throws IOException {
        int i3 = this.limit - this.pos;
        if (i2 <= i3) {
            System.arraycopy(this.buf, this.pos, bArr, i, i2);
            this.pos += i2;
        } else {
            System.arraycopy(this.buf, this.pos, bArr, i, i3);
            this.pos = this.limit;
            this.source.readRaw(bArr, i + i3, i2 - i3);
        }
    }

    protected long doReadItemCount() throws IOException {
        long j = readLong();
        if (j >= 0) {
            return j;
        }
        readLong();
        return -j;
    }

    protected void doSkipBytes(long j) throws IOException {
        int i = this.limit - this.pos;
        if (j <= i) {
            this.pos = (int) (((long) this.pos) + j);
            return;
        }
        this.pos = 0;
        this.limit = 0;
        this.source.skipSourceBytes(j - ((long) i));
    }

    BufferAccessor getBufferAccessor() {
        return new BufferAccessor();
    }

    public InputStream inputStream() {
        return this.source;
    }

    public boolean isEnd() throws IOException {
        if (this.limit - this.pos > 0) {
            return false;
        }
        if (this.source.isEof()) {
            return true;
        }
        int iTryReadRaw = this.source.tryReadRaw(this.buf, 0, this.buf.length);
        this.pos = 0;
        this.limit = iTryReadRaw;
        return iTryReadRaw == 0;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long mapNext() throws IOException {
        return doReadItemCount();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long readArrayStart() throws IOException {
        return doReadItemCount();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public boolean readBoolean() throws IOException {
        if (this.limit == this.pos) {
            this.limit = this.source.tryReadRaw(this.buf, 0, this.buf.length);
            this.pos = 0;
            if (this.limit == 0) {
                throw new EOFException();
            }
        }
        byte[] bArr = this.buf;
        int i = this.pos;
        this.pos = i + 1;
        return (bArr[i] & 255) == 1;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public ByteBuffer readBytes(ByteBuffer byteBuffer) throws IOException {
        ByteBuffer byteBufferAllocate;
        int i = readInt();
        if (byteBuffer == null || i > byteBuffer.capacity()) {
            byteBufferAllocate = ByteBuffer.allocate(i);
        } else {
            byteBufferAllocate = byteBuffer;
            byteBufferAllocate.clear();
        }
        doReadBytes(byteBufferAllocate.array(), byteBufferAllocate.position(), i);
        byteBufferAllocate.limit(i);
        return byteBufferAllocate;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public double readDouble() throws IOException {
        ensureBounds(8);
        int i = (this.buf[this.pos] & 255) | ((this.buf[this.pos + 1] & 255) << 8) | ((this.buf[this.pos + 2] & 255) << 16) | ((this.buf[this.pos + 3] & 255) << 24);
        int i2 = 1 + 1 + 1 + 1 + 1 + 1 + 1 + 1;
        int i3 = (this.buf[this.pos + 4] & 255) | ((this.buf[this.pos + 5] & 255) << 8) | ((this.buf[this.pos + 6] & 255) << 16) | ((this.buf[this.pos + 7] & 255) << 24);
        if (this.pos + 8 > this.limit) {
            throw new EOFException();
        }
        this.pos += 8;
        return Double.longBitsToDouble((((long) i) & 4294967295L) | (((long) i3) << 32));
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public int readEnum() throws IOException {
        return readInt();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void readFixed(byte[] bArr, int i, int i2) throws IOException {
        doReadBytes(bArr, i, i2);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public float readFloat() throws IOException {
        ensureBounds(4);
        int i = 1 + 1 + 1 + 1;
        int i2 = (this.buf[this.pos] & 255) | ((this.buf[this.pos + 1] & 255) << 8) | ((this.buf[this.pos + 2] & 255) << 16) | ((this.buf[this.pos + 3] & 255) << 24);
        if (this.pos + 4 > this.limit) {
            throw new EOFException();
        }
        this.pos += 4;
        return Float.intBitsToFloat(i2);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public int readIndex() throws IOException {
        return readInt();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public int readInt() throws IOException {
        ensureBounds(5);
        int i = 1;
        int i2 = this.buf[this.pos] & 255;
        int i3 = i2 & 127;
        if (i2 > 127) {
            int i4 = 1 + 1;
            int i5 = this.buf[this.pos + 1] & 255;
            i3 ^= (i5 & 127) << 7;
            if (i5 > 127) {
                i = i4 + 1;
                int i6 = this.buf[this.pos + 2] & 255;
                i3 ^= (i6 & 127) << 14;
                if (i6 > 127) {
                    i++;
                    int i7 = this.buf[this.pos + 3] & 255;
                    i3 ^= (i7 & 127) << 21;
                    if (i7 > 127) {
                        i++;
                        int i8 = this.buf[this.pos + 4] & 255;
                        i3 ^= (i8 & 127) << 28;
                        if (i8 > 127) {
                            throw new IOException("Invalid int encoding");
                        }
                    }
                }
            } else {
                i = i4;
            }
        }
        this.pos += i;
        if (this.pos > this.limit) {
            throw new EOFException();
        }
        return (i3 >>> 1) ^ (-(i3 & 1));
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long readLong() throws IOException {
        long jInnerLongDecode;
        ensureBounds(10);
        byte[] bArr = this.buf;
        int i = this.pos;
        this.pos = i + 1;
        int i2 = bArr[i] & 255;
        int i3 = i2 & 127;
        if (i2 > 127) {
            byte[] bArr2 = this.buf;
            int i4 = this.pos;
            this.pos = i4 + 1;
            int i5 = bArr2[i4] & 255;
            int i6 = i3 ^ ((i5 & 127) << 7);
            if (i5 > 127) {
                byte[] bArr3 = this.buf;
                int i7 = this.pos;
                this.pos = i7 + 1;
                int i8 = bArr3[i7] & 255;
                int i9 = i6 ^ ((i8 & 127) << 14);
                if (i8 > 127) {
                    byte[] bArr4 = this.buf;
                    int i10 = this.pos;
                    this.pos = i10 + 1;
                    int i11 = bArr4[i10] & 255;
                    int i12 = i9 ^ ((i11 & 127) << 21);
                    jInnerLongDecode = i11 > 127 ? innerLongDecode(i12) : i12;
                } else {
                    jInnerLongDecode = i9;
                }
            } else {
                jInnerLongDecode = i6;
            }
        } else {
            jInnerLongDecode = i3;
        }
        if (this.pos > this.limit) {
            throw new EOFException();
        }
        return (jInnerLongDecode >>> 1) ^ (-(1 & jInnerLongDecode));
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long readMapStart() throws IOException {
        return doReadItemCount();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void readNull() throws IOException {
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public Utf8 readString(Utf8 utf8) throws IOException {
        int i = readInt();
        Utf8 utf9 = utf8 != null ? utf8 : new Utf8();
        utf9.setByteLength(i);
        if (i != 0) {
            doReadBytes(utf9.getBytes(), 0, i);
        }
        return utf9;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public String readString() throws IOException {
        return readString(this.scratchUtf8).toString();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long skipArray() throws IOException {
        return doSkipItems();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void skipBytes() throws IOException {
        doSkipBytes(readInt());
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void skipFixed(int i) throws IOException {
        doSkipBytes(i);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long skipMap() throws IOException {
        return doSkipItems();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void skipString() throws IOException {
        doSkipBytes(readInt());
    }
}
