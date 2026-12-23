package com.flurry.org.apache.avro.file;

import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
final class NullCodec extends Codec {
    private static final NullCodec INSTANCE = new NullCodec();
    public static final CodecFactory OPTION = new Option();

    static class Option extends CodecFactory {
        Option() {
        }

        @Override // com.flurry.org.apache.avro.file.CodecFactory
        protected Codec createInstance() {
            return NullCodec.INSTANCE;
        }
    }

    NullCodec() {
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    ByteBuffer compress(ByteBuffer byteBuffer) throws IOException {
        return byteBuffer;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    ByteBuffer decompress(ByteBuffer byteBuffer) throws IOException {
        return byteBuffer;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    public boolean equals(Object obj) {
        return this == obj || getClass() == obj.getClass();
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    String getName() {
        return "null";
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    public int hashCode() {
        return 2;
    }
}
