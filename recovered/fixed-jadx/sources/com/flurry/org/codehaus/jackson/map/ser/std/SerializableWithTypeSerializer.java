package com.flurry.org.codehaus.jackson.map.ser.std;

import com.flurry.org.codehaus.jackson.JsonGenerator;
import com.flurry.org.codehaus.jackson.JsonNode;
import com.flurry.org.codehaus.jackson.map.JsonMappingException;
import com.flurry.org.codehaus.jackson.map.JsonSerializableWithType;
import com.flurry.org.codehaus.jackson.map.ObjectMapper;
import com.flurry.org.codehaus.jackson.map.SerializerProvider;
import com.flurry.org.codehaus.jackson.map.TypeSerializer;
import com.flurry.org.codehaus.jackson.map.annotate.JacksonStdImpl;
import com.flurry.org.codehaus.jackson.map.type.TypeFactory;
import com.flurry.org.codehaus.jackson.node.ObjectNode;
import com.flurry.org.codehaus.jackson.schema.JsonSerializableSchema;
import java.io.IOException;
import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes.dex */
@JacksonStdImpl
public class SerializableWithTypeSerializer extends SerializerBase<JsonSerializableWithType> {
    public static final SerializableWithTypeSerializer instance = new SerializableWithTypeSerializer();

    protected SerializableWithTypeSerializer() {
        super(JsonSerializableWithType.class);
    }

    @Override // com.flurry.org.codehaus.jackson.map.ser.std.SerializerBase, com.flurry.org.codehaus.jackson.schema.SchemaAware
    public JsonNode getSchema(SerializerProvider serializerProvider, Type type) throws JsonMappingException {
        ObjectNode objectNodeCreateObjectNode = createObjectNode();
        String strSchemaType = "any";
        String strSchemaObjectPropertiesDefinition = null;
        String strSchemaItemDefinition = null;
        if (type != null) {
            Class<?> clsRawClass = TypeFactory.rawClass(type);
            if (clsRawClass.isAnnotationPresent(JsonSerializableSchema.class)) {
                JsonSerializableSchema jsonSerializableSchema = (JsonSerializableSchema) clsRawClass.getAnnotation(JsonSerializableSchema.class);
                strSchemaType = jsonSerializableSchema.schemaType();
                strSchemaObjectPropertiesDefinition = "##irrelevant".equals(jsonSerializableSchema.schemaObjectPropertiesDefinition()) ? null : jsonSerializableSchema.schemaObjectPropertiesDefinition();
                if (!"##irrelevant".equals(jsonSerializableSchema.schemaItemDefinition())) {
                    strSchemaItemDefinition = jsonSerializableSchema.schemaItemDefinition();
                }
            }
        }
        objectNodeCreateObjectNode.put("type", strSchemaType);
        if (strSchemaObjectPropertiesDefinition != null) {
            try {
                objectNodeCreateObjectNode.put("properties", (JsonNode) new ObjectMapper().readValue(strSchemaObjectPropertiesDefinition, JsonNode.class));
            } catch (IOException e) {
                throw new IllegalStateException(e);
            }
        }
        if (strSchemaItemDefinition != null) {
            try {
                objectNodeCreateObjectNode.put("items", (JsonNode) new ObjectMapper().readValue(strSchemaItemDefinition, JsonNode.class));
            } catch (IOException e2) {
                throw new IllegalStateException(e2);
            }
        }
        return objectNodeCreateObjectNode;
    }

    @Override // com.flurry.org.codehaus.jackson.map.ser.std.SerializerBase, com.flurry.org.codehaus.jackson.map.JsonSerializer
    public void serialize(JsonSerializableWithType jsonSerializableWithType, JsonGenerator jsonGenerator, SerializerProvider serializerProvider) throws IOException {
        jsonSerializableWithType.serialize(jsonGenerator, serializerProvider);
    }

    @Override // com.flurry.org.codehaus.jackson.map.JsonSerializer
    public final void serializeWithType(JsonSerializableWithType jsonSerializableWithType, JsonGenerator jsonGenerator, SerializerProvider serializerProvider, TypeSerializer typeSerializer) throws IOException {
        jsonSerializableWithType.serializeWithType(jsonGenerator, serializerProvider, typeSerializer);
    }
}
