package com.flurry.org.apache.avro.specific;

import com.flurry.org.apache.avro.AvroRuntimeException;
import com.flurry.org.apache.avro.AvroTypeException;
import com.flurry.org.apache.avro.Protocol;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.generic.GenericData;
import com.flurry.org.apache.avro.io.DatumReader;
import java.lang.reflect.Constructor;
import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;
import java.nio.ByteBuffer;
import java.util.Collection;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.WeakHashMap;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public class SpecificData extends GenericData {
    private Map<String, Class> classCache;
    private final ClassLoader classLoader;
    private final WeakHashMap<Type, Schema> schemaCache;
    private static final SpecificData INSTANCE = new SpecificData();
    private static final Class<?>[] NO_ARG = new Class[0];
    private static final Class<?>[] SCHEMA_ARG = {Schema.class};
    private static final Map<Class, Constructor> CTOR_CACHE = new ConcurrentHashMap();
    private static final Class NO_CLASS = new Object() { // from class: com.flurry.org.apache.avro.specific.SpecificData.1
    }.getClass();
    private static final Schema NULL_SCHEMA = Schema.create(Schema.Type.NULL);

    public interface SchemaConstructable {
    }

    protected SpecificData() {
        this(SpecificData.class.getClassLoader());
    }

    public SpecificData(ClassLoader classLoader) {
        this.classCache = new ConcurrentHashMap();
        this.schemaCache = new WeakHashMap<>();
        this.classLoader = classLoader;
    }

    @Override // com.flurry.org.apache.avro.generic.GenericData
    public DatumReader createDatumReader(Schema schema) {
        return new SpecificDatumReader(schema, schema, this);
    }

    public static SpecificData get() {
        return INSTANCE;
    }

    @Override // com.flurry.org.apache.avro.generic.GenericData
    protected boolean isEnum(Object datum) {
        return (datum instanceof Enum) || super.isEnum(datum);
    }

    @Override // com.flurry.org.apache.avro.generic.GenericData
    protected Schema getEnumSchema(Object datum) {
        return datum instanceof Enum ? getSchema(datum.getClass()) : super.getEnumSchema(datum);
    }

    public Class getClass(Schema schema) {
        switch (schema.getType()) {
            case FIXED:
            case RECORD:
            case ENUM:
                String name = schema.getFullName();
                if (name == null) {
                    return null;
                }
                Class<?> clsLoadClass = this.classCache.get(name);
                if (clsLoadClass == null) {
                    try {
                        clsLoadClass = this.classLoader.loadClass(getClassName(schema));
                    } catch (ClassNotFoundException e) {
                        clsLoadClass = NO_CLASS;
                    }
                    this.classCache.put(name, clsLoadClass);
                    break;
                }
                if (clsLoadClass == NO_CLASS) {
                    clsLoadClass = null;
                }
                return clsLoadClass;
            case ARRAY:
                return List.class;
            case MAP:
                return Map.class;
            case UNION:
                List<Schema> types = schema.getTypes();
                if (types.size() == 2 && types.contains(NULL_SCHEMA)) {
                    return getClass(types.get(types.get(0).equals(NULL_SCHEMA) ? 1 : 0));
                }
                return Object.class;
            case STRING:
                if ("String".equals(schema.getProp("avro.java.string"))) {
                    return String.class;
                }
                return CharSequence.class;
            case BYTES:
                return ByteBuffer.class;
            case INT:
                return Integer.TYPE;
            case LONG:
                return Long.TYPE;
            case FLOAT:
                return Float.TYPE;
            case DOUBLE:
                return Double.TYPE;
            case BOOLEAN:
                return Boolean.TYPE;
            case NULL:
                return Void.TYPE;
            default:
                throw new AvroRuntimeException("Unknown type: " + schema);
        }
    }

    public static String getClassName(Schema schema) {
        String namespace = schema.getNamespace();
        String name = schema.getName();
        if (namespace != null && !"".equals(namespace)) {
            String dot = namespace.endsWith("$") ? "" : ".";
            return namespace + dot + name;
        }
        return name;
    }

    public Schema getSchema(Type type) {
        Schema schema = this.schemaCache.get(type);
        if (schema == null) {
            Schema schema2 = createSchema(type, new LinkedHashMap());
            this.schemaCache.put(type, schema2);
            return schema2;
        }
        return schema;
    }

    protected Schema createSchema(Type type, Map<String, Schema> names) {
        if ((type instanceof Class) && CharSequence.class.isAssignableFrom((Class) type)) {
            return Schema.create(Schema.Type.STRING);
        }
        if (type == ByteBuffer.class) {
            return Schema.create(Schema.Type.BYTES);
        }
        if (type == Integer.class || type == Integer.TYPE) {
            return Schema.create(Schema.Type.INT);
        }
        if (type == Long.class || type == Long.TYPE) {
            return Schema.create(Schema.Type.LONG);
        }
        if (type == Float.class || type == Float.TYPE) {
            return Schema.create(Schema.Type.FLOAT);
        }
        if (type == Double.class || type == Double.TYPE) {
            return Schema.create(Schema.Type.DOUBLE);
        }
        if (type == Boolean.class || type == Boolean.TYPE) {
            return Schema.create(Schema.Type.BOOLEAN);
        }
        if (type == Void.class || type == Void.TYPE) {
            return Schema.create(Schema.Type.NULL);
        }
        if (type instanceof ParameterizedType) {
            ParameterizedType ptype = (ParameterizedType) type;
            Class raw = (Class) ptype.getRawType();
            Type[] params = ptype.getActualTypeArguments();
            if (Collection.class.isAssignableFrom(raw)) {
                if (params.length != 1) {
                    throw new AvroTypeException("No array type specified.");
                }
                return Schema.createArray(createSchema(params[0], names));
            }
            if (Map.class.isAssignableFrom(raw)) {
                Type key = params[0];
                Type value = params[1];
                if (!(type instanceof Class) || !CharSequence.class.isAssignableFrom((Class) type)) {
                    throw new AvroTypeException("Map key class not CharSequence: " + key);
                }
                return Schema.createMap(createSchema(value, names));
            }
            return createSchema(raw, names);
        }
        if (type instanceof Class) {
            Class c = (Class) type;
            String fullName = c.getName();
            Schema schema = names.get(fullName);
            if (schema == null) {
                try {
                    schema = (Schema) c.getDeclaredField("SCHEMA$").get(null);
                    if (!fullName.equals(getClassName(schema))) {
                        schema = Schema.parse(schema.toString().replace(schema.getNamespace(), c.getPackage().getName()));
                    }
                } catch (IllegalAccessException e) {
                    throw new AvroRuntimeException(e);
                } catch (NoSuchFieldException e2) {
                    throw new AvroRuntimeException("Not a Specific class: " + c);
                }
            }
            names.put(fullName, schema);
            return schema;
        }
        throw new AvroTypeException("Unknown type: " + type);
    }

    public Protocol getProtocol(Class iface) {
        try {
            Protocol p = (Protocol) iface.getDeclaredField("PROTOCOL").get(null);
            return !p.getNamespace().equals(iface.getPackage().getName()) ? Protocol.parse(p.toString().replace(p.getNamespace(), iface.getPackage().getName())) : p;
        } catch (IllegalAccessException e) {
            throw new AvroRuntimeException(e);
        } catch (NoSuchFieldException e2) {
            throw new AvroRuntimeException("Not a Specific protocol: " + iface);
        }
    }

    @Override // com.flurry.org.apache.avro.generic.GenericData
    protected int compare(Object o1, Object o2, Schema s, boolean eq) {
        switch (s.getType()) {
            case ENUM:
                if (o1 instanceof Enum) {
                    return ((Enum) o1).ordinal() - ((Enum) o2).ordinal();
                }
                break;
        }
        return super.compare(o1, o2, s, eq);
    }

    public static Object newInstance(Class c, Schema s) {
        boolean useSchema = SchemaConstructable.class.isAssignableFrom(c);
        try {
            Constructor meth = CTOR_CACHE.get(c);
            if (meth == null) {
                meth = c.getDeclaredConstructor(useSchema ? SCHEMA_ARG : NO_ARG);
                meth.setAccessible(true);
                CTOR_CACHE.put(c, meth);
            }
            Object result = meth.newInstance(useSchema ? new Object[]{s} : (Object[]) null);
            return result;
        } catch (Exception e) {
            throw new RuntimeException(e);
        }
    }

    @Override // com.flurry.org.apache.avro.generic.GenericData
    public Object createFixed(Object old, Schema schema) {
        Class c = get().getClass(schema);
        if (c == null) {
            return super.createFixed(old, schema);
        }
        return !c.isInstance(old) ? newInstance(c, schema) : old;
    }

    @Override // com.flurry.org.apache.avro.generic.GenericData
    public Object newRecord(Object old, Schema schema) {
        Class c = get().getClass(schema);
        if (c == null) {
            return super.newRecord(old, schema);
        }
        return !c.isInstance(old) ? newInstance(c, schema) : old;
    }
}
