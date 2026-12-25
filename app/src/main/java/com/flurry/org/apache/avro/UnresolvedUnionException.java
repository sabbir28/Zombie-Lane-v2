package com.flurry.org.apache.avro;

/* JADX INFO: loaded from: classes.dex */
public class UnresolvedUnionException extends AvroRuntimeException {
    private Schema unionSchema;
    private Object unresolvedDatum;

    public UnresolvedUnionException(Schema unionSchema, Object unresolvedDatum) {
        super("Not in union " + unionSchema + ": " + unresolvedDatum);
        this.unionSchema = unionSchema;
        this.unresolvedDatum = unresolvedDatum;
    }

    public Object getUnresolvedDatum() {
        return this.unresolvedDatum;
    }

    public Schema getUnionSchema() {
        return this.unionSchema;
    }
}
