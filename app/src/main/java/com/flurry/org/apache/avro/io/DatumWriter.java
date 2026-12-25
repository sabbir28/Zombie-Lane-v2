package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.Schema;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public interface DatumWriter<D> {
    void setSchema(Schema schema);

    void write(D d, Encoder encoder) throws IOException;
}
