package com.flurry.android;

import com.flurry.org.apache.avro.AvroRuntimeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.data.RecordBuilder;
import com.flurry.org.apache.avro.specific.SpecificRecord;
import com.flurry.org.apache.avro.specific.SpecificRecordBase;
import com.flurry.org.apache.avro.specific.SpecificRecordBuilderBase;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
class SdkLogResponse extends SpecificRecordBase implements SpecificRecord {
    public static final Schema SCHEMA$ = new Schema.Parser().parse("{\"type\":\"record\",\"name\":\"SdkLogResponse\",\"namespace\":\"com.flurry.android\",\"fields\":[{\"name\":\"result\",\"type\":\"string\"},{\"name\":\"errors\",\"type\":{\"type\":\"array\",\"items\":\"string\"}}]}");
    public CharSequence a;
    public List<CharSequence> b;

    SdkLogResponse() {
    }

    @Override // com.flurry.org.apache.avro.specific.SpecificRecordBase, com.flurry.org.apache.avro.generic.GenericContainer
    public Schema getSchema() {
        return SCHEMA$;
    }

    @Override // com.flurry.org.apache.avro.specific.SpecificRecordBase, com.flurry.org.apache.avro.generic.IndexedRecord
    public Object get(int i) {
        switch (i) {
            case 0:
                return this.a;
            case 1:
                return this.b;
            default:
                throw new AvroRuntimeException("Bad index");
        }
    }

    @Override // com.flurry.org.apache.avro.specific.SpecificRecordBase, com.flurry.org.apache.avro.generic.IndexedRecord
    public void put(int i, Object obj) {
        switch (i) {
            case 0:
                this.a = (CharSequence) obj;
                return;
            case 1:
                this.b = (List) obj;
                return;
            default:
                throw new AvroRuntimeException("Bad index");
        }
    }

    public final CharSequence a() {
        return this.a;
    }

    public final List<CharSequence> b() {
        return this.b;
    }

    public class Builder extends SpecificRecordBuilderBase<SdkLogResponse> implements RecordBuilder<SdkLogResponse> {
        private CharSequence a;
        private List<CharSequence> b;

        private Builder() {
            super(SdkLogResponse.SCHEMA$);
        }

        public CharSequence getResult() {
            return this.a;
        }

        public Builder setResult(CharSequence charSequence) {
            validate(fields()[0], charSequence);
            this.a = charSequence;
            fieldSetFlags()[0] = true;
            return this;
        }

        public boolean hasResult() {
            return fieldSetFlags()[0];
        }

        public Builder clearResult() {
            this.a = null;
            fieldSetFlags()[0] = false;
            return this;
        }

        public List<CharSequence> getErrors() {
            return this.b;
        }

        public Builder setErrors(List<CharSequence> list) {
            validate(fields()[1], list);
            this.b = list;
            fieldSetFlags()[1] = true;
            return this;
        }

        public boolean hasErrors() {
            return fieldSetFlags()[1];
        }

        public Builder clearErrors() {
            this.b = null;
            fieldSetFlags()[1] = false;
            return this;
        }

        /* JADX WARN: Can't rename method to resolve collision */
        @Override // com.flurry.org.apache.avro.data.RecordBuilder
        public SdkLogResponse build() {
            try {
                SdkLogResponse sdkLogResponse = new SdkLogResponse();
                sdkLogResponse.a = fieldSetFlags()[0] ? this.a : (CharSequence) defaultValue(fields()[0]);
                sdkLogResponse.b = fieldSetFlags()[1] ? this.b : (List) defaultValue(fields()[1]);
                return sdkLogResponse;
            } catch (Exception e) {
                throw new AvroRuntimeException(e);
            }
        }
    }
}
