package com.flurry.org.apache.avro.file;

import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
final class NullCodec extends Codec {
    private static final NullCodec INSTANCE = new NullCodec();
    public static final CodecFactory OPTION = new Option();

    NullCodec() {
    }

    static class Option extends CodecFactory {
        Option() {
        }

        @Override // com.flurry.org.apache.avro.file.CodecFactory
        protected Codec createInstance() {
            return NullCodec.INSTANCE;
        }
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    String getName() {
        return "null";
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    ByteBuffer compress(ByteBuffer buffer) throws IOException {
        return buffer;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    ByteBuffer decompress(ByteBuffer data) throws IOException {
        return data;
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    public boolean equals(Object other) {
        return this == other || getClass() == other.getClass();
    }

    @Override // com.flurry.org.apache.avro.file.Codec
    public int hashCode() {
        return 2;
    }
}
