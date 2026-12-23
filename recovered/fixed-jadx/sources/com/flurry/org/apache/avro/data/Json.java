package com.flurry.org.apache.avro.data;

import com.flurry.org.apache.avro.AvroRuntimeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.DatumReader;
import com.flurry.org.apache.avro.io.DatumWriter;
import com.flurry.org.apache.avro.io.Decoder;
import com.flurry.org.apache.avro.io.DecoderFactory;
import com.flurry.org.apache.avro.io.Encoder;
import com.flurry.org.apache.avro.io.ResolvingDecoder;
import com.flurry.org.codehaus.jackson.JsonNode;
import com.flurry.org.codehaus.jackson.node.ArrayNode;
import com.flurry.org.codehaus.jackson.node.BooleanNode;
import com.flurry.org.codehaus.jackson.node.DoubleNode;
import com.flurry.org.codehaus.jackson.node.JsonNodeFactory;
import com.flurry.org.codehaus.jackson.node.LongNode;
import com.flurry.org.codehaus.jackson.node.NullNode;
import com.flurry.org.codehaus.jackson.node.ObjectNode;
import com.flurry.org.codehaus.jackson.node.TextNode;
import java.io.IOException;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class Json {
    public static final Schema SCHEMA;

    private enum JsonType {
        LONG,
        DOUBLE,
        STRING,
        BOOLEAN,
        NULL,
        ARRAY,
        OBJECT
    }

    public static class Reader implements DatumReader<JsonNode> {
        private ResolvingDecoder resolver;
        private Schema written;

        @Override // com.flurry.org.apache.avro.io.DatumReader
        public JsonNode read(JsonNode jsonNode, Decoder decoder) throws IOException {
            if (this.written == null) {
                return Json.read(decoder);
            }
            if (this.resolver == null) {
                this.resolver = DecoderFactory.get().resolvingDecoder(this.written, Json.SCHEMA, null);
            }
            this.resolver.configure(decoder);
            JsonNode jsonNode2 = Json.read(this.resolver);
            this.resolver.drain();
            return jsonNode2;
        }

        @Override // com.flurry.org.apache.avro.io.DatumReader
        public void setSchema(Schema schema) {
            if (Json.SCHEMA.equals(this.written)) {
                schema = null;
            }
            this.written = schema;
        }
    }

    public static class Writer implements DatumWriter<JsonNode> {
        @Override // com.flurry.org.apache.avro.io.DatumWriter
        public void setSchema(Schema schema) {
            if (!Json.SCHEMA.equals(schema)) {
                throw new RuntimeException("Not the Json schema: " + schema);
            }
        }

        @Override // com.flurry.org.apache.avro.io.DatumWriter
        public void write(JsonNode jsonNode, Encoder encoder) throws IOException {
            Json.write(jsonNode, encoder);
        }
    }

    static {
        try {
            SCHEMA = Schema.parse(Json.class.getResourceAsStream("/com/flurry/org/apache/avro/data/Json.avsc"));
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
        }
    }

    private Json() {
    }

    public static JsonNode read(Decoder decoder) throws IOException {
        switch (JsonType.values()[decoder.readIndex()]) {
            case LONG:
                return new LongNode(decoder.readLong());
            case DOUBLE:
                return new DoubleNode(decoder.readDouble());
            case STRING:
                return new TextNode(decoder.readString());
            case BOOLEAN:
                return decoder.readBoolean() ? BooleanNode.TRUE : BooleanNode.FALSE;
            case NULL:
                decoder.readNull();
                return NullNode.getInstance();
            case ARRAY:
                ArrayNode arrayNode = JsonNodeFactory.instance.arrayNode();
                long arrayStart = decoder.readArrayStart();
                while (arrayStart > 0) {
                    for (long j = 0; j < arrayStart; j++) {
                        arrayNode.add(read(decoder));
                    }
                    arrayStart = decoder.arrayNext();
                }
                return arrayNode;
            case OBJECT:
                ObjectNode objectNode = JsonNodeFactory.instance.objectNode();
                long mapStart = decoder.readMapStart();
                while (mapStart > 0) {
                    for (long j2 = 0; j2 < mapStart; j2++) {
                        objectNode.put(decoder.readString(), read(decoder));
                    }
                    mapStart = decoder.mapNext();
                }
                return objectNode;
            default:
                throw new AvroRuntimeException("Unexpected Json node type");
        }
    }

    public static void write(JsonNode jsonNode, Encoder encoder) throws IOException {
        switch (jsonNode.asToken()) {
            case VALUE_NUMBER_INT:
                encoder.writeIndex(JsonType.LONG.ordinal());
                encoder.writeLong(jsonNode.getLongValue());
                return;
            case VALUE_NUMBER_FLOAT:
                encoder.writeIndex(JsonType.DOUBLE.ordinal());
                encoder.writeDouble(jsonNode.getDoubleValue());
                return;
            case VALUE_STRING:
                encoder.writeIndex(JsonType.STRING.ordinal());
                encoder.writeString(jsonNode.getTextValue());
                return;
            case VALUE_TRUE:
                encoder.writeIndex(JsonType.BOOLEAN.ordinal());
                encoder.writeBoolean(true);
                return;
            case VALUE_FALSE:
                encoder.writeIndex(JsonType.BOOLEAN.ordinal());
                encoder.writeBoolean(false);
                return;
            case VALUE_NULL:
                encoder.writeIndex(JsonType.NULL.ordinal());
                encoder.writeNull();
                return;
            case START_ARRAY:
                encoder.writeIndex(JsonType.ARRAY.ordinal());
                encoder.writeArrayStart();
                encoder.setItemCount(jsonNode.size());
                for (JsonNode jsonNode2 : jsonNode) {
                    encoder.startItem();
                    write(jsonNode2, encoder);
                }
                encoder.writeArrayEnd();
                return;
            case START_OBJECT:
                encoder.writeIndex(JsonType.OBJECT.ordinal());
                encoder.writeMapStart();
                encoder.setItemCount(jsonNode.size());
                Iterator<String> fieldNames = jsonNode.getFieldNames();
                while (fieldNames.hasNext()) {
                    encoder.startItem();
                    String next = fieldNames.next();
                    encoder.writeString(next);
                    write(jsonNode.get(next), encoder);
                }
                encoder.writeMapEnd();
                return;
            default:
                throw new AvroRuntimeException(jsonNode.asToken() + " unexpected: " + jsonNode);
        }
    }
}
