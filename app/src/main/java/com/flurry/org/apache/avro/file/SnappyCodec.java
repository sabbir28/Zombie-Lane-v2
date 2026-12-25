package com.flurry.org.apache.avro.file;

import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.zip.CRC32;
import org.xerial.snappy.Snappy;

/* JADX INFO: loaded from: classes.dex */
class SnappyCodec extends Codec {
    private CRC32 crc32;

    static class Option extends CodecFactory {
        Option() {
        }

        @Override // com.flurry.org.apache.avro.file.CodecFactory
        protected Codec createInstance() {
            return new SnappyCodec();
        }
    }

    private SnappyCodec() {
        this.crc32 = new CRC32();
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    String getName() {
        return DataFileConstants.SNAPPY_CODEC;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    ByteBuffer compress(ByteBuffer in) throws IOException {
        ByteBuffer out = ByteBuffer.allocate(Snappy.maxCompressedLength(in.remaining()) + 4);
        int size = Snappy.compress(in.array(), in.position(), in.remaining(), out.array(), 0);
        this.crc32.reset();
        this.crc32.update(in.array(), in.position(), in.remaining());
        out.putInt(size, (int) this.crc32.getValue());
        out.limit(size + 4);
        return out;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    ByteBuffer decompress(ByteBuffer in) throws IOException {
        ByteBuffer out = ByteBuffer.allocate(Snappy.uncompressedLength(in.array(), in.position(), in.remaining() - 4));
        int size = Snappy.uncompress(in.array(), in.position(), in.remaining() - 4, out.array(), 0);
        out.limit(size);
        this.crc32.reset();
        this.crc32.update(out.array(), 0, size);
        if (in.getInt(in.limit() - 4) != ((int) this.crc32.getValue())) {
            throw new IOException("Checksum failure");
        }
        return out;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    public int hashCode() {
        return getName().hashCode();
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    public boolean equals(Object obj) {
        return this == obj || getClass() == obj.getClass();
    }
}
