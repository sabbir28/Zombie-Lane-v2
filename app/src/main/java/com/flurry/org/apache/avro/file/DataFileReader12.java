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

    public DataFileReader12(SeekableInput sin, DatumReader<D> reader) throws IOException {
        this.sync = new byte[16];
        this.in = new DataFileReader.SeekableInputStream(sin);
        byte[] magic = new byte[4];
        this.in.read(magic);
        if (!Arrays.equals(MAGIC, magic)) {
            throw new IOException("Not a data file.");
        }
        long length = this.in.length();
        this.in.seek(length - 4);
        int footerSize = (this.in.read() << 24) + (this.in.read() << 16) + (this.in.read() << 8) + this.in.read();
        seek(length - ((long) footerSize));
        long l = this.vin.readMapStart();
        if (l > 0) {
            do {
                for (long i = 0; i < l; i++) {
                    String key = this.vin.readString(null).toString();
                    ByteBuffer value = this.vin.readBytes(null);
                    byte[] bb = new byte[value.remaining()];
                    value.get(bb);
                    this.meta.put(key, bb);
                }
                l = this.vin.mapNext();
            } while (l != 0);
        }
        this.sync = getMeta(SYNC);
        this.count = getMetaLong(COUNT);
        String codec = getMetaString(CODEC);
        if (codec != null && !codec.equals("null")) {
            throw new IOException("Unknown codec: " + codec);
        }
        this.schema = Schema.parse(getMetaString(SCHEMA));
        this.reader = reader;
        reader.setSchema(this.schema);
        seek(MAGIC.length);
    }

    public synchronized byte[] getMeta(String key) {
        return this.meta.get(key);
    }

    public synchronized String getMetaString(String key) {
        String str;
        byte[] value = getMeta(key);
        if (value == null) {
            str = null;
        } else {
            try {
                str = new String(value, "UTF-8");
            } catch (UnsupportedEncodingException e) {
                throw new RuntimeException(e);
            }
        }
        return str;
    }

    public synchronized long getMetaLong(String key) {
        return Long.parseLong(getMetaString(key));
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public Schema getSchema() {
        return this.schema;
    }

    @Override // java.lang.Iterable
    public Iterator<D> iterator() {
        return this;
    }

    @Override // java.util.Iterator
    public boolean hasNext() {
        if (this.peek != null || this.blockCount != 0) {
            return true;
        }
        this.peek = next();
        return this.peek != null;
    }

    @Override // java.util.Iterator
    public D next() {
        if (this.peek != null) {
            D result = this.peek;
            this.peek = null;
            return result;
        }
        try {
            D result2 = next(null);
            return result2;
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

    @Override // java.util.Iterator
    public void remove() {
        throw new UnsupportedOperationException();
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public synchronized D next(D reuse) throws IOException {
        D d;
        while (this.blockCount == 0) {
            if (this.in.tell() == this.in.length()) {
                d = null;
            } else {
                skipSync();
                this.blockCount = this.vin.readLong();
                if (this.blockCount == -1) {
                    seek(this.vin.readLong() + this.in.tell());
                }
            }
        }
        this.blockCount--;
        d = this.reader.read(reuse, this.vin);
        return d;
    }

    private void skipSync() throws IOException {
        this.vin.readFixed(this.syncBuffer);
        if (!Arrays.equals(this.syncBuffer, this.sync)) {
            throw new IOException("Invalid sync!");
        }
    }

    public synchronized void seek(long position) throws IOException {
        this.in.seek(position);
        this.blockCount = 0L;
        this.blockStart = position;
        this.vin = DecoderFactory.get().binaryDecoder(this.in, this.vin);
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public synchronized void sync(long position) throws IOException {
        if (this.in.tell() + 16 >= this.in.length()) {
            seek(this.in.length());
        } else {
            this.in.seek(position);
            this.vin.readFixed(this.syncBuffer);
            int i = 0;
            while (this.in.tell() < this.in.length()) {
                int j = 0;
                while (j < this.sync.length && this.sync[j] == this.syncBuffer[(i + j) % this.sync.length]) {
                    j++;
                }
                if (j == this.sync.length) {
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
    public boolean pastSync(long position) throws IOException {
        return this.blockStart >= 16 + position || this.blockStart >= this.in.length();
    }

    @Override // com.flurry.org.apache.avro.file.FileReader
    public long tell() throws IOException {
        return this.in.tell();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public synchronized void close() throws IOException {
        this.in.close();
    }
}
