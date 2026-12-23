package com.flurry.org.apache.avro.specific;

import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.generic.GenericDatumWriter;
import com.flurry.org.apache.avro.io.Encoder;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class SpecificDatumWriter<T> extends GenericDatumWriter<T> {
    public SpecificDatumWriter() {
        super(SpecificData.get());
    }

    public SpecificDatumWriter(Schema schema) {
        super(schema, SpecificData.get());
    }

    protected SpecificDatumWriter(Schema schema, SpecificData specificData) {
        super(schema, specificData);
    }

    protected SpecificDatumWriter(SpecificData specificData) {
        super(specificData);
    }

    public SpecificDatumWriter(Class<T> cls) {
        super(SpecificData.get().getSchema(cls), SpecificData.get());
    }

    @Override // com.flurry.org.apache.avro.generic.GenericDatumWriter
    protected void writeEnum(Schema schema, Object obj, Encoder encoder) throws IOException {
        if (obj instanceof Enum) {
            encoder.writeEnum(((Enum) obj).ordinal());
        } else {
            super.writeEnum(schema, obj, encoder);
        }
    }
}
