package com.flurry.org.apache.avro.generic;

import com.flurry.org.apache.avro.AvroRuntimeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.DatumReader;
import com.flurry.org.apache.avro.io.Decoder;
import com.flurry.org.apache.avro.io.DecoderFactory;
import com.flurry.org.apache.avro.io.ResolvingDecoder;
import com.flurry.org.apache.avro.util.Utf8;
import com.flurry.org.apache.avro.util.WeakIdentityHashMap;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.util.Collection;
import java.util.HashMap;
import java.util.Iterator;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class GenericDatumReader<D> implements DatumReader<D> {
    private static final ThreadLocal<Map<Schema, Map<Schema, ResolvingDecoder>>> RESOLVER_CACHE = new ThreadLocal<Map<Schema, Map<Schema, ResolvingDecoder>>>() { // from class: com.flurry.org.apache.avro.generic.GenericDatumReader.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // java.lang.ThreadLocal
        public Map<Schema, Map<Schema, ResolvingDecoder>> initialValue() {
            return new WeakIdentityHashMap();
        }
    };
    private Schema actual;
    private final Thread creator;
    private ResolvingDecoder creatorResolver;
    private final GenericData data;
    private Schema expected;

    public GenericDatumReader() {
        this(null, null, GenericData.get());
    }

    public GenericDatumReader(Schema schema) {
        this(schema, schema, GenericData.get());
    }

    public GenericDatumReader(Schema schema, Schema schema2) {
        this(schema, schema2, GenericData.get());
    }

    protected GenericDatumReader(Schema schema, Schema schema2, GenericData genericData) {
        this.creatorResolver = null;
        this.actual = schema;
        this.expected = schema2;
        this.data = genericData;
        this.creator = Thread.currentThread();
    }

    public static void skip(Schema schema, Decoder decoder) throws IOException {
        switch (schema.getType()) {
            case RECORD:
                Iterator<Schema.Field> it = schema.getFields().iterator();
                while (it.hasNext()) {
                    skip(it.next().schema(), decoder);
                }
                return;
            case ENUM:
                decoder.readInt();
                return;
            case ARRAY:
                Schema elementType = schema.getElementType();
                long jSkipArray = decoder.skipArray();
                while (jSkipArray > 0) {
                    for (long j = 0; j < jSkipArray; j++) {
                        skip(elementType, decoder);
                    }
                    jSkipArray = decoder.skipArray();
                }
                return;
            case MAP:
                Schema valueType = schema.getValueType();
                long jSkipMap = decoder.skipMap();
                while (jSkipMap > 0) {
                    for (long j2 = 0; j2 < jSkipMap; j2++) {
                        decoder.skipString();
                        skip(valueType, decoder);
                    }
                    jSkipMap = decoder.skipMap();
                }
                return;
            case UNION:
                skip(schema.getTypes().get(decoder.readIndex()), decoder);
                return;
            case FIXED:
                decoder.skipFixed(schema.getFixedSize());
                return;
            case STRING:
                decoder.skipString();
                return;
            case BYTES:
                decoder.skipBytes();
                return;
            case INT:
                decoder.readInt();
                return;
            case LONG:
                decoder.readLong();
                return;
            case FLOAT:
                decoder.readFloat();
                return;
            case DOUBLE:
                decoder.readDouble();
                return;
            case BOOLEAN:
                decoder.readBoolean();
                return;
            case NULL:
                return;
            default:
                throw new RuntimeException("Unknown type: " + schema);
        }
    }

    protected void addToArray(Object obj, long j, Object obj2) {
        ((Collection) obj).add(obj2);
    }

    protected void addToMap(Object obj, Object obj2, Object obj3) {
        ((Map) obj).put(obj2, obj3);
    }

    protected Object createBytes(byte[] bArr) {
        return ByteBuffer.wrap(bArr);
    }

    protected Object createEnum(String str, Schema schema) {
        return new GenericData.EnumSymbol(schema, str);
    }

    @Deprecated
    protected Object createFixed(Object obj, Schema schema) {
        return this.data.createFixed(obj, schema);
    }

    @Deprecated
    protected Object createFixed(Object obj, byte[] bArr, Schema schema) {
        return this.data.createFixed(obj, bArr, schema);
    }

    protected Object createString(String str) {
        return new Utf8(str);
    }

    public GenericData getData() {
        return this.data;
    }

    public Schema getExpected() {
        return this.expected;
    }

    protected final ResolvingDecoder getResolver(Schema schema, Schema schema2) throws IOException {
        Thread threadCurrentThread = Thread.currentThread();
        if (threadCurrentThread == this.creator && this.creatorResolver != null) {
            return this.creatorResolver;
        }
        Map<Schema, ResolvingDecoder> weakIdentityHashMap = RESOLVER_CACHE.get().get(schema);
        if (weakIdentityHashMap == null) {
            weakIdentityHashMap = new WeakIdentityHashMap<>();
            RESOLVER_CACHE.get().put(schema, weakIdentityHashMap);
        }
        ResolvingDecoder resolvingDecoder = weakIdentityHashMap.get(schema2);
        if (resolvingDecoder == null) {
            resolvingDecoder = DecoderFactory.get().resolvingDecoder(Schema.applyAliases(schema, schema2), schema2, null);
            weakIdentityHashMap.put(schema2, resolvingDecoder);
        }
        if (threadCurrentThread != this.creator) {
            return resolvingDecoder;
        }
        this.creatorResolver = resolvingDecoder;
        return resolvingDecoder;
    }

    public Schema getSchema() {
        return this.actual;
    }

    protected Object newArray(Object obj, int i, Schema schema) {
        if (!(obj instanceof Collection)) {
            return new GenericData.Array(i, schema);
        }
        ((Collection) obj).clear();
        return obj;
    }

    protected Object newMap(Object obj, int i) {
        if (!(obj instanceof Map)) {
            return new HashMap(i);
        }
        ((Map) obj).clear();
        return obj;
    }

    @Deprecated
    protected Object newRecord(Object obj, Schema schema) {
        return this.data.newRecord(obj, schema);
    }

    protected Object peekArray(Object obj) {
        if (obj instanceof GenericArray) {
            return ((GenericArray) obj).peek();
        }
        return null;
    }

    protected Object read(Object obj, Schema schema, ResolvingDecoder resolvingDecoder) throws IOException {
        switch (schema.getType()) {
            case RECORD:
                return readRecord(obj, schema, resolvingDecoder);
            case ENUM:
                return readEnum(schema, resolvingDecoder);
            case ARRAY:
                return readArray(obj, schema, resolvingDecoder);
            case MAP:
                return readMap(obj, schema, resolvingDecoder);
            case UNION:
                return read(obj, schema.getTypes().get(resolvingDecoder.readIndex()), resolvingDecoder);
            case FIXED:
                return readFixed(obj, schema, resolvingDecoder);
            case STRING:
                return readString(obj, schema, resolvingDecoder);
            case BYTES:
                return readBytes(obj, resolvingDecoder);
            case INT:
                return readInt(obj, schema, resolvingDecoder);
            case LONG:
                return Long.valueOf(resolvingDecoder.readLong());
            case FLOAT:
                return Float.valueOf(resolvingDecoder.readFloat());
            case DOUBLE:
                return Double.valueOf(resolvingDecoder.readDouble());
            case BOOLEAN:
                return Boolean.valueOf(resolvingDecoder.readBoolean());
            case NULL:
                resolvingDecoder.readNull();
                return null;
            default:
                throw new AvroRuntimeException("Unknown type: " + schema);
        }
    }

    @Override // com.flurry.org.apache.avro.io.DatumReader
    public D read(D d, Decoder decoder) throws IOException {
        ResolvingDecoder resolver = getResolver(this.actual, this.expected);
        resolver.configure(decoder);
        D d2 = (D) read(d, this.expected, resolver);
        resolver.drain();
        return d2;
    }

    protected Object readArray(Object obj, Schema schema, ResolvingDecoder resolvingDecoder) throws IOException {
        Schema elementType = schema.getElementType();
        long arrayStart = resolvingDecoder.readArrayStart();
        long j = 0;
        if (arrayStart <= 0) {
            return newArray(obj, 0, schema);
        }
        Object objNewArray = newArray(obj, (int) arrayStart, schema);
        do {
            for (long j2 = 0; j2 < arrayStart; j2++) {
                addToArray(objNewArray, j + j2, read(peekArray(objNewArray), elementType, resolvingDecoder));
            }
            j += arrayStart;
            arrayStart = resolvingDecoder.arrayNext();
        } while (arrayStart > 0);
        return objNewArray;
    }

    protected Object readBytes(Object obj, Decoder decoder) throws IOException {
        return decoder.readBytes(obj instanceof ByteBuffer ? (ByteBuffer) obj : null);
    }

    protected Object readEnum(Schema schema, Decoder decoder) throws IOException {
        return createEnum(schema.getEnumSymbols().get(decoder.readEnum()), schema);
    }

    protected Object readFixed(Object obj, Schema schema, Decoder decoder) throws IOException {
        GenericFixed genericFixed = (GenericFixed) this.data.createFixed(obj, schema);
        decoder.readFixed(genericFixed.bytes(), 0, schema.getFixedSize());
        return genericFixed;
    }

    protected Object readInt(Object obj, Schema schema, Decoder decoder) throws IOException {
        return Integer.valueOf(decoder.readInt());
    }

    protected Object readMap(Object obj, Schema schema, ResolvingDecoder resolvingDecoder) throws IOException {
        Schema valueType = schema.getValueType();
        long mapStart = resolvingDecoder.readMapStart();
        Object objNewMap = newMap(obj, (int) mapStart);
        if (mapStart > 0) {
            do {
                for (int i = 0; i < mapStart; i++) {
                    addToMap(objNewMap, readString(null, schema, resolvingDecoder), read(null, valueType, resolvingDecoder));
                }
                mapStart = resolvingDecoder.mapNext();
            } while (mapStart > 0);
        }
        return objNewMap;
    }

    protected Object readRecord(Object obj, Schema schema, ResolvingDecoder resolvingDecoder) throws IOException {
        Object objNewRecord = this.data.newRecord(obj, schema);
        Object recordState = this.data.getRecordState(objNewRecord, schema);
        for (Schema.Field field : resolvingDecoder.readFieldOrder()) {
            int iPos = field.pos();
            String strName = field.name();
            this.data.setField(objNewRecord, strName, iPos, read(obj != null ? this.data.getField(objNewRecord, strName, iPos, recordState) : null, field.schema(), resolvingDecoder), recordState);
        }
        return objNewRecord;
    }

    protected Object readString(Object obj, Schema schema, Decoder decoder) throws IOException {
        GenericData genericData = this.data;
        GenericData genericData2 = this.data;
        return "String".equals(schema.getProp("avro.java.string")) ? decoder.readString() : readString(obj, decoder);
    }

    protected Object readString(Object obj, Decoder decoder) throws IOException {
        return decoder.readString(obj instanceof Utf8 ? (Utf8) obj : null);
    }

    public void setExpected(Schema schema) {
        this.expected = schema;
        this.creatorResolver = null;
    }

    @Override // com.flurry.org.apache.avro.io.DatumReader
    public void setSchema(Schema schema) {
        this.actual = schema;
        if (this.expected == null) {
            this.expected = this.actual;
        }
        this.creatorResolver = null;
    }
}
