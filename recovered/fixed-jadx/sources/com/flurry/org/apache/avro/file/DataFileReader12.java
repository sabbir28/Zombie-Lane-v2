package com.flurry.org.apache.avro.file;

import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.BinaryDecoder;
import com.flurry.org.apache.avro.io.DatumReader;
import com.flurry.org.apache.avro.io.DecoderFactory;
import java.io.Closeable;
import java.io.IOException;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.util.Arrays;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class DataFileReader12<D> implements FileReader<D>, Closeable {
    private static final String CODEC = "codec";
    private static final String COUNT = "count";
    private static final long FOOTER_BLOCK = -1;
    static final byte[] MAGIC = {79, 98, 106, 0};
    private static final String NULL_CODEC = "null";
    private static final String SCHEMA = "schema";
    private static final String SYNC = "sync";
    private static final int SYNC_INTERVAL = 16000;
    private static final int SYNC_SIZE = 16;
    private static final byte VERSION = 0;
    private long blockCount;
    private long blockStart;
    private long count;
    private DataFileReader.SeekableInputStream in;
    private D peek;
    private DatumReader<D> reader;
    private Schema schema;
    private byte[] sync;
    private BinaryDecoder vin;
    private Map<String, byte[]> meta = new HashMap();
    private byte[] syncBuffer = new byte[16];

    public DataFileReader12(SeekableInput seekableInput, DatumReader<D> datumReader) throws IOException {
        this.sync = new byte[16];
        this.in = new DataFileReader.SeekableInputStream(seekableInput);
        byte[] bArr = new byte[4];
        this.in.read(bArr);
        if (!Arrays.equals(MAGIC, bArr)) {
            throw new IOException("Not a data file.");
        }
        long length = this.in.length();
        this.in.seek(length - 4);
        seek(length - ((long) ((((this.in.read() << 24) + (this.in.read() << 16)) + (this.in.read() << 8)) + this.in.read())));
        long mapStart = this.vin.readMapStart();
        if (mapStart > 0) {
            do {
                for (long j = 0; j < mapStart; j++) {
                    String string = this.vin.readString(null).toString();
                    ByteBuffer bytes = this.vin.readBytes(null);
                    byte[] bArr2 = new byte[bytes.remaining()];
                    bytes.get(bArr2);
                    this.meta.put(string, bArr2);
                }
                mapStart = this.vin.mapNext();
            } while (mapStart != 0);
        }
        this.sync = getMeta(SYNC);
        this.count = getMetaLong(COUNT);
        String metaString = getMetaString(CODEC);
        if (metaString != null && !metaString.equals("null")) {
            throw new IOException("Unknown codec: " + metaString);
        }
        this.schema = Schema.parse(getMetaString(SCHEMA));
        this.reader = datumReader;
        datumReader.setSchema(this.schema);
        seek(MAGIC.length);
    }

    private void skipSync() throws IOException {
        this.vin.readFixed(this.syncBuffer);
        if (!Arrays.equals(this.syncBuffer, this.sync)) {
            throw new IOException("Invalid sync!");
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws IOException {
        this.in.close();
    }

    public synchronized byte[] getMeta(String str) {
        return this.meta.get(str);
    }

    public synchronized long getMetaLong(String str) {
        return Long.parseLong(getMetaString(str));
    }

    public synchronized String getMetaString(String str) {
        String str2;
        byte[] meta = getMeta(str);
        if (meta == null) {
            str2 = null;
        } else {
            try {
                str2 = new String(meta, "UTF-8");
            } catch (UnsupportedEncodingException e) {
                throw new RuntimeException(e);
            }
        }
        return str2;
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public Schema getSchema() {
        return this.schema;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.peek != null || this.blockCount != 0) {
            return true;
        }
        this.peek = next();
        return this.peek != null;
    }

    @Override // java.lang.Iterable
    public Iterator<D> iterator() {
        return this;
    }

    @Override // java.util.Iterator
    public D next() {
        if (this.peek != null) {
            D d = this.peek;
            this.peek = null;
            return d;
        }
        try {
            return next(null);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public synchronized D next(D d) throws IOException {
        D d2;
        while (this.blockCount == 0) {
            if (this.in.tell() == this.in.length()) {
                d2 = null;
            } else {
                skipSync();
                this.blockCount = this.vin.readLong();
                if (this.blockCount == -1) {
                    seek(this.vin.readLong() + this.in.tell());
                }
            }
        }
        this.blockCount--;
        d2 = this.reader.read(d, this.vin);
        return d2;
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public boolean pastSync(long j) throws IOException {
        return this.blockStart >= 16 + j || this.blockStart >= this.in.length();
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }

    public synchronized void seek(long j) throws IOException {
        this.in.seek(j);
        this.blockCount = 0L;
        this.blockStart = j;
        this.vin = DecoderFactory.get().binaryDecoder(this.in, this.vin);
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public synchronized void sync(long j) throws IOException {
        if (this.in.tell() + 16 >= this.in.length()) {
            seek(this.in.length());
        } else {
            this.in.seek(j);
            this.vin.readFixed(this.syncBuffer);
            int i = 0;
            while (this.in.tell() < this.in.length()) {
                int i2 = 0;
                while (i2 < this.sync.length && this.sync[i2] == this.syncBuffer[(i + i2) % this.sync.length]) {
                    i2++;
                }
                if (i2 == this.sync.length) {
                    seek(this.in.tell() - 16);
                } else {
                    this.syncBuffer[i % this.sync.length] = (byte) this.in.read();
                    i++;
                }
            }
            seek(this.in.length());
        }
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public long tell() throws IOException {
        return this.in.tell();
    }
}
