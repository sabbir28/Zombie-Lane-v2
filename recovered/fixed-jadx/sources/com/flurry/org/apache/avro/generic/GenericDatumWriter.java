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

    public GenericDatumWriter(Schema schema) {
        this();
        setSchema(schema);
    }

    protected GenericDatumWriter(Schema schema, GenericData genericData) {
        this(genericData);
        setSchema(schema);
    }

    protected GenericDatumWriter(GenericData genericData) {
        this.data = genericData;
    }

    private void error(Schema schema, Object obj) {
        throw new AvroTypeException("Not a " + schema + ": " + obj);
    }

    protected Iterator<? extends Object> getArrayElements(Object obj) {
        return ((Collection) obj).iterator();
    }

    protected long getArraySize(Object obj) {
        return ((Collection) obj).size();
    }

    public GenericData getData() {
        return this.data;
    }

    protected Iterable<Map.Entry<Object, Object>> getMapEntries(Object obj) {
        return ((Map) obj).entrySet();
    }

    protected int getMapSize(Object obj) {
        return ((Map) obj).size();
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

    protected int resolveUnion(Schema schema, Object obj) {
        return this.data.resolveUnion(schema, obj);
    }

    @Override // com.flurry.org.apache.avro.io.DatumWriter
    public void setSchema(Schema schema) {
        this.root = schema;
    }

    protected void write(Schema schema, Object obj, Encoder encoder) throws IOException {
        try {
            switch (schema.getType()) {
                case RECORD:
                    writeRecord(schema, obj, encoder);
                    return;
                case ENUM:
                    writeEnum(schema, obj, encoder);
                    return;
                case ARRAY:
                    writeArray(schema, obj, encoder);
                    return;
                case MAP:
                    writeMap(schema, obj, encoder);
                    return;
                case UNION:
                    int iResolveUnion = resolveUnion(schema, obj);
                    encoder.writeIndex(iResolveUnion);
                    write(schema.getTypes().get(iResolveUnion), obj, encoder);
                    return;
                case FIXED:
                    writeFixed(schema, obj, encoder);
                    return;
                case STRING:
                    writeString(schema, obj, encoder);
                    return;
                case BYTES:
                    writeBytes(obj, encoder);
                    return;
                case INT:
                    encoder.writeInt(((Number) obj).intValue());
                    return;
                case LONG:
                    encoder.writeLong(((Long) obj).longValue());
                    return;
                case FLOAT:
                    encoder.writeFloat(((Float) obj).floatValue());
                    return;
                case DOUBLE:
                    encoder.writeDouble(((Double) obj).doubleValue());
                    return;
                case BOOLEAN:
                    encoder.writeBoolean(((Boolean) obj).booleanValue());
                    return;
                case NULL:
                    encoder.writeNull();
                    return;
                default:
                    error(schema, obj);
                    return;
            }
        } catch (NullPointerException e) {
            throw npe(e, " of " + schema.getFullName());
        }
    }

    @Override // com.flurry.org.apache.avro.io.DatumWriter
    public void write(D d, Encoder encoder) throws IOException {
        write(this.root, d, encoder);
    }

    protected void writeArray(Schema schema, Object obj, Encoder encoder) throws IOException {
        Schema elementType = schema.getElementType();
        long arraySize = getArraySize(obj);
        encoder.writeArrayStart();
        encoder.setItemCount(arraySize);
        Iterator<? extends Object> arrayElements = getArrayElements(obj);
        while (arrayElements.hasNext()) {
            encoder.startItem();
            write(elementType, arrayElements.next(), encoder);
        }
        encoder.writeArrayEnd();
    }

    protected void writeBytes(Object obj, Encoder encoder) throws IOException {
        encoder.writeBytes((ByteBuffer) obj);
    }

    protected void writeEnum(Schema schema, Object obj, Encoder encoder) throws IOException {
        encoder.writeEnum(schema.getEnumOrdinal(obj.toString()));
    }

    protected void writeFixed(Schema schema, Object obj, Encoder encoder) throws IOException {
        encoder.writeFixed(((GenericFixed) obj).bytes(), 0, schema.getFixedSize());
    }

    protected void writeMap(Schema schema, Object obj, Encoder encoder) throws IOException {
        Schema valueType = schema.getValueType();
        int mapSize = getMapSize(obj);
        encoder.writeMapStart();
        encoder.setItemCount(mapSize);
        for (Map.Entry<Object, Object> entry : getMapEntries(obj)) {
            encoder.startItem();
            writeString(entry.getKey(), encoder);
            write(valueType, entry.getValue(), encoder);
        }
        encoder.writeMapEnd();
    }

    protected void writeRecord(Schema schema, Object obj, Encoder encoder) throws IOException {
        Object recordState = this.data.getRecordState(obj, schema);
        for (Schema.Field field : schema.getFields()) {
            try {
                write(field.schema(), this.data.getField(obj, field.name(), field.pos(), recordState), encoder);
            } catch (NullPointerException e) {
                throw npe(e, " in field " + field.name());
            }
        }
    }

    protected void writeString(Schema schema, Object obj, Encoder encoder) throws IOException {
        writeString(obj, encoder);
    }

    protected void writeString(Object obj, Encoder encoder) throws IOException {
        encoder.writeString((CharSequence) obj);
    }
}
