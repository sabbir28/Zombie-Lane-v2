package com.flurry.org.apache.avro.generic;

import com.flurry.org.apache.avro.AvroTypeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.DatumWriter;
import com.flurry.org.apache.avro.io.Encoder;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Collection;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class GenericDatumWriter<D> implements DatumWriter<D> {
    private final GenericData data;
    private Schema root;

    public GenericDatumWriter() {
        this(GenericData.get());
    }

    protected GenericDatumWriter(GenericData data) {
        this.data = data;
    }

    public GenericDatumWriter(Schema root) {
        this();
        setSchema(root);
    }

    protected GenericDatumWriter(Schema root, GenericData data) {
        this(data);
        setSchema(root);
    }

    public GenericData getData() {
        return this.data;
    }

    @Override // com.flurry.org.apache.avro.io.DatumWriter
    public void setSchema(Schema root) {
        this.root = root;
    }

    @Override // com.flurry.org.apache.avro.io.DatumWriter
    public void write(D datum, Encoder out) throws IOException {
        write(this.root, datum, out);
    }

    protected void write(Schema schema, Object datum, Encoder out) throws IOException {
        try {
            switch (schema.getType()) {
                case RECORD:
                    writeRecord(schema, datum, out);
                    return;
                case ENUM:
                    writeEnum(schema, datum, out);
                    return;
                case ARRAY:
                    writeArray(schema, datum, out);
                    return;
                case MAP:
                    writeMap(schema, datum, out);
                    return;
                case UNION:
                    int index = resolveUnion(schema, datum);
                    out.writeIndex(index);
                    write(schema.getTypes().get(index), datum, out);
                    return;
                case FIXED:
                    writeFixed(schema, datum, out);
                    return;
                case STRING:
                    writeString(schema, datum, out);
                    return;
                case BYTES:
                    writeBytes(datum, out);
                    return;
                case INT:
                    out.writeInt(((Number) datum).intValue());
                    return;
                case LONG:
                    out.writeLong(((Long) datum).longValue());
                    return;
                case FLOAT:
                    out.writeFloat(((Float) datum).floatValue());
                    return;
                case DOUBLE:
                    out.writeDouble(((Double) datum).doubleValue());
                    return;
                case BOOLEAN:
                    out.writeBoolean(((Boolean) datum).booleanValue());
                    return;
                case NULL:
                    out.writeNull();
                    return;
                default:
                    error(schema, datum);
                    return;
            }
        } catch (NullPointerException e) {
            throw npe(e, " of " + schema.getFullName());
        }
    }

    protected NullPointerException npe(NullPointerException nullPointerException, String str) {
        NullPointerException nullPointerException2 = new NullPointerException(nullPointerException.getMessage() + str);
        Throwable cause = nullPointerException.getCause();
        NullPointerException cause2 = nullPointerException;
        if (cause != null) {
            cause2 = nullPointerException.getCause();
        }
        nullPointerException2.initCause(cause2);
        return nullPointerException2;
    }

    protected void writeRecord(Schema schema, Object datum, Encoder out) throws IOException {
        Object state = this.data.getRecordState(datum, schema);
        for (Schema.Field f : schema.getFields()) {
            Object value = this.data.getField(datum, f.name(), f.pos(), state);
            try {
                write(f.schema(), value, out);
            } catch (NullPointerException e) {
                throw npe(e, " in field " + f.name());
            }
        }
    }

    protected void writeEnum(Schema schema, Object datum, Encoder out) throws IOException {
        out.writeEnum(schema.getEnumOrdinal(datum.toString()));
    }

    protected void writeArray(Schema schema, Object datum, Encoder out) throws IOException {
        Schema element = schema.getElementType();
        long size = getArraySize(datum);
        out.writeArrayStart();
        out.setItemCount(size);
        Iterator<? extends Object> it = getArrayElements(datum);
        while (it.hasNext()) {
            out.startItem();
            write(element, it.next(), out);
        }
        out.writeArrayEnd();
    }

    protected int resolveUnion(Schema union, Object datum) {
        return this.data.resolveUnion(union, datum);
    }

    protected long getArraySize(Object array) {
        return ((Collection) array).size();
    }

    protected Iterator<? extends Object> getArrayElements(Object array) {
        return ((Collection) array).iterator();
    }

    protected void writeMap(Schema schema, Object datum, Encoder out) throws IOException {
        Schema value = schema.getValueType();
        int size = getMapSize(datum);
        out.writeMapStart();
        out.setItemCount(size);
        for (Map.Entry<Object, Object> entry : getMapEntries(datum)) {
            out.startItem();
            writeString(entry.getKey(), out);
            write(value, entry.getValue(), out);
        }
        out.writeMapEnd();
    }

    protected int getMapSize(Object map) {
        return ((Map) map).size();
    }

    protected Iterable<Map.Entry<Object, Object>> getMapEntries(Object map) {
        return ((Map) map).entrySet();
    }

    protected void writeString(Schema schema, Object datum, Encoder out) throws IOException {
        writeString(datum, out);
    }

    protected void writeString(Object datum, Encoder out) throws IOException {
        out.writeString((CharSequence) datum);
    }

    protected void writeBytes(Object datum, Encoder out) throws IOException {
        out.writeBytes((ByteBuffer) datum);
    }

    protected void writeFixed(Schema schema, Object datum, Encoder out) throws IOException {
        out.writeFixed(((GenericFixed) datum).bytes(), 0, schema.getFixedSize());
    }

    private void error(Schema schema, Object datum) {
        throw new AvroTypeException("Not a " + schema + ": " + datum);
    }
}
