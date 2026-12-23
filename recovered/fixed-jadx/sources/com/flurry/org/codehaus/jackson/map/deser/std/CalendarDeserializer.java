package com.flurry.org.codehaus.jackson.map.deser.std;

import com.flurry.org.codehaus.jackson.JsonParser;
import com.flurry.org.codehaus.jackson.map.DeserializationContext;
import com.flurry.org.codehaus.jackson.map.annotate.JacksonStdImpl;
import java.io.IOException;
import java.util.Calendar;
import java.util.Date;

/* JADX INFO: loaded from: classes.dex */
@JacksonStdImpl
public class CalendarDeserializer extends StdScalarDeserializer<Calendar> {
    protected final Class<? extends Calendar> _calendarClass;

    public CalendarDeserializer() {
        this(null);
    }

    public CalendarDeserializer(Class<? extends Calendar> cls) {
        super((Class<?>) Calendar.class);
        this._calendarClass = cls;
    }

    @Override // com.flurry.org.codehaus.jackson.map.JsonDeserializer
    public Calendar deserialize(JsonParser jsonParser, DeserializationContext deserializationContext) throws IOException {
        Date date_parseDate = _parseDate(jsonParser, deserializationContext);
        if (date_parseDate == null) {
            return null;
        }
        if (this._calendarClass == null) {
            return deserializationContext.constructCalendar(date_parseDate);
        }
        try {
            Calendar calendarNewInstance = this._calendarClass.newInstance();
            calendarNewInstance.setTimeInMillis(date_parseDate.getTime());
            return calendarNewInstance;
        } catch (Exception e) {
            throw deserializationContext.instantiationException(this._calendarClass, e);
        }
    }
}
