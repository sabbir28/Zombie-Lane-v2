package com.flurry.org.apache.avro.generic;

/* JADX INFO: loaded from: classes.dex */
public interface GenericRecord extends IndexedRecord {
    Object get(String str);

    void put(String str, Object obj);
}
