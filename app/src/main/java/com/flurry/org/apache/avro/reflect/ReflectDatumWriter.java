package com.flurry.org.apache.avro.reflect;

import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.Encoder;
import com.flurry.org.apache.avro.specific.SpecificDatumWriter;
import java.io.IOException;
import java.lang.reflect.Array;
import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class ReflectDatumWriter<T> extends SpecificDatumWriter<T> {
    public ReflectDatumWriter() {
        this(ReflectData.get());
    }

    public ReflectDatumWriter(Class<T> c) {
        this(c, ReflectData.get());
    }

    public ReflectDatumWriter(Class<T> c, ReflectData data) {
        this(data.getSchema(c), data);
    }

    public ReflectDatumWriter(Schema root) {
        this(root, ReflectData.get());
    }

    protected ReflectDatumWriter(Schema root, ReflectData reflectData) {
        super(root, reflectData);
    }

    protected ReflectDatumWriter(ReflectData reflectData) {
        super(reflectData);
    }

    @Override // com.flurry.org.apache.avro.generic.GenericDatumWriter
    protected long getArraySize(Object array) {
        return array instanceof Collection ? ((Collection) array).size() : Array.getLength(array);
    }

    @Override // com.flurry.org.apache.avro.generic.GenericDatumWriter
    protected Iterator<Object> getArrayElements(final Object array) {
        return array instanceof Collection ? ((Collection) array).iterator() : new Iterator<Object>() { // from class: com.flurry.org.apache.avro.reflect.ReflectDatumWriter.1
            private int i = 0;
            private final int length;

            {
                this.length = Array.getLength(array);
            }

            @Override // java.util.Iterator
            public boolean hasNext() {
                return this.i < this.length;
            }

            @Override // java.util.Iterator
            public Object next() {
                Object obj = array;
                int i = this.i;
                this.i = i + 1;
                return Array.get(obj, i);
            }

            @Override // java.util.Iterator
            public void remove() {
                throw new UnsupportedOperationException();
            }
        };
    }

    @Override // com.flurry.org.apache.avro.generic.GenericDatumWriter
    protected void writeString(Schema schema, Object datum, Encoder out) throws IOException {
        if (schema.getProp("java-class") != null) {
            datum = datum.toString();
        }
        writeString(datum, out);
    }

    @Override // com.flurry.org.apache.avro.generic.GenericDatumWriter
    protected void writeBytes(Object datum, Encoder out) throws IOException {
        if (datum instanceof byte[]) {
            out.writeBytes((byte[]) datum);
        } else {
            super.writeBytes(datum, out);
        }
    }

    @Override // com.flurry.org.apache.avro.generic.GenericDatumWriter
    protected void write(Schema schema, Object obj, Encoder encoder) throws IOException {
        if (obj instanceof Byte) {
            obj = Integer.valueOf(((Byte) obj).intValue());
        } else if (obj instanceof Short) {
            obj = Integer.valueOf(((Short) obj).intValue());
        }
        try {
            super.write(schema, obj, encoder);
        } catch (NullPointerException e) {
            NullPointerException nullPointerException = new NullPointerException("in " + schema.getFullName() + " " + e.getMessage());
            Throwable cause = e.getCause();
            NullPointerException cause2 = e;
            if (cause != null) {
                cause2 = e.getCause();
            }
            nullPointerException.initCause(cause2);
            throw nullPointerException;
        }
    }
}
