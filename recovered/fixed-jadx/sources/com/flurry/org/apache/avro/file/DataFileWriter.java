package com.flurry.org.apache.avro.file;

import com.flurry.org.apache.avro.AvroRuntimeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.generic.GenericDatumReader;
import com.flurry.org.apache.avro.io.BinaryEncoder;
import com.flurry.org.apache.avro.io.DatumWriter;
import com.flurry.org.apache.avro.io.EncoderFactory;
import java.io.BufferedOutputStream;
import java.io.ByteArrayOutputStream;
import java.io.Closeable;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.FilterOutputStream;
import java.io.Flushable;
import java.io.IOException;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.io.UnsupportedEncodingException;
import java.nio.ByteBuffer;
import java.rmi.server.UID;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class DataFileWriter<D> implements Closeable, Flushable {
    private long blockCount;
    private BinaryEncoder bufOut;
    private NonCopyingByteArrayOutputStream buffer;
    private Codec codec;
    private DatumWriter<D> dout;
    private boolean isOpen;
    private DataFileWriter<D>.BufferedFileOutputStream out;
    private Schema schema;
    private byte[] sync;
    private BinaryEncoder vout;
    private final Map<String, byte[]> meta = new HashMap();
    private int syncInterval = 16000;

    public static class AppendWriteException extends RuntimeException {
        public AppendWriteException(Exception exc) {
            super(exc);
        }
    }

    private class BufferedFileOutputStream extends BufferedOutputStream {
        private long position;

        private class PositionFilter extends FilterOutputStream {
            public PositionFilter(OutputStream outputStream) throws IOException {
                super(outputStream);
            }

            @Override // java.io.FilterOutputStream, java.io.OutputStream
            public void write(byte[] bArr, int i, int i2) throws IOException {
                this.out.write(bArr, i, i2);
                BufferedFileOutputStream.access$014(BufferedFileOutputStream.this, i2);
            }
        }

        public BufferedFileOutputStream(OutputStream outputStream) throws IOException {
            super(null);
            this.out = new PositionFilter(outputStream);
        }

        static /* synthetic */ long access$014(BufferedFileOutputStream bufferedFileOutputStream, long j) {
            long j2 = bufferedFileOutputStream.position + j;
            bufferedFileOutputStream.position = j2;
            return j2;
        }

        public long tell() {
            return this.position + ((long) this.count);
        }
    }

    private static class NonCopyingByteArrayOutputStream extends ByteArrayOutputStream {
        NonCopyingByteArrayOutputStream(int i) {
            super(i);
        }

        ByteBuffer getByteArrayAsByteBuffer() {
            return ByteBuffer.wrap(this.buf, 0, this.count);
        }
    }

    public DataFileWriter(DatumWriter<D> datumWriter) {
        this.dout = datumWriter;
    }

    private void assertNotOpen() {
        if (this.isOpen) {
            throw new AvroRuntimeException("already open");
        }
    }

    private void assertOpen() {
        if (!this.isOpen) {
            throw new AvroRuntimeException("not open");
        }
    }

    private int bufferInUse() {
        return this.buffer.size() + this.bufOut.bytesBuffered();
    }

    private static byte[] generateSync() {
        try {
            MessageDigest messageDigest = MessageDigest.getInstance("MD5");
            messageDigest.update((new UID() + "@" + System.currentTimeMillis()).getBytes());
            return messageDigest.digest();
        } catch (NoSuchAlgorithmException e) {
            throw new RuntimeException(e);
        }
    }

    private void init(OutputStream outputStream) throws IOException {
        this.out = new BufferedFileOutputStream(outputStream);
        EncoderFactory encoderFactory = new EncoderFactory();
        this.vout = encoderFactory.binaryEncoder(this.out, null);
        this.dout.setSchema(this.schema);
        this.buffer = new NonCopyingByteArrayOutputStream(Math.min((int) (((double) this.syncInterval) * 1.25d), 1073741822));
        this.bufOut = encoderFactory.binaryEncoder(this.buffer, null);
        if (this.codec == null) {
            this.codec = CodecFactory.nullCodec().createInstance();
        }
        this.isOpen = true;
    }

    public static boolean isReservedMeta(String str) {
        return str.startsWith("avro.");
    }

    private void resetBufferTo(int i) throws IOException {
        this.bufOut.flush();
        byte[] byteArray = this.buffer.toByteArray();
        this.buffer.reset();
        this.buffer.write(byteArray, 0, i);
    }

    private DataFileWriter<D> setMetaInternal(String str, String str2) {
        try {
            return setMetaInternal(str, str2.getBytes("UTF-8"));
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }

    private DataFileWriter<D> setMetaInternal(String str, byte[] bArr) {
        assertNotOpen();
        this.meta.put(str, bArr);
        return this;
    }

    private void writeBlock() throws IOException {
        if (this.blockCount > 0) {
            this.bufOut.flush();
            DataFileStream.DataBlock dataBlock = new DataFileStream.DataBlock(this.buffer.getByteArrayAsByteBuffer(), this.blockCount);
            dataBlock.compressUsing(this.codec);
            dataBlock.writeBlockTo(this.vout, this.sync);
            this.buffer.reset();
            this.blockCount = 0L;
        }
    }

    private void writeIfBlockFull() throws IOException {
        if (bufferInUse() >= this.syncInterval) {
            writeBlock();
        }
    }

    public void append(D d) throws IOException {
        assertOpen();
        int iBufferInUse = bufferInUse();
        try {
            this.dout.write(d, this.bufOut);
            this.blockCount++;
            writeIfBlockFull();
        } catch (IOException e) {
            resetBufferTo(iBufferInUse);
            throw new AppendWriteException(e);
        } catch (RuntimeException e2) {
            resetBufferTo(iBufferInUse);
            throw new AppendWriteException(e2);
        }
    }

    public void appendAllFrom(DataFileStream<D> dataFileStream, boolean z) throws IOException {
        assertOpen();
        if (!this.schema.equals(dataFileStream.getSchema())) {
            throw new IOException("Schema from file " + dataFileStream + " does not match");
        }
        writeBlock();
        Codec codecResolveCodec = dataFileStream.resolveCodec();
        DataFileStream.DataBlock dataBlockNextRawBlock = null;
        if (this.codec.equals(codecResolveCodec) && !z) {
            while (dataFileStream.hasNextBlock()) {
                dataBlockNextRawBlock = dataFileStream.nextRawBlock(dataBlockNextRawBlock);
                dataBlockNextRawBlock.writeBlockTo(this.vout, this.sync);
            }
        } else {
            while (dataFileStream.hasNextBlock()) {
                dataBlockNextRawBlock = dataFileStream.nextRawBlock(dataBlockNextRawBlock);
                dataBlockNextRawBlock.decompressUsing(codecResolveCodec);
                dataBlockNextRawBlock.compressUsing(this.codec);
                dataBlockNextRawBlock.writeBlockTo(this.vout, this.sync);
            }
        }
    }

    public void appendEncoded(ByteBuffer byteBuffer) throws IOException {
        assertOpen();
        int iPosition = byteBuffer.position();
        this.bufOut.writeFixed(byteBuffer.array(), iPosition, byteBuffer.limit() - iPosition);
        this.blockCount++;
        writeIfBlockFull();
    }

    public DataFileWriter<D> appendTo(File file) throws IOException {
        assertNotOpen();
        if (!file.exists()) {
            throw new FileNotFoundException("Not found: " + file);
        }
        RandomAccessFile randomAccessFile = new RandomAccessFile(file, "r");
        DataFileReader dataFileReader = new DataFileReader(new SeekableFileInput(randomAccessFile.getFD()), new GenericDatumReader());
        this.schema = dataFileReader.getSchema();
        this.sync = dataFileReader.getHeader().sync;
        this.meta.putAll(dataFileReader.getHeader().meta);
        byte[] bArr = this.meta.get(DataFileConstants.CODEC);
        if (bArr != null) {
            this.codec = CodecFactory.fromString(new String(bArr, "UTF-8")).createInstance();
        } else {
            this.codec = CodecFactory.nullCodec().createInstance();
        }
        randomAccessFile.close();
        init(new FileOutputStream(file, true));
        return this;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public void close() throws IOException {
        flush();
        this.out.close();
        this.isOpen = false;
    }

    public DataFileWriter<D> create(Schema schema, File file) throws IOException {
        return create(schema, new FileOutputStream(file));
    }

    public DataFileWriter<D> create(Schema schema, OutputStream outputStream) throws IOException {
        assertNotOpen();
        this.schema = schema;
        setMetaInternal(DataFileConstants.SCHEMA, schema.toString());
        this.sync = generateSync();
        init(outputStream);
        this.vout.writeFixed(DataFileConstants.MAGIC);
        this.vout.writeMapStart();
        this.vout.setItemCount(this.meta.size());
        for (Map.Entry<String, byte[]> entry : this.meta.entrySet()) {
            this.vout.startItem();
            this.vout.writeString(entry.getKey());
            this.vout.writeBytes(entry.getValue());
        }
        this.vout.writeMapEnd();
        this.vout.writeFixed(this.sync);
        this.vout.flush();
        return this;
    }

    @Override // java.io.Flushable
    public void flush() throws IOException {
        sync();
        this.vout.flush();
    }

    public DataFileWriter<D> setCodec(CodecFactory codecFactory) {
        assertNotOpen();
        this.codec = codecFactory.createInstance();
        setMetaInternal(DataFileConstants.CODEC, this.codec.getName());
        return this;
    }

    public DataFileWriter<D> setMeta(String str, long j) {
        return setMeta(str, Long.toString(j));
    }

    public DataFileWriter<D> setMeta(String str, String str2) {
        try {
            return setMeta(str, str2.getBytes("UTF-8"));
        } catch (UnsupportedEncodingException e) {
            throw new RuntimeException(e);
        }
    }

    public DataFileWriter<D> setMeta(String str, byte[] bArr) {
        if (isReservedMeta(str)) {
            throw new AvroRuntimeException("Cannot set reserved meta key: " + str);
        }
        return setMetaInternal(str, bArr);
    }

    public DataFileWriter<D> setSyncInterval(int i) {
        if (i < 32 || i > 1073741824) {
            throw new IllegalArgumentException("Invalid syncInterval value: " + i);
        }
        this.syncInterval = i;
        return this;
    }

    public long sync() throws IOException {
        assertOpen();
        writeBlock();
        return this.out.tell();
    }
}
