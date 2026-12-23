package com.flurry.org.codehaus.jackson.map.ser.std;

import com.flurry.org.codehaus.jackson.map.TypeSerializer;

/* JADX INFO: loaded from: classes.dex */
public abstract class ContainerSerializerBase<T> extends SerializerBase<T> {
    protected ContainerSerializerBase(Class<T> cls) {
        super(cls);
    }

    protected ContainerSerializerBase(Class<?> cls, boolean z) {
        super(cls, z);
    }

    public abstract ContainerSerializerBase<?> _withValueTypeSerializer(TypeSerializer typeSerializer);

    /* JADX WARN: Multi-variable type inference failed */
    public ContainerSerializerBase<?> withValueTypeSerializer(TypeSerializer typeSerializer) {
        return typeSerializer == null ? this : _withValueTypeSerializer(typeSerializer);
    }
}
