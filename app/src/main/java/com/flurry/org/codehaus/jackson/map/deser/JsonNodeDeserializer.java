package com.flurry.org.codehaus.jackson.map.deser;

import com.flurry.org.codehaus.jackson.JsonNode;
import com.flurry.org.codehaus.jackson.JsonParser;
import com.flurry.org.codehaus.jackson.map.DeserializationContext;
import com.flurry.org.codehaus.jackson.node.ArrayNode;
import com.flurry.org.codehaus.jackson.node.ObjectNode;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public class JsonNodeDeserializer extends com.flurry.org.codehaus.jackson.map.deser.std.JsonNodeDeserializer {

    @Deprecated
    public static final JsonNodeDeserializer instance = new JsonNodeDeserializer();

    @Deprecated
    protected final ObjectNode deserializeObject(JsonParser jp, DeserializationContext ctxt) throws IOException {
        return deserializeObject(jp, ctxt, ctxt.getNodeFactory());
    }

    @Deprecated
    protected final ArrayNode deserializeArray(JsonParser jp, DeserializationContext ctxt) throws IOException {
        return deserializeArray(jp, ctxt, ctxt.getNodeFactory());
    }

    @Deprecated
    protected final JsonNode deserializeAny(JsonParser jp, DeserializationContext ctxt) throws IOException {
        return deserializeAny(jp, ctxt, ctxt.getNodeFactory());
    }
}
