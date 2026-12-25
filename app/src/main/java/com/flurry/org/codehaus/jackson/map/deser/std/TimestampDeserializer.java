package com.flurry.org.codehaus.jackson.map.deser.std;

import com.flurry.org.codehaus.jackson.JsonParser;
import com.flurry.org.codehaus.jackson.map.DeserializationContext;
import java.io.IOException;
import java.sql.Timestamp;

/* JADX INFO: loaded from: classes.dex */
public class TimestampDeserializer extends StdScalarDeserializer<Timestamp> {
    public TimestampDeserializer() {
        super((Class<?>) Timestamp.class);
    }

    @Override // com.flurry.org.codehaus.jackson.map.JsonDeserializer
    public Timestamp deserialize(JsonParser jp, DeserializationContext ctxt) throws IOException {
        return new Timestamp(_parseDate(jp, ctxt).getTime());
    }
}
