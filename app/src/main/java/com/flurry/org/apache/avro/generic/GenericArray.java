package com.flurry.org.apache.avro.generic;

import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public interface GenericArray<T> extends List<T>, GenericContainer {
    T peek();

    void reverse();
}
