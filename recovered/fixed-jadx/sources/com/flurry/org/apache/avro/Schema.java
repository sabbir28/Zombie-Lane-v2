package com.flurry.org.apache.avro;

import com.dchoc.idead.servlets.Servlets;
import com.flurry.org.codehaus.jackson.JsonFactory;
import com.flurry.org.codehaus.jackson.JsonGenerator;
import com.flurry.org.codehaus.jackson.JsonNode;
import com.flurry.org.codehaus.jackson.JsonParseException;
import com.flurry.org.codehaus.jackson.JsonParser;
import com.flurry.org.codehaus.jackson.map.ObjectMapper;
import com.flurry.org.codehaus.jackson.node.DoubleNode;
import com.tapjoy.TapjoyConstants;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.StringReader;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.IdentityHashMap;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/* JADX INFO: loaded from: classes.dex */
public abstract class Schema {
    private static final Set<String> FIELD_RESERVED;
    private static final int NO_HASHCODE = Integer.MIN_VALUE;
    static final Map<String, Type> PRIMITIVES;
    private static final Set<String> SCHEMA_RESERVED;
    private static final ThreadLocal<Set> SEEN_EQUALS;
    private static final ThreadLocal<Map> SEEN_HASHCODE;
    private static ThreadLocal<Boolean> validateNames;
    private final Type type;
    static final JsonFactory FACTORY = new JsonFactory();
    static final ObjectMapper MAPPER = new ObjectMapper(FACTORY);
    Props props = new Props(SCHEMA_RESERVED);
    int hashCode = Integer.MIN_VALUE;

    private static class ArraySchema extends Schema {
        private final Schema elementType;

        public ArraySchema(Schema schema) {
            super(Type.ARRAY);
            this.elementType = schema;
        }

        @Override // com.flurry.org.apache.avro.Schema
        int computeHash() {
            return super.computeHash() + this.elementType.computeHash();
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof ArraySchema)) {
                return false;
            }
            ArraySchema arraySchema = (ArraySchema) obj;
            return equalCachedHash(arraySchema) && this.elementType.equals(arraySchema.elementType) && this.props.equals(arraySchema.props);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public Schema getElementType() {
            return this.elementType;
        }

        @Override // com.flurry.org.apache.avro.Schema
        void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            jsonGenerator.writeStartObject();
            jsonGenerator.writeStringField("type", "array");
            jsonGenerator.writeFieldName("items");
            this.elementType.toJson(names, jsonGenerator);
            this.props.write(jsonGenerator);
            jsonGenerator.writeEndObject();
        }
    }

    private static class BooleanSchema extends Schema {
        public BooleanSchema() {
            super(Type.BOOLEAN);
        }
    }

    private static class BytesSchema extends Schema {
        public BytesSchema() {
            super(Type.BYTES);
        }
    }

    private static class DoubleSchema extends Schema {
        public DoubleSchema() {
            super(Type.DOUBLE);
        }
    }

    private static class EnumSchema extends NamedSchema {
        private final Map<String, Integer> ordinals;
        private final List<String> symbols;

        public EnumSchema(Name name, String str, LockableArrayList<String> lockableArrayList) {
            super(Type.ENUM, name, str);
            this.symbols = lockableArrayList.lock();
            this.ordinals = new HashMap();
            int i = 0;
            for (String str2 : lockableArrayList) {
                int i2 = i + 1;
                if (this.ordinals.put(Schema.validateName(str2), Integer.valueOf(i)) != null) {
                    throw new SchemaParseException("Duplicate enum symbol: " + str2);
                }
                i = i2;
            }
        }

        @Override // com.flurry.org.apache.avro.Schema.NamedSchema, com.flurry.org.apache.avro.Schema
        int computeHash() {
            return super.computeHash() + this.symbols.hashCode();
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof EnumSchema)) {
                return false;
            }
            EnumSchema enumSchema = (EnumSchema) obj;
            return equalCachedHash(enumSchema) && equalNames(enumSchema) && this.symbols.equals(enumSchema.symbols) && this.props.equals(enumSchema.props);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public int getEnumOrdinal(String str) {
            return this.ordinals.get(str).intValue();
        }

        @Override // com.flurry.org.apache.avro.Schema
        public List<String> getEnumSymbols() {
            return this.symbols;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean hasEnumSymbol(String str) {
            return this.ordinals.containsKey(str);
        }

        @Override // com.flurry.org.apache.avro.Schema
        void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            if (writeNameRef(names, jsonGenerator)) {
                return;
            }
            jsonGenerator.writeStartObject();
            jsonGenerator.writeStringField("type", "enum");
            writeName(names, jsonGenerator);
            if (getDoc() != null) {
                jsonGenerator.writeStringField("doc", getDoc());
            }
            jsonGenerator.writeArrayFieldStart("symbols");
            Iterator<String> it = this.symbols.iterator();
            while (it.hasNext()) {
                jsonGenerator.writeString(it.next());
            }
            jsonGenerator.writeEndArray();
            this.props.write(jsonGenerator);
            aliasesToJson(jsonGenerator);
            jsonGenerator.writeEndObject();
        }
    }

    public static class Field {
        private Set<String> aliases;
        private final JsonNode defaultValue;
        private final String doc;
        private final String name;
        private final Order order;
        private transient int position;
        private final Props props;
        private final Schema schema;

        public enum Order {
            ASCENDING,
            DESCENDING,
            IGNORE;

            private String name = name().toLowerCase();

            Order() {
            }
        }

        public Field(String str, Schema schema, String str2, JsonNode jsonNode) {
            this(str, schema, str2, jsonNode, Order.ASCENDING);
        }

        public Field(String str, Schema schema, String str2, JsonNode jsonNode, Order order) {
            this.position = -1;
            this.props = new Props(Schema.FIELD_RESERVED);
            this.name = Schema.validateName(str);
            this.schema = schema;
            this.doc = str2;
            this.defaultValue = jsonNode;
            this.order = order;
        }

        private boolean defaultValueEquals(JsonNode jsonNode) {
            if (this.defaultValue == null) {
                return jsonNode == null;
            }
            return Double.isNaN(this.defaultValue.getValueAsDouble()) ? Double.isNaN(jsonNode.getValueAsDouble()) : this.defaultValue.equals(jsonNode);
        }

        public void addAlias(String str) {
            if (this.aliases == null) {
                this.aliases = new LinkedHashSet();
            }
            this.aliases.add(str);
        }

        public synchronized void addProp(String str, String str2) {
            this.props.add(str, str2);
        }

        public Set<String> aliases() {
            return this.aliases == null ? Collections.emptySet() : Collections.unmodifiableSet(this.aliases);
        }

        public JsonNode defaultValue() {
            return this.defaultValue;
        }

        public String doc() {
            return this.doc;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof Field)) {
                return false;
            }
            Field field = (Field) obj;
            return this.name.equals(field.name) && this.schema.equals(field.schema) && defaultValueEquals(field.defaultValue) && this.props.equals(field.props);
        }

        public synchronized String getProp(String str) {
            return this.props.get(str);
        }

        public int hashCode() {
            return this.name.hashCode() + this.schema.computeHash();
        }

        public String name() {
            return this.name;
        }

        public Order order() {
            return this.order;
        }

        public int pos() {
            return this.position;
        }

        public Map<String, String> props() {
            return Collections.unmodifiableMap(this.props);
        }

        public Schema schema() {
            return this.schema;
        }

        public String toString() {
            return this.name + " type:" + this.schema.type + " pos:" + this.position;
        }
    }

    private static class FixedSchema extends NamedSchema {
        private final int size;

        public FixedSchema(Name name, String str, int i) {
            super(Type.FIXED, name, str);
            if (i < 0) {
                throw new IllegalArgumentException("Invalid fixed size: " + i);
            }
            this.size = i;
        }

        @Override // com.flurry.org.apache.avro.Schema.NamedSchema, com.flurry.org.apache.avro.Schema
        int computeHash() {
            return super.computeHash() + this.size;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof FixedSchema)) {
                return false;
            }
            FixedSchema fixedSchema = (FixedSchema) obj;
            return equalCachedHash(fixedSchema) && equalNames(fixedSchema) && this.size == fixedSchema.size && this.props.equals(fixedSchema.props);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public int getFixedSize() {
            return this.size;
        }

        @Override // com.flurry.org.apache.avro.Schema
        void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            if (writeNameRef(names, jsonGenerator)) {
                return;
            }
            jsonGenerator.writeStartObject();
            jsonGenerator.writeStringField("type", "fixed");
            writeName(names, jsonGenerator);
            if (getDoc() != null) {
                jsonGenerator.writeStringField("doc", getDoc());
            }
            jsonGenerator.writeNumberField(TapjoyConstants.TJC_DISPLAY_AD_SIZE, this.size);
            this.props.write(jsonGenerator);
            aliasesToJson(jsonGenerator);
            jsonGenerator.writeEndObject();
        }
    }

    private static class FloatSchema extends Schema {
        public FloatSchema() {
            super(Type.FLOAT);
        }
    }

    private static class IntSchema extends Schema {
        public IntSchema() {
            super(Type.INT);
        }
    }

    static class LockableArrayList<E> extends ArrayList<E> {
        private static final long serialVersionUID = 1;
        private boolean locked;

        public LockableArrayList() {
            this.locked = false;
        }

        public LockableArrayList(int i) {
            super(i);
            this.locked = false;
        }

        public LockableArrayList(List<E> list) {
            super(list);
            this.locked = false;
        }

        private void ensureUnlocked() {
            if (this.locked) {
                throw new IllegalStateException();
            }
        }

        @Override // java.util.ArrayList, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public boolean add(E e) {
            ensureUnlocked();
            return super.add(e);
        }

        @Override // java.util.ArrayList, java.util.AbstractList, java.util.List
        public boolean addAll(int i, Collection<? extends E> collection) {
            ensureUnlocked();
            return super.addAll(i, collection);
        }

        @Override // java.util.ArrayList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public boolean addAll(Collection<? extends E> collection) {
            ensureUnlocked();
            return super.addAll(collection);
        }

        @Override // java.util.ArrayList, java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public void clear() {
            ensureUnlocked();
            super.clear();
        }

        public List<E> lock() {
            this.locked = true;
            return this;
        }

        @Override // java.util.ArrayList, java.util.AbstractList, java.util.List
        public E remove(int i) {
            ensureUnlocked();
            return (E) super.remove(i);
        }

        @Override // java.util.ArrayList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public boolean remove(Object obj) {
            ensureUnlocked();
            return super.remove(obj);
        }

        @Override // java.util.ArrayList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public boolean removeAll(Collection<?> collection) {
            ensureUnlocked();
            return super.removeAll(collection);
        }

        @Override // java.util.ArrayList, java.util.AbstractCollection, java.util.Collection, java.util.List
        public boolean retainAll(Collection<?> collection) {
            ensureUnlocked();
            return super.retainAll(collection);
        }
    }

    private static class LongSchema extends Schema {
        public LongSchema() {
            super(Type.LONG);
        }
    }

    private static class MapSchema extends Schema {
        private final Schema valueType;

        public MapSchema(Schema schema) {
            super(Type.MAP);
            this.valueType = schema;
        }

        @Override // com.flurry.org.apache.avro.Schema
        int computeHash() {
            return super.computeHash() + this.valueType.computeHash();
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof MapSchema)) {
                return false;
            }
            MapSchema mapSchema = (MapSchema) obj;
            return equalCachedHash(mapSchema) && this.valueType.equals(mapSchema.valueType) && this.props.equals(mapSchema.props);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public Schema getValueType() {
            return this.valueType;
        }

        @Override // com.flurry.org.apache.avro.Schema
        void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            jsonGenerator.writeStartObject();
            jsonGenerator.writeStringField("type", "map");
            jsonGenerator.writeFieldName("values");
            this.valueType.toJson(names, jsonGenerator);
            this.props.write(jsonGenerator);
            jsonGenerator.writeEndObject();
        }
    }

    private static class Name {
        private final String full;
        private final String name;
        private final String space;

        public Name(String str, String str2) {
            if (str == null) {
                this.full = null;
                this.space = null;
                this.name = null;
                return;
            }
            int iLastIndexOf = str.lastIndexOf(46);
            if (iLastIndexOf < 0) {
                this.space = str2;
                this.name = Schema.validateName(str);
            } else {
                this.space = str.substring(0, iLastIndexOf);
                this.name = Schema.validateName(str.substring(iLastIndexOf + 1, str.length()));
            }
            this.full = this.space == null ? this.name : this.space + "." + this.name;
        }

        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof Name)) {
                return false;
            }
            Name name = (Name) obj;
            if (this.full == null) {
                return name.full == null;
            }
            return this.full.equals(name.full);
        }

        public String getQualified(String str) {
            return (this.space == null || this.space.equals(str)) ? this.name : this.full;
        }

        public int hashCode() {
            if (this.full == null) {
                return 0;
            }
            return this.full.hashCode();
        }

        public String toString() {
            return this.full;
        }

        public void writeName(Names names, JsonGenerator jsonGenerator) throws IOException {
            if (this.name != null) {
                jsonGenerator.writeStringField(Servlets.PARAMETER_NAME, this.name);
            }
            if (this.space != null) {
                if (!this.space.equals(names.space())) {
                    jsonGenerator.writeStringField("namespace", this.space);
                }
                if (names.space() == null) {
                    names.space(this.space);
                }
            }
        }
    }

    private static abstract class NamedSchema extends Schema {
        Set<Name> aliases;
        final String doc;
        final Name name;

        public NamedSchema(Type type, Name name, String str) {
            super(type);
            this.name = name;
            this.doc = str;
            if (PRIMITIVES.containsKey(name.full)) {
                throw new AvroTypeException("Schemas may not be named after primitives: " + name.full);
            }
        }

        @Override // com.flurry.org.apache.avro.Schema
        public void addAlias(String str) {
            if (this.aliases == null) {
                this.aliases = new LinkedHashSet();
            }
            this.aliases.add(new Name(str, this.name.space));
        }

        public void aliasesToJson(JsonGenerator jsonGenerator) throws IOException {
            if (this.aliases == null || this.aliases.size() == 0) {
                return;
            }
            jsonGenerator.writeFieldName("aliases");
            jsonGenerator.writeStartArray();
            Iterator<Name> it = this.aliases.iterator();
            while (it.hasNext()) {
                jsonGenerator.writeString(it.next().getQualified(this.name.space));
            }
            jsonGenerator.writeEndArray();
        }

        @Override // com.flurry.org.apache.avro.Schema
        int computeHash() {
            return super.computeHash() + this.name.hashCode();
        }

        public boolean equalNames(NamedSchema namedSchema) {
            return this.name.equals(namedSchema.name);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public Set<String> getAliases() {
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            if (this.aliases != null) {
                Iterator<Name> it = this.aliases.iterator();
                while (it.hasNext()) {
                    linkedHashSet.add(it.next().full);
                }
            }
            return linkedHashSet;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public String getDoc() {
            return this.doc;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public String getFullName() {
            return this.name.full;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public String getName() {
            return this.name.name;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public String getNamespace() {
            return this.name.space;
        }

        public void writeName(Names names, JsonGenerator jsonGenerator) throws IOException {
            this.name.writeName(names, jsonGenerator);
        }

        public boolean writeNameRef(Names names, JsonGenerator jsonGenerator) throws IOException {
            if (equals(names.get((Object) this.name))) {
                jsonGenerator.writeString(this.name.getQualified(names.space()));
                return true;
            }
            if (this.name.name != null) {
                names.put(this.name, (Schema) this);
            }
            return false;
        }
    }

    static class Names extends LinkedHashMap<Name, Schema> {
        private String space;

        public Names() {
        }

        public Names(String str) {
            this.space = str;
        }

        public void add(Schema schema) {
            put(((NamedSchema) schema).name, schema);
        }

        public boolean contains(Schema schema) {
            return get((Object) ((NamedSchema) schema).name) != null;
        }

        @Override // java.util.LinkedHashMap, java.util.HashMap, java.util.AbstractMap, java.util.Map
        public Schema get(Object obj) {
            Name name;
            if (obj instanceof String) {
                Type type = Schema.PRIMITIVES.get((String) obj);
                if (type != null) {
                    return Schema.create(type);
                }
                name = new Name((String) obj, this.space);
            } else {
                name = (Name) obj;
            }
            return (Schema) super.get((Object) name);
        }

        @Override // java.util.HashMap, java.util.AbstractMap, java.util.Map
        public Schema put(Name name, Schema schema) {
            if (containsKey(name)) {
                throw new SchemaParseException("Can't redefine: " + name);
            }
            return (Schema) super.put(name, schema);
        }

        public String space() {
            return this.space;
        }

        public void space(String str) {
            this.space = str;
        }
    }

    private static class NullSchema extends Schema {
        public NullSchema() {
            super(Type.NULL);
        }
    }

    public static class Parser {
        private Names names = new Names();
        private boolean validate = true;

        private Schema parse(JsonParser jsonParser) throws IOException {
            boolean zBooleanValue = ((Boolean) Schema.validateNames.get()).booleanValue();
            try {
                try {
                    Schema.validateNames.set(Boolean.valueOf(this.validate));
                    Schema schema = Schema.parse(Schema.MAPPER.readTree(jsonParser), this.names);
                    Schema.validateNames.set(Boolean.valueOf(zBooleanValue));
                    return schema;
                } catch (JsonParseException e) {
                    throw new SchemaParseException(e);
                }
            } catch (Throwable th) {
                Schema.validateNames.set(Boolean.valueOf(zBooleanValue));
                throw th;
            }
        }

        public Parser addTypes(Map<String, Schema> map) {
            Iterator<Schema> it = map.values().iterator();
            while (it.hasNext()) {
                this.names.add(it.next());
            }
            return this;
        }

        public Map<String, Schema> getTypes() {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            for (Schema schema : this.names.values()) {
                linkedHashMap.put(schema.getFullName(), schema);
            }
            return linkedHashMap;
        }

        public boolean getValidate() {
            return this.validate;
        }

        public Schema parse(File file) throws IOException {
            return parse(Schema.FACTORY.createJsonParser(file));
        }

        public Schema parse(InputStream inputStream) throws IOException {
            return parse(Schema.FACTORY.createJsonParser(inputStream));
        }

        public Schema parse(String str) {
            try {
                return parse(Schema.FACTORY.createJsonParser(new StringReader(str)));
            } catch (IOException e) {
                throw new SchemaParseException(e);
            }
        }

        public Parser setValidate(boolean z) {
            this.validate = z;
            return this;
        }
    }

    static final class Props extends LinkedHashMap<String, String> {
        private Set<String> reserved;

        public Props(Set<String> set) {
            super(1);
            this.reserved = set;
        }

        public void add(String str, String str2) {
            if (this.reserved.contains(str)) {
                throw new AvroRuntimeException("Can't set reserved property: " + str);
            }
            if (str2 == null) {
                throw new AvroRuntimeException("Can't set a property to null: " + str);
            }
            String str3 = get(str);
            if (str3 == null) {
                put(str, str2);
            } else if (!str3.equals(str2)) {
                throw new AvroRuntimeException("Can't overwrite property: " + str);
            }
        }

        public void write(JsonGenerator jsonGenerator) throws IOException {
            for (Map.Entry<String, String> entry : entrySet()) {
                jsonGenerator.writeStringField(entry.getKey(), entry.getValue());
            }
        }
    }

    private static class RecordSchema extends NamedSchema {
        private Map<String, Field> fieldMap;
        private List<Field> fields;
        private final boolean isError;

        public RecordSchema(Name name, String str, boolean z) {
            super(Type.RECORD, name, str);
            this.isError = z;
        }

        @Override // com.flurry.org.apache.avro.Schema.NamedSchema, com.flurry.org.apache.avro.Schema
        int computeHash() {
            Map map = (Map) Schema.SEEN_HASHCODE.get();
            if (map.containsKey(this)) {
                return 0;
            }
            boolean zIsEmpty = map.isEmpty();
            try {
                map.put(this, this);
                int iComputeHash = super.computeHash() + this.fields.hashCode();
            } finally {
                if (zIsEmpty) {
                    map.clear();
                }
            }
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof RecordSchema)) {
                return false;
            }
            RecordSchema recordSchema = (RecordSchema) obj;
            if (equalCachedHash(recordSchema) && equalNames(recordSchema) && this.props.equals(recordSchema.props)) {
                Set set = (Set) Schema.SEEN_EQUALS.get();
                SeenPair seenPair = new SeenPair(this, obj);
                if (set.contains(seenPair)) {
                    return true;
                }
                boolean zIsEmpty = set.isEmpty();
                try {
                    set.add(seenPair);
                    boolean zEquals = this.fields.equals(((RecordSchema) obj).fields);
                } finally {
                    if (zIsEmpty) {
                        set.clear();
                    }
                }
            }
            return false;
        }

        @Override // com.flurry.org.apache.avro.Schema
        void fieldsToJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            jsonGenerator.writeStartArray();
            for (Field field : this.fields) {
                jsonGenerator.writeStartObject();
                jsonGenerator.writeStringField(Servlets.PARAMETER_NAME, field.name());
                jsonGenerator.writeFieldName("type");
                field.schema().toJson(names, jsonGenerator);
                if (field.doc() != null) {
                    jsonGenerator.writeStringField("doc", field.doc());
                }
                if (field.defaultValue() != null) {
                    jsonGenerator.writeFieldName("default");
                    jsonGenerator.writeTree(field.defaultValue());
                }
                if (field.order() != Field.Order.ASCENDING) {
                    jsonGenerator.writeStringField("order", field.order().name);
                }
                if (field.aliases != null && field.aliases.size() != 0) {
                    jsonGenerator.writeFieldName("aliases");
                    jsonGenerator.writeStartArray();
                    Iterator it = field.aliases.iterator();
                    while (it.hasNext()) {
                        jsonGenerator.writeString((String) it.next());
                    }
                    jsonGenerator.writeEndArray();
                }
                field.props.write(jsonGenerator);
                jsonGenerator.writeEndObject();
            }
            jsonGenerator.writeEndArray();
        }

        @Override // com.flurry.org.apache.avro.Schema
        public Field getField(String str) {
            if (this.fieldMap == null) {
                throw new AvroRuntimeException("Schema fields not set yet");
            }
            return this.fieldMap.get(str);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public List<Field> getFields() {
            if (this.fields == null) {
                throw new AvroRuntimeException("Schema fields not set yet");
            }
            return this.fields;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean isError() {
            return this.isError;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public void setFields(List<Field> list) {
            if (this.fields != null) {
                throw new AvroRuntimeException("Fields are already set");
            }
            int i = 0;
            this.fieldMap = new HashMap();
            LockableArrayList lockableArrayList = new LockableArrayList();
            for (Field field : list) {
                if (field.position != -1) {
                    throw new AvroRuntimeException("Field already used: " + field);
                }
                field.position = i;
                this.fieldMap.put(field.name(), field);
                lockableArrayList.add(field);
                i++;
            }
            this.fields = lockableArrayList.lock();
            this.hashCode = Integer.MIN_VALUE;
        }

        @Override // com.flurry.org.apache.avro.Schema
        void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            if (writeNameRef(names, jsonGenerator)) {
                return;
            }
            String str = names.space;
            jsonGenerator.writeStartObject();
            jsonGenerator.writeStringField("type", this.isError ? "error" : "record");
            writeName(names, jsonGenerator);
            names.space = this.name.space;
            if (getDoc() != null) {
                jsonGenerator.writeStringField("doc", getDoc());
            }
            jsonGenerator.writeFieldName("fields");
            fieldsToJson(names, jsonGenerator);
            this.props.write(jsonGenerator);
            aliasesToJson(jsonGenerator);
            jsonGenerator.writeEndObject();
            names.space = str;
        }
    }

    private static class SeenPair {
        private Object s1;
        private Object s2;

        private SeenPair(Object obj, Object obj2) {
            this.s1 = obj;
            this.s2 = obj2;
        }

        public boolean equals(Object obj) {
            return this.s1 == ((SeenPair) obj).s1 && this.s2 == ((SeenPair) obj).s2;
        }

        public int hashCode() {
            return System.identityHashCode(this.s1) + System.identityHashCode(this.s2);
        }
    }

    private static class StringSchema extends Schema {
        public StringSchema() {
            super(Type.STRING);
        }
    }

    public enum Type {
        RECORD,
        ENUM,
        ARRAY,
        MAP,
        UNION,
        FIXED,
        STRING,
        BYTES,
        INT,
        LONG,
        FLOAT,
        DOUBLE,
        BOOLEAN,
        NULL;

        private String name = name().toLowerCase();

        Type() {
        }

        public String getName() {
            return this.name;
        }
    }

    private static class UnionSchema extends Schema {
        private final Map<String, Integer> indexByName;
        private final List<Schema> types;

        public UnionSchema(LockableArrayList<Schema> lockableArrayList) {
            super(Type.UNION);
            this.indexByName = new HashMap();
            this.types = lockableArrayList.lock();
            int i = 0;
            for (Schema schema : lockableArrayList) {
                if (schema.getType() == Type.UNION) {
                    throw new AvroRuntimeException("Nested union: " + this);
                }
                String fullName = schema.getFullName();
                if (fullName == null) {
                    throw new AvroRuntimeException("Nameless in union:" + this);
                }
                int i2 = i + 1;
                if (this.indexByName.put(fullName, Integer.valueOf(i)) != null) {
                    throw new AvroRuntimeException("Duplicate in union:" + fullName);
                }
                i = i2;
            }
        }

        @Override // com.flurry.org.apache.avro.Schema
        public void addProp(String str, String str2) {
            throw new AvroRuntimeException("Can't set properties on a union: " + this);
        }

        @Override // com.flurry.org.apache.avro.Schema
        int computeHash() {
            int iComputeHash = super.computeHash();
            Iterator<Schema> it = this.types.iterator();
            while (it.hasNext()) {
                iComputeHash += it.next().computeHash();
            }
            return iComputeHash;
        }

        @Override // com.flurry.org.apache.avro.Schema
        public boolean equals(Object obj) {
            if (obj == this) {
                return true;
            }
            if (!(obj instanceof UnionSchema)) {
                return false;
            }
            UnionSchema unionSchema = (UnionSchema) obj;
            return equalCachedHash(unionSchema) && this.types.equals(unionSchema.types) && this.props.equals(unionSchema.props);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public Integer getIndexNamed(String str) {
            return this.indexByName.get(str);
        }

        @Override // com.flurry.org.apache.avro.Schema
        public List<Schema> getTypes() {
            return this.types;
        }

        @Override // com.flurry.org.apache.avro.Schema
        void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
            jsonGenerator.writeStartArray();
            Iterator<Schema> it = this.types.iterator();
            while (it.hasNext()) {
                it.next().toJson(names, jsonGenerator);
            }
            jsonGenerator.writeEndArray();
        }
    }

    static {
        FACTORY.enable(JsonParser.Feature.ALLOW_COMMENTS);
        FACTORY.setCodec(MAPPER);
        SCHEMA_RESERVED = new HashSet();
        Collections.addAll(SCHEMA_RESERVED, "doc", "fields", "items", Servlets.PARAMETER_NAME, "namespace", TapjoyConstants.TJC_DISPLAY_AD_SIZE, "symbols", "values", "type");
        FIELD_RESERVED = new HashSet();
        Collections.addAll(FIELD_RESERVED, "default", "doc", Servlets.PARAMETER_NAME, "order", "type");
        SEEN_EQUALS = new ThreadLocal<Set>() { // from class: com.flurry.org.apache.avro.Schema.1
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // java.lang.ThreadLocal
            public Set initialValue() {
                return new HashSet();
            }
        };
        SEEN_HASHCODE = new ThreadLocal<Map>() { // from class: com.flurry.org.apache.avro.Schema.2
            /* JADX INFO: Access modifiers changed from: protected */
            @Override // java.lang.ThreadLocal
            public Map initialValue() {
                return new IdentityHashMap();
            }
        };
        PRIMITIVES = new HashMap();
        PRIMITIVES.put("string", Type.STRING);
        PRIMITIVES.put("bytes", Type.BYTES);
        PRIMITIVES.put("int", Type.INT);
        PRIMITIVES.put("long", Type.LONG);
        PRIMITIVES.put("float", Type.FLOAT);
        PRIMITIVES.put("double", Type.DOUBLE);
        PRIMITIVES.put("boolean", Type.BOOLEAN);
        PRIMITIVES.put("null", Type.NULL);
        validateNames = new ThreadLocal<Boolean>() { // from class: com.flurry.org.apache.avro.Schema.3
            /* JADX INFO: Access modifiers changed from: protected */
            /* JADX WARN: Can't rename method to resolve collision */
            @Override // java.lang.ThreadLocal
            public Boolean initialValue() {
                return true;
            }
        };
    }

    Schema(Type type) {
        this.type = type;
    }

    public static Schema applyAliases(Schema schema, Schema schema2) {
        if (schema == schema2) {
            return schema;
        }
        IdentityHashMap identityHashMap = new IdentityHashMap(1);
        HashMap map = new HashMap(1);
        HashMap map2 = new HashMap(1);
        getAliases(schema2, identityHashMap, map, map2);
        if (map.size() == 0 && map2.size() == 0) {
            return schema;
        }
        identityHashMap.clear();
        return applyAliases(schema, identityHashMap, map, map2);
    }

    private static Schema applyAliases(Schema schema, Map<Schema, Schema> map, Map<Name, Name> map2, Map<Name, Map<String, String>> map3) {
        Name name = schema instanceof NamedSchema ? ((NamedSchema) schema).name : null;
        Schema schemaCreateFixed = schema;
        switch (schema.getType()) {
            case RECORD:
                if (map.containsKey(schema)) {
                    return map.get(schema);
                }
                if (map2.containsKey(name)) {
                    name = map2.get(name);
                }
                schemaCreateFixed = createRecord(name.full, schema.getDoc(), null, schema.isError());
                map.put(schema, schemaCreateFixed);
                ArrayList arrayList = new ArrayList();
                for (Field field : schema.getFields()) {
                    Field field2 = new Field(getFieldAlias(name, field.name, map3), applyAliases(field.schema, map, map2, map3), field.doc, field.defaultValue, field.order);
                    field2.props.putAll(field.props);
                    arrayList.add(field2);
                }
                schemaCreateFixed.setFields(arrayList);
                break;
                break;
            case ENUM:
                if (map2.containsKey(name)) {
                    schemaCreateFixed = createEnum(map2.get(name).full, schema.getDoc(), null, schema.getEnumSymbols());
                }
                break;
            case ARRAY:
                Schema schemaApplyAliases = applyAliases(schema.getElementType(), map, map2, map3);
                if (schemaApplyAliases != schema.getElementType()) {
                    schemaCreateFixed = createArray(schemaApplyAliases);
                }
                break;
            case MAP:
                Schema schemaApplyAliases2 = applyAliases(schema.getValueType(), map, map2, map3);
                if (schemaApplyAliases2 != schema.getValueType()) {
                    schemaCreateFixed = createMap(schemaApplyAliases2);
                }
                break;
            case UNION:
                ArrayList arrayList2 = new ArrayList();
                Iterator<Schema> it = schema.getTypes().iterator();
                while (it.hasNext()) {
                    arrayList2.add(applyAliases(it.next(), map, map2, map3));
                }
                schemaCreateFixed = createUnion(arrayList2);
                break;
            case FIXED:
                if (map2.containsKey(name)) {
                    schemaCreateFixed = createFixed(map2.get(name).full, schema.getDoc(), null, schema.getFixedSize());
                }
                break;
        }
        if (schemaCreateFixed != schema) {
            schemaCreateFixed.props.putAll(schema.props);
        }
        return schemaCreateFixed;
    }

    public static Schema create(Type type) {
        switch (type) {
            case STRING:
                return new StringSchema();
            case BYTES:
                return new BytesSchema();
            case INT:
                return new IntSchema();
            case LONG:
                return new LongSchema();
            case FLOAT:
                return new FloatSchema();
            case DOUBLE:
                return new DoubleSchema();
            case BOOLEAN:
                return new BooleanSchema();
            case NULL:
                return new NullSchema();
            default:
                throw new AvroRuntimeException("Can't create a: " + type);
        }
    }

    public static Schema createArray(Schema schema) {
        return new ArraySchema(schema);
    }

    public static Schema createEnum(String str, String str2, String str3, List<String> list) {
        return new EnumSchema(new Name(str, str3), str2, new LockableArrayList(list));
    }

    public static Schema createFixed(String str, String str2, String str3, int i) {
        return new FixedSchema(new Name(str, str3), str2, i);
    }

    public static Schema createMap(Schema schema) {
        return new MapSchema(schema);
    }

    public static Schema createRecord(String str, String str2, String str3, boolean z) {
        return new RecordSchema(new Name(str, str3), str2, z);
    }

    public static Schema createRecord(List<Field> list) {
        Schema schemaCreateRecord = createRecord(null, null, null, false);
        schemaCreateRecord.setFields(list);
        return schemaCreateRecord;
    }

    public static Schema createUnion(List<Schema> list) {
        return new UnionSchema(new LockableArrayList(list));
    }

    private static void getAliases(Schema schema, Map<Schema, Schema> map, Map<Name, Name> map2, Map<Name, Map<String, String>> map3) {
        if (schema instanceof NamedSchema) {
            NamedSchema namedSchema = (NamedSchema) schema;
            if (namedSchema.aliases != null) {
                Iterator<Name> it = namedSchema.aliases.iterator();
                while (it.hasNext()) {
                    map2.put(it.next(), namedSchema.name);
                }
            }
        }
        switch (schema.getType()) {
            case RECORD:
                if (!map.containsKey(schema)) {
                    map.put(schema, schema);
                    RecordSchema recordSchema = (RecordSchema) schema;
                    for (Field field : schema.getFields()) {
                        if (field.aliases != null) {
                            for (String str : field.aliases) {
                                Map<String, String> map4 = map3.get(recordSchema.name);
                                if (map4 == null) {
                                    Name name = recordSchema.name;
                                    map4 = new HashMap<>();
                                    map3.put(name, map4);
                                }
                                map4.put(str, field.name);
                            }
                        }
                        getAliases(field.schema, map, map2, map3);
                    }
                    if (recordSchema.aliases != null && map3.containsKey(recordSchema.name)) {
                        Iterator<Name> it2 = recordSchema.aliases.iterator();
                        while (it2.hasNext()) {
                            map3.put(it2.next(), map3.get(recordSchema.name));
                        }
                        break;
                    }
                }
                break;
            case ARRAY:
                getAliases(schema.getElementType(), map, map2, map3);
                break;
            case MAP:
                getAliases(schema.getValueType(), map, map2, map3);
                break;
            case UNION:
                Iterator<Schema> it3 = schema.getTypes().iterator();
                while (it3.hasNext()) {
                    getAliases(it3.next(), map, map2, map3);
                }
                break;
        }
    }

    private static String getFieldAlias(Name name, String str, Map<Name, Map<String, String>> map) {
        String str2;
        Map<String, String> map2 = map.get(name);
        return (map2 == null || (str2 = map2.get(str)) == null) ? str : str2;
    }

    private static String getOptionalText(JsonNode jsonNode, String str) {
        JsonNode jsonNode2 = jsonNode.get(str);
        if (jsonNode2 != null) {
            return jsonNode2.getTextValue();
        }
        return null;
    }

    private static String getRequiredText(JsonNode jsonNode, String str, String str2) {
        String optionalText = getOptionalText(jsonNode, str);
        if (optionalText == null) {
            throw new SchemaParseException(str2 + ": " + jsonNode);
        }
        return optionalText;
    }

    static Schema parse(JsonNode jsonNode, Names names) {
        Schema recordSchema;
        Set<String> aliases;
        if (jsonNode.isTextual()) {
            Schema schema = names.get((Object) jsonNode.getTextValue());
            if (schema == null) {
                throw new SchemaParseException("Undefined name: " + jsonNode);
            }
            return schema;
        }
        if (!jsonNode.isObject()) {
            if (!jsonNode.isArray()) {
                throw new SchemaParseException("Schema not yet supported: " + jsonNode);
            }
            LockableArrayList lockableArrayList = new LockableArrayList(jsonNode.size());
            Iterator<JsonNode> it = jsonNode.iterator();
            while (it.hasNext()) {
                lockableArrayList.add(parse(it.next(), names));
            }
            return new UnionSchema(lockableArrayList);
        }
        String requiredText = getRequiredText(jsonNode, "type", "No type");
        Name name = null;
        String strSpace = null;
        String optionalText = null;
        if (requiredText.equals("record") || requiredText.equals("error") || requiredText.equals("enum") || requiredText.equals("fixed")) {
            String optionalText2 = getOptionalText(jsonNode, "namespace");
            optionalText = getOptionalText(jsonNode, "doc");
            if (optionalText2 == null) {
                optionalText2 = names.space();
            }
            name = new Name(getRequiredText(jsonNode, Servlets.PARAMETER_NAME, "No name in schema"), optionalText2);
            if (name.space != null) {
                strSpace = names.space();
                names.space(name.space);
            }
        }
        if (PRIMITIVES.containsKey(requiredText)) {
            recordSchema = create(PRIMITIVES.get(requiredText));
        } else if (requiredText.equals("record") || requiredText.equals("error")) {
            ArrayList arrayList = new ArrayList();
            recordSchema = new RecordSchema(name, optionalText, requiredText.equals("error"));
            if (name != null) {
                names.add(recordSchema);
            }
            JsonNode jsonNode2 = jsonNode.get("fields");
            if (jsonNode2 == null || !jsonNode2.isArray()) {
                throw new SchemaParseException("Record has no fields: " + jsonNode);
            }
            for (JsonNode jsonNode3 : jsonNode2) {
                String requiredText2 = getRequiredText(jsonNode3, Servlets.PARAMETER_NAME, "No field name");
                String optionalText3 = getOptionalText(jsonNode3, "doc");
                JsonNode jsonNode4 = jsonNode3.get("type");
                if (jsonNode4 == null) {
                    throw new SchemaParseException("No field type: " + jsonNode3);
                }
                if (jsonNode4.isTextual() && names.get((Object) jsonNode4.getTextValue()) == null) {
                    throw new SchemaParseException(jsonNode4 + " is not a defined name. The type of the \"" + requiredText2 + "\" field must be a defined name or a {\"type\": ...} expression.");
                }
                Schema schema2 = parse(jsonNode4, names);
                Field.Order orderValueOf = Field.Order.ASCENDING;
                JsonNode jsonNode5 = jsonNode3.get("order");
                if (jsonNode5 != null) {
                    orderValueOf = Field.Order.valueOf(jsonNode5.getTextValue().toUpperCase());
                }
                JsonNode doubleNode = jsonNode3.get("default");
                if (doubleNode != null && ((Type.FLOAT.equals(schema2.getType()) || Type.DOUBLE.equals(schema2.getType())) && doubleNode.isTextual())) {
                    doubleNode = new DoubleNode(Double.valueOf(doubleNode.getTextValue()).doubleValue());
                }
                Field field = new Field(requiredText2, schema2, optionalText3, doubleNode, orderValueOf);
                Iterator<String> fieldNames = jsonNode3.getFieldNames();
                while (fieldNames.hasNext()) {
                    String next = fieldNames.next();
                    String textValue = jsonNode3.get(next).getTextValue();
                    if (!FIELD_RESERVED.contains(next) && textValue != null) {
                        field.addProp(next, textValue);
                    }
                }
                field.aliases = parseAliases(jsonNode3);
                arrayList.add(field);
            }
            recordSchema.setFields(arrayList);
        } else if (requiredText.equals("enum")) {
            JsonNode jsonNode6 = jsonNode.get("symbols");
            if (jsonNode6 == null || !jsonNode6.isArray()) {
                throw new SchemaParseException("Enum has no symbols: " + jsonNode);
            }
            LockableArrayList lockableArrayList2 = new LockableArrayList();
            Iterator<JsonNode> it2 = jsonNode6.iterator();
            while (it2.hasNext()) {
                lockableArrayList2.add(it2.next().getTextValue());
            }
            recordSchema = new EnumSchema(name, optionalText, lockableArrayList2);
            if (name != null) {
                names.add(recordSchema);
            }
        } else if (requiredText.equals("array")) {
            JsonNode jsonNode7 = jsonNode.get("items");
            if (jsonNode7 == null) {
                throw new SchemaParseException("Array has no items type: " + jsonNode);
            }
            recordSchema = new ArraySchema(parse(jsonNode7, names));
        } else if (requiredText.equals("map")) {
            JsonNode jsonNode8 = jsonNode.get("values");
            if (jsonNode8 == null) {
                throw new SchemaParseException("Map has no values type: " + jsonNode);
            }
            recordSchema = new MapSchema(parse(jsonNode8, names));
        } else {
            if (!requiredText.equals("fixed")) {
                throw new SchemaParseException("Type not supported: " + requiredText);
            }
            JsonNode jsonNode9 = jsonNode.get(TapjoyConstants.TJC_DISPLAY_AD_SIZE);
            if (jsonNode9 == null || !jsonNode9.isInt()) {
                throw new SchemaParseException("Invalid or no size: " + jsonNode);
            }
            recordSchema = new FixedSchema(name, optionalText, jsonNode9.getIntValue());
            if (name != null) {
                names.add(recordSchema);
            }
        }
        Iterator<String> fieldNames2 = jsonNode.getFieldNames();
        while (fieldNames2.hasNext()) {
            String next2 = fieldNames2.next();
            String textValue2 = jsonNode.get(next2).getTextValue();
            if (!SCHEMA_RESERVED.contains(next2) && textValue2 != null) {
                recordSchema.addProp(next2, textValue2);
            }
        }
        if (strSpace != null) {
            names.space(strSpace);
        }
        if (!(recordSchema instanceof NamedSchema) || (aliases = parseAliases(jsonNode)) == null) {
            return recordSchema;
        }
        Iterator<String> it3 = aliases.iterator();
        while (it3.hasNext()) {
            recordSchema.addAlias(it3.next());
        }
        return recordSchema;
    }

    public static Schema parse(File file) throws IOException {
        return new Parser().parse(file);
    }

    public static Schema parse(InputStream inputStream) throws IOException {
        return new Parser().parse(inputStream);
    }

    public static Schema parse(String str) {
        return new Parser().parse(str);
    }

    public static Schema parse(String str, boolean z) {
        return new Parser().setValidate(z).parse(str);
    }

    private static Set<String> parseAliases(JsonNode jsonNode) {
        JsonNode jsonNode2 = jsonNode.get("aliases");
        if (jsonNode2 == null) {
            return null;
        }
        if (!jsonNode2.isArray()) {
            throw new SchemaParseException("aliases not an array: " + jsonNode);
        }
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        for (JsonNode jsonNode3 : jsonNode2) {
            if (!jsonNode3.isTextual()) {
                throw new SchemaParseException("alias not a string: " + jsonNode3);
            }
            linkedHashSet.add(jsonNode3.getTextValue());
        }
        return linkedHashSet;
    }

    static JsonNode parseJson(String str) {
        try {
            return MAPPER.readTree(FACTORY.createJsonParser(new StringReader(str)));
        } catch (JsonParseException e) {
            throw new RuntimeException(e);
        } catch (IOException e2) {
            throw new RuntimeException(e2);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static String validateName(String str) {
        if (validateNames.get().booleanValue()) {
            int length = str.length();
            if (length == 0) {
                throw new SchemaParseException("Empty name");
            }
            char cCharAt = str.charAt(0);
            if (!Character.isLetter(cCharAt) && cCharAt != '_') {
                throw new SchemaParseException("Illegal initial character: " + str);
            }
            for (int i = 1; i < length; i++) {
                char cCharAt2 = str.charAt(i);
                if (!Character.isLetterOrDigit(cCharAt2) && cCharAt2 != '_') {
                    throw new SchemaParseException("Illegal character in: " + str);
                }
            }
        }
        return str;
    }

    public void addAlias(String str) {
        throw new AvroRuntimeException("Not a named type: " + this);
    }

    public synchronized void addProp(String str, String str2) {
        this.props.add(str, str2);
        this.hashCode = Integer.MIN_VALUE;
    }

    int computeHash() {
        return getType().hashCode() + this.props.hashCode();
    }

    final boolean equalCachedHash(Schema schema) {
        return this.hashCode == schema.hashCode || this.hashCode == Integer.MIN_VALUE || schema.hashCode == Integer.MIN_VALUE;
    }

    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (!(obj instanceof Schema)) {
            return false;
        }
        Schema schema = (Schema) obj;
        if (this.type != schema.type) {
            return false;
        }
        return equalCachedHash(schema) && this.props.equals(schema.props);
    }

    void fieldsToJson(Names names, JsonGenerator jsonGenerator) throws IOException {
        throw new AvroRuntimeException("Not a record: " + this);
    }

    public Set<String> getAliases() {
        throw new AvroRuntimeException("Not a named type: " + this);
    }

    public String getDoc() {
        return null;
    }

    public Schema getElementType() {
        throw new AvroRuntimeException("Not an array: " + this);
    }

    public int getEnumOrdinal(String str) {
        throw new AvroRuntimeException("Not an enum: " + this);
    }

    public List<String> getEnumSymbols() {
        throw new AvroRuntimeException("Not an enum: " + this);
    }

    public Field getField(String str) {
        throw new AvroRuntimeException("Not a record: " + this);
    }

    public List<Field> getFields() {
        throw new AvroRuntimeException("Not a record: " + this);
    }

    public int getFixedSize() {
        throw new AvroRuntimeException("Not fixed: " + this);
    }

    public String getFullName() {
        return getName();
    }

    public Integer getIndexNamed(String str) {
        throw new AvroRuntimeException("Not a union: " + this);
    }

    public String getName() {
        return this.type.name;
    }

    public String getNamespace() {
        throw new AvroRuntimeException("Not a named type: " + this);
    }

    public synchronized String getProp(String str) {
        return this.props.get(str);
    }

    public Map<String, String> getProps() {
        return Collections.unmodifiableMap(this.props);
    }

    public Type getType() {
        return this.type;
    }

    public List<Schema> getTypes() {
        throw new AvroRuntimeException("Not a union: " + this);
    }

    public Schema getValueType() {
        throw new AvroRuntimeException("Not a map: " + this);
    }

    public boolean hasEnumSymbol(String str) {
        throw new AvroRuntimeException("Not an enum: " + this);
    }

    public final int hashCode() {
        if (this.hashCode == Integer.MIN_VALUE) {
            this.hashCode = computeHash();
        }
        return this.hashCode;
    }

    public boolean isError() {
        throw new AvroRuntimeException("Not a record: " + this);
    }

    public void setFields(List<Field> list) {
        throw new AvroRuntimeException("Not a record: " + this);
    }

    void toJson(Names names, JsonGenerator jsonGenerator) throws IOException {
        if (this.props.size() == 0) {
            jsonGenerator.writeString(getName());
            return;
        }
        jsonGenerator.writeStartObject();
        jsonGenerator.writeStringField("type", getName());
        this.props.write(jsonGenerator);
        jsonGenerator.writeEndObject();
    }

    public String toString() {
        return toString(false);
    }

    public String toString(boolean z) {
        try {
            StringWriter stringWriter = new StringWriter();
            JsonGenerator jsonGeneratorCreateJsonGenerator = FACTORY.createJsonGenerator(stringWriter);
            if (z) {
                jsonGeneratorCreateJsonGenerator.useDefaultPrettyPrinter();
            }
            toJson(new Names(), jsonGeneratorCreateJsonGenerator);
            jsonGeneratorCreateJsonGenerator.flush();
            return stringWriter.toString();
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
        }
    }
}
