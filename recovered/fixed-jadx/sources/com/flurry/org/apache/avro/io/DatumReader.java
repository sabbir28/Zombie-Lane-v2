package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.Schema;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface DatumReader<D> {
    D read(D d, Decoder decoder) throws IOException;

    void setSchema(Schema schema);
}
