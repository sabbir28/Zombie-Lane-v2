package com.flurry.org.codehaus.jackson.map;

import com.flurry.org.codehaus.jackson.FormatSchema;
import com.flurry.org.codehaus.jackson.JsonFactory;
import com.flurry.org.codehaus.jackson.JsonGenerator;
import com.flurry.org.codehaus.jackson.JsonNode;
import com.flurry.org.codehaus.jackson.JsonParser;
import com.flurry.org.codehaus.jackson.JsonToken;
import com.flurry.org.codehaus.jackson.ObjectCodec;
import com.flurry.org.codehaus.jackson.Version;
import com.flurry.org.codehaus.jackson.Versioned;
import com.flurry.org.codehaus.jackson.io.SerializedString;
import com.flurry.org.codehaus.jackson.map.deser.StdDeserializationContext;
import com.flurry.org.codehaus.jackson.map.type.SimpleType;
import com.flurry.org.codehaus.jackson.node.JsonNodeFactory;
import com.flurry.org.codehaus.jackson.node.NullNode;
import com.flurry.org.codehaus.jackson.node.TreeTraversingParser;
import com.flurry.org.codehaus.jackson.type.JavaType;
import com.flurry.org.codehaus.jackson.type.TypeReference;
import com.flurry.org.codehaus.jackson.util.VersionUtil;
import java.io.EOFException;
import java.io.File;
import java.io.IOException;
import java.io.InputStream;
import java.io.Reader;
import java.lang.reflect.Type;
import java.net.URL;
import java.util.Iterator;
import java.util.concurrent.ConcurrentHashMap;

/* JADX INFO: loaded from: classes.dex */
public class ObjectReader extends ObjectCodec implements Versioned {
    private static final JavaType JSON_NODE_TYPE = SimpleType.constructUnsafe(JsonNode.class);
    protected final DeserializationConfig _config;
    protected final InjectableValues _injectableValues;
    protected final JsonFactory _jsonFactory;
    protected final DeserializerProvider _provider;
    protected final ConcurrentHashMap<JavaType, JsonDeserializer<Object>> _rootDeserializers;
    protected final FormatSchema _schema;
    protected final boolean _unwrapRoot;
    protected final Object _valueToUpdate;
    protected final JavaType _valueType;

    protected ObjectReader(ObjectMapper objectMapper, DeserializationConfig deserializationConfig) {
        this(objectMapper, deserializationConfig, (JavaType) null, (Object) null, (FormatSchema) null, (InjectableValues) null);
    }

    protected ObjectReader(ObjectMapper objectMapper, DeserializationConfig deserializationConfig, JavaType javaType, Object obj, FormatSchema formatSchema, InjectableValues injectableValues) {
        this._config = deserializationConfig;
        this._rootDeserializers = objectMapper._rootDeserializers;
        this._provider = objectMapper._deserializerProvider;
        this._jsonFactory = objectMapper._jsonFactory;
        this._valueType = javaType;
        this._valueToUpdate = obj;
        if (obj != null && javaType.isArrayType()) {
            throw new IllegalArgumentException("Can not update an array value");
        }
        this._schema = formatSchema;
        this._injectableValues = injectableValues;
        this._unwrapRoot = deserializationConfig.isEnabled(DeserializationConfig.Feature.UNWRAP_ROOT_VALUE);
    }

    protected ObjectReader(ObjectReader objectReader, DeserializationConfig deserializationConfig, JavaType javaType, Object obj, FormatSchema formatSchema, InjectableValues injectableValues) {
        this._config = deserializationConfig;
        this._rootDeserializers = objectReader._rootDeserializers;
        this._provider = objectReader._provider;
        this._jsonFactory = objectReader._jsonFactory;
        this._valueType = javaType;
        this._valueToUpdate = obj;
        if (obj != null && javaType.isArrayType()) {
            throw new IllegalArgumentException("Can not update an array value");
        }
        this._schema = formatSchema;
        this._injectableValues = injectableValues;
        this._unwrapRoot = deserializationConfig.isEnabled(DeserializationConfig.Feature.UNWRAP_ROOT_VALUE);
    }

    protected static JsonToken _initForReading(JsonParser jsonParser) throws IOException {
        JsonToken currentToken = jsonParser.getCurrentToken();
        if (currentToken == null && (currentToken = jsonParser.nextToken()) == null) {
            throw new EOFException("No content to map to Object due to end of input");
        }
        return currentToken;
    }

    protected Object _bind(JsonParser jsonParser) throws IOException {
        Object objDeserialize;
        JsonToken jsonToken_initForReading = _initForReading(jsonParser);
        if (jsonToken_initForReading == JsonToken.VALUE_NULL) {
            objDeserialize = this._valueToUpdate == null ? _findRootDeserializer(this._config, this._valueType).getNullValue() : this._valueToUpdate;
        } else if (jsonToken_initForReading == JsonToken.END_ARRAY || jsonToken_initForReading == JsonToken.END_OBJECT) {
            objDeserialize = this._valueToUpdate;
        } else {
            DeserializationContext deserializationContext_createDeserializationContext = _createDeserializationContext(jsonParser, this._config);
            JsonDeserializer<Object> jsonDeserializer_findRootDeserializer = _findRootDeserializer(this._config, this._valueType);
            if (this._unwrapRoot) {
                objDeserialize = _unwrapAndDeserialize(jsonParser, deserializationContext_createDeserializationContext, this._valueType, jsonDeserializer_findRootDeserializer);
            } else if (this._valueToUpdate == null) {
                objDeserialize = jsonDeserializer_findRootDeserializer.deserialize(jsonParser, deserializationContext_createDeserializationContext);
            } else {
                jsonDeserializer_findRootDeserializer.deserialize(jsonParser, deserializationContext_createDeserializationContext, this._valueToUpdate);
                objDeserialize = this._valueToUpdate;
            }
        }
        jsonParser.clearCurrentToken();
        return objDeserialize;
    }

    protected Object _bindAndClose(JsonParser jsonParser) throws IOException {
        Object objDeserialize;
        if (this._schema != null) {
            jsonParser.setSchema(this._schema);
        }
        try {
            JsonToken jsonToken_initForReading = _initForReading(jsonParser);
            if (jsonToken_initForReading == JsonToken.VALUE_NULL) {
                objDeserialize = this._valueToUpdate == null ? _findRootDeserializer(this._config, this._valueType).getNullValue() : this._valueToUpdate;
            } else if (jsonToken_initForReading == JsonToken.END_ARRAY || jsonToken_initForReading == JsonToken.END_OBJECT) {
                objDeserialize = this._valueToUpdate;
            } else {
                DeserializationContext deserializationContext_createDeserializationContext = _createDeserializationContext(jsonParser, this._config);
                JsonDeserializer<Object> jsonDeserializer_findRootDeserializer = _findRootDeserializer(this._config, this._valueType);
                if (this._unwrapRoot) {
                    objDeserialize = _unwrapAndDeserialize(jsonParser, deserializationContext_createDeserializationContext, this._valueType, jsonDeserializer_findRootDeserializer);
                } else if (this._valueToUpdate == null) {
                    objDeserialize = jsonDeserializer_findRootDeserializer.deserialize(jsonParser, deserializationContext_createDeserializationContext);
                } else {
                    jsonDeserializer_findRootDeserializer.deserialize(jsonParser, deserializationContext_createDeserializationContext, this._valueToUpdate);
                    objDeserialize = this._valueToUpdate;
                }
            }
            return objDeserialize;
        } finally {
            try {
                jsonParser.close();
            } catch (IOException e) {
            }
        }
    }

    protected JsonNode _bindAndCloseAsTree(JsonParser jsonParser) throws IOException {
        if (this._schema != null) {
            jsonParser.setSchema(this._schema);
        }
        try {
            return _bindAsTree(jsonParser);
        } finally {
            try {
                jsonParser.close();
            } catch (IOException e) {
            }
        }
    }

    protected JsonNode _bindAsTree(JsonParser jsonParser) throws IOException {
        JsonNode jsonNode;
        JsonToken jsonToken_initForReading = _initForReading(jsonParser);
        if (jsonToken_initForReading == JsonToken.VALUE_NULL || jsonToken_initForReading == JsonToken.END_ARRAY || jsonToken_initForReading == JsonToken.END_OBJECT) {
            jsonNode = NullNode.instance;
        } else {
            DeserializationContext deserializationContext_createDeserializationContext = _createDeserializationContext(jsonParser, this._config);
            JsonDeserializer<Object> jsonDeserializer_findRootDeserializer = _findRootDeserializer(this._config, JSON_NODE_TYPE);
            jsonNode = this._unwrapRoot ? (JsonNode) _unwrapAndDeserialize(jsonParser, deserializationContext_createDeserializationContext, JSON_NODE_TYPE, jsonDeserializer_findRootDeserializer) : (JsonNode) jsonDeserializer_findRootDeserializer.deserialize(jsonParser, deserializationContext_createDeserializationContext);
        }
        jsonParser.clearCurrentToken();
        return jsonNode;
    }

    protected DeserializationContext _createDeserializationContext(JsonParser jsonParser, DeserializationConfig deserializationConfig) {
        return new StdDeserializationContext(deserializationConfig, jsonParser, this._provider, this._injectableValues);
    }

    protected JsonDeserializer<Object> _findRootDeserializer(DeserializationConfig deserializationConfig, JavaType javaType) throws JsonMappingException {
        if (javaType == null) {
            throw new JsonMappingException("No value type configured for ObjectReader");
        }
        JsonDeserializer<Object> jsonDeserializer = this._rootDeserializers.get(javaType);
        if (jsonDeserializer != null) {
            return jsonDeserializer;
        }
        JsonDeserializer<Object> jsonDeserializerFindTypedValueDeserializer = this._provider.findTypedValueDeserializer(deserializationConfig, javaType, null);
        if (jsonDeserializerFindTypedValueDeserializer == null) {
            throw new JsonMappingException("Can not find a deserializer for type " + javaType);
        }
        this._rootDeserializers.put(javaType, jsonDeserializerFindTypedValueDeserializer);
        return jsonDeserializerFindTypedValueDeserializer;
    }

    protected Object _unwrapAndDeserialize(JsonParser jsonParser, DeserializationContext deserializationContext, JavaType javaType, JsonDeserializer<Object> jsonDeserializer) throws IOException {
        Object objDeserialize;
        SerializedString serializedStringFindExpectedRootName = this._provider.findExpectedRootName(deserializationContext.getConfig(), javaType);
        if (jsonParser.getCurrentToken() != JsonToken.START_OBJECT) {
            throw JsonMappingException.from(jsonParser, "Current token not START_OBJECT (needed to unwrap root name '" + serializedStringFindExpectedRootName + "'), but " + jsonParser.getCurrentToken());
        }
        if (jsonParser.nextToken() != JsonToken.FIELD_NAME) {
            throw JsonMappingException.from(jsonParser, "Current token not FIELD_NAME (to contain expected root name '" + serializedStringFindExpectedRootName + "'), but " + jsonParser.getCurrentToken());
        }
        String currentName = jsonParser.getCurrentName();
        if (!serializedStringFindExpectedRootName.getValue().equals(currentName)) {
            throw JsonMappingException.from(jsonParser, "Root name '" + currentName + "' does not match expected ('" + serializedStringFindExpectedRootName + "') for type " + javaType);
        }
        jsonParser.nextToken();
        if (this._valueToUpdate == null) {
            objDeserialize = jsonDeserializer.deserialize(jsonParser, deserializationContext);
        } else {
            jsonDeserializer.deserialize(jsonParser, deserializationContext, this._valueToUpdate);
            objDeserialize = this._valueToUpdate;
        }
        if (jsonParser.nextToken() != JsonToken.END_OBJECT) {
            throw JsonMappingException.from(jsonParser, "Current token not END_OBJECT (to match wrapper object with root name '" + serializedStringFindExpectedRootName + "'), but " + jsonParser.getCurrentToken());
        }
        return objDeserialize;
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public JsonNode createArrayNode() {
        return this._config.getNodeFactory().arrayNode();
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public JsonNode createObjectNode() {
        return this._config.getNodeFactory().objectNode();
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public JsonNode readTree(JsonParser jsonParser) throws IOException {
        return _bindAsTree(jsonParser);
    }

    public JsonNode readTree(InputStream inputStream) throws IOException {
        return _bindAndCloseAsTree(this._jsonFactory.createJsonParser(inputStream));
    }

    public JsonNode readTree(Reader reader) throws IOException {
        return _bindAndCloseAsTree(this._jsonFactory.createJsonParser(reader));
    }

    public JsonNode readTree(String str) throws IOException {
        return _bindAndCloseAsTree(this._jsonFactory.createJsonParser(str));
    }

    public <T> T readValue(JsonNode jsonNode) throws IOException {
        return (T) _bindAndClose(treeAsTokens(jsonNode));
    }

    public <T> T readValue(JsonParser jsonParser) throws IOException {
        return (T) _bind(jsonParser);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> T readValue(JsonParser jsonParser, JavaType javaType) throws IOException {
        return (T) withType(javaType).readValue(jsonParser);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> T readValue(JsonParser jsonParser, TypeReference<?> typeReference) throws IOException {
        return (T) withType(typeReference).readValue(jsonParser);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> T readValue(JsonParser jsonParser, Class<T> cls) throws IOException {
        return (T) withType((Class<?>) cls).readValue(jsonParser);
    }

    public <T> T readValue(File file) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(file));
    }

    public <T> T readValue(InputStream inputStream) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(inputStream));
    }

    public <T> T readValue(Reader reader) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(reader));
    }

    public <T> T readValue(String str) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(str));
    }

    public <T> T readValue(URL url) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(url));
    }

    public <T> T readValue(byte[] bArr) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(bArr));
    }

    public <T> T readValue(byte[] bArr, int i, int i2) throws IOException {
        return (T) _bindAndClose(this._jsonFactory.createJsonParser(bArr, i, i2));
    }

    public <T> MappingIterator<T> readValues(JsonParser jsonParser) throws IOException {
        return new MappingIterator<>(this._valueType, jsonParser, _createDeserializationContext(jsonParser, this._config), _findRootDeserializer(this._config, this._valueType), false, this._valueToUpdate);
    }

    public <T> MappingIterator<T> readValues(File file) throws IOException {
        JsonParser jsonParserCreateJsonParser = this._jsonFactory.createJsonParser(file);
        if (this._schema != null) {
            jsonParserCreateJsonParser.setSchema(this._schema);
        }
        return new MappingIterator<>(this._valueType, jsonParserCreateJsonParser, _createDeserializationContext(jsonParserCreateJsonParser, this._config), _findRootDeserializer(this._config, this._valueType), true, this._valueToUpdate);
    }

    public <T> MappingIterator<T> readValues(InputStream inputStream) throws IOException {
        JsonParser jsonParserCreateJsonParser = this._jsonFactory.createJsonParser(inputStream);
        if (this._schema != null) {
            jsonParserCreateJsonParser.setSchema(this._schema);
        }
        return new MappingIterator<>(this._valueType, jsonParserCreateJsonParser, _createDeserializationContext(jsonParserCreateJsonParser, this._config), _findRootDeserializer(this._config, this._valueType), true, this._valueToUpdate);
    }

    public <T> MappingIterator<T> readValues(Reader reader) throws IOException {
        JsonParser jsonParserCreateJsonParser = this._jsonFactory.createJsonParser(reader);
        if (this._schema != null) {
            jsonParserCreateJsonParser.setSchema(this._schema);
        }
        return new MappingIterator<>(this._valueType, jsonParserCreateJsonParser, _createDeserializationContext(jsonParserCreateJsonParser, this._config), _findRootDeserializer(this._config, this._valueType), true, this._valueToUpdate);
    }

    public <T> MappingIterator<T> readValues(String str) throws IOException {
        JsonParser jsonParserCreateJsonParser = this._jsonFactory.createJsonParser(str);
        if (this._schema != null) {
            jsonParserCreateJsonParser.setSchema(this._schema);
        }
        return new MappingIterator<>(this._valueType, jsonParserCreateJsonParser, _createDeserializationContext(jsonParserCreateJsonParser, this._config), _findRootDeserializer(this._config, this._valueType), true, this._valueToUpdate);
    }

    public <T> MappingIterator<T> readValues(URL url) throws IOException {
        JsonParser jsonParserCreateJsonParser = this._jsonFactory.createJsonParser(url);
        if (this._schema != null) {
            jsonParserCreateJsonParser.setSchema(this._schema);
        }
        return new MappingIterator<>(this._valueType, jsonParserCreateJsonParser, _createDeserializationContext(jsonParserCreateJsonParser, this._config), _findRootDeserializer(this._config, this._valueType), true, this._valueToUpdate);
    }

    public final <T> MappingIterator<T> readValues(byte[] bArr) throws IOException {
        return readValues(bArr, 0, bArr.length);
    }

    public <T> MappingIterator<T> readValues(byte[] bArr, int i, int i2) throws IOException {
        JsonParser jsonParserCreateJsonParser = this._jsonFactory.createJsonParser(bArr, i, i2);
        if (this._schema != null) {
            jsonParserCreateJsonParser.setSchema(this._schema);
        }
        return new MappingIterator<>(this._valueType, jsonParserCreateJsonParser, _createDeserializationContext(jsonParserCreateJsonParser, this._config), _findRootDeserializer(this._config, this._valueType), true, this._valueToUpdate);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> Iterator<T> readValues(JsonParser jsonParser, JavaType javaType) throws IOException {
        return withType(javaType).readValues(jsonParser);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> Iterator<T> readValues(JsonParser jsonParser, TypeReference<?> typeReference) throws IOException {
        return withType(typeReference).readValues(jsonParser);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> Iterator<T> readValues(JsonParser jsonParser, Class<T> cls) throws IOException {
        return withType((Class<?>) cls).readValues(jsonParser);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public JsonParser treeAsTokens(JsonNode jsonNode) {
        return new TreeTraversingParser(jsonNode, this);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public <T> T treeToValue(JsonNode jsonNode, Class<T> cls) throws IOException {
        return (T) readValue(treeAsTokens(jsonNode), cls);
    }

    @Override // com.flurry.org.codehaus.jackson.Versioned
    public Version version() {
        return VersionUtil.versionFor(getClass());
    }

    public ObjectReader withInjectableValues(InjectableValues injectableValues) {
        return this._injectableValues == injectableValues ? this : new ObjectReader(this, this._config, this._valueType, this._valueToUpdate, this._schema, injectableValues);
    }

    public ObjectReader withNodeFactory(JsonNodeFactory jsonNodeFactory) {
        return jsonNodeFactory == this._config.getNodeFactory() ? this : new ObjectReader(this, this._config.withNodeFactory(jsonNodeFactory), this._valueType, this._valueToUpdate, this._schema, this._injectableValues);
    }

    public ObjectReader withSchema(FormatSchema formatSchema) {
        return this._schema == formatSchema ? this : new ObjectReader(this, this._config, this._valueType, this._valueToUpdate, formatSchema, this._injectableValues);
    }

    public ObjectReader withType(JavaType javaType) {
        return javaType == this._valueType ? this : new ObjectReader(this, this._config, javaType, this._valueToUpdate, this._schema, this._injectableValues);
    }

    public ObjectReader withType(TypeReference<?> typeReference) {
        return withType(this._config.getTypeFactory().constructType(typeReference.getType()));
    }

    public ObjectReader withType(Class<?> cls) {
        return withType(this._config.constructType(cls));
    }

    public ObjectReader withType(Type type) {
        return withType(this._config.getTypeFactory().constructType(type));
    }

    public ObjectReader withValueToUpdate(Object obj) {
        if (obj == this._valueToUpdate) {
            return this;
        }
        if (obj == null) {
            throw new IllegalArgumentException("cat not update null value");
        }
        return new ObjectReader(this, this._config, this._valueType == null ? this._config.constructType(obj.getClass()) : this._valueType, obj, this._schema, this._injectableValues);
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public void writeTree(JsonGenerator jsonGenerator, JsonNode jsonNode) throws IOException {
        throw new UnsupportedOperationException("Not implemented for ObjectReader");
    }

    @Override // com.flurry.org.codehaus.jackson.ObjectCodec
    public void writeValue(JsonGenerator jsonGenerator, Object obj) throws IOException {
        throw new UnsupportedOperationException("Not implemented for ObjectReader");
    }
}
