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

    private Json() {
    }

    static {
        try {
            SCHEMA = Schema.parse(Json.class.getResourceAsStream("/com/flurry/org/apache/avro/data/Json.avsc"));
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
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
        public void write(JsonNode datum, Encoder out) throws IOException {
            Json.write(datum, out);
        }
    }

    public static class Reader implements DatumReader<JsonNode> {
        private ResolvingDecoder resolver;
        private Schema written;

        @Override // com.flurry.org.apache.avro.io.DatumReader
        public void setSchema(Schema schema) {
            if (Json.SCHEMA.equals(this.written)) {
                schema = null;
            }
            this.written = schema;
        }

        @Override // com.flurry.org.apache.avro.io.DatumReader
        public JsonNode read(JsonNode reuse, Decoder in) throws IOException {
            if (this.written == null) {
                return Json.read(in);
            }
            if (this.resolver == null) {
                this.resolver = DecoderFactory.get().resolvingDecoder(this.written, Json.SCHEMA, null);
            }
            this.resolver.configure(in);
            JsonNode jsonNode = Json.read(this.resolver);
            this.resolver.drain();
            return jsonNode;
        }
    }

    public static void write(JsonNode node, Encoder out) throws IOException {
        switch (node.asToken()) {
            case VALUE_NUMBER_INT:
                out.writeIndex(JsonType.LONG.ordinal());
                out.writeLong(node.getLongValue());
                return;
            case VALUE_NUMBER_FLOAT:
                out.writeIndex(JsonType.DOUBLE.ordinal());
                out.writeDouble(node.getDoubleValue());
                return;
            case VALUE_STRING:
                out.writeIndex(JsonType.STRING.ordinal());
                out.writeString(node.getTextValue());
                return;
            case VALUE_TRUE:
                out.writeIndex(JsonType.BOOLEAN.ordinal());
                out.writeBoolean(true);
                return;
            case VALUE_FALSE:
                out.writeIndex(JsonType.BOOLEAN.ordinal());
                out.writeBoolean(false);
                return;
            case VALUE_NULL:
                out.writeIndex(JsonType.NULL.ordinal());
                out.writeNull();
                return;
            case START_ARRAY:
                out.writeIndex(JsonType.ARRAY.ordinal());
                out.writeArrayStart();
                out.setItemCount(node.size());
                for (JsonNode element : node) {
                    out.startItem();
                    write(element, out);
                }
                out.writeArrayEnd();
                return;
            case START_OBJECT:
                out.writeIndex(JsonType.OBJECT.ordinal());
                out.writeMapStart();
                out.setItemCount(node.size());
                Iterator<String> i = node.getFieldNames();
                while (i.hasNext()) {
                    out.startItem();
                    String name = i.next();
                    out.writeString(name);
                    write(node.get(name), out);
                }
                out.writeMapEnd();
                return;
            default:
                throw new AvroRuntimeException(node.asToken() + " unexpected: " + node);
        }
    }

    public static JsonNode read(Decoder in) throws IOException {
        switch (JsonType.values()[in.readIndex()]) {
            case LONG:
                return new LongNode(in.readLong());
            case DOUBLE:
                return new DoubleNode(in.readDouble());
            case STRING:
                return new TextNode(in.readString());
            case BOOLEAN:
                return in.readBoolean() ? BooleanNode.TRUE : BooleanNode.FALSE;
            case NULL:
                in.readNull();
                return NullNode.getInstance();
            case ARRAY:
                ArrayNode array = JsonNodeFactory.instance.arrayNode();
                long l = in.readArrayStart();
                while (l > 0) {
                    for (long i = 0; i < l; i++) {
                        array.add(read(in));
                    }
                    l = in.arrayNext();
                }
                return array;
            case OBJECT:
                ObjectNode object = JsonNodeFactory.instance.objectNode();
                long l2 = in.readMapStart();
                while (l2 > 0) {
                    for (long i2 = 0; i2 < l2; i2++) {
                        object.put(in.readString(), read(in));
                    }
                    l2 = in.mapNext();
                }
                return object;
            default:
                throw new AvroRuntimeException("Unexpected Json node type");
        }
    }
}
