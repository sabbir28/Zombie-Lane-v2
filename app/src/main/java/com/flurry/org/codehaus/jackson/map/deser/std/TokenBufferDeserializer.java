package com.flurry.org.codehaus.jackson.map.deser.std;

import com.flurry.org.codehaus.jackson.JsonParser;
import com.flurry.org.codehaus.jackson.map.DeserializationContext;
import com.flurry.org.codehaus.jackson.map.annotate.JacksonStdImpl;
import com.flurry.org.codehaus.jackson.util.TokenBuffer;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
@JacksonStdImpl
public class TokenBufferDeserializer extends StdScalarDeserializer<TokenBuffer> {
    public TokenBufferDeserializer() {
        super((Class<?>) TokenBuffer.class);
    }

    @Override // com.flurry.org.codehaus.jackson.map.JsonDeserializer
    public TokenBuffer deserialize(JsonParser jp, DeserializationContext ctxt) throws IOException {
        TokenBuffer tb = new TokenBuffer(jp.getCodec());
        tb.copyCurrentStructure(jp);
        return tb;
    }
}
