package com.flurry.org.codehaus.jackson.map.ser;

import com.flurry.org.codehaus.jackson.type.JavaType;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public abstract class SerializerBase<T> extends com.flurry.org.codehaus.jackson.map.ser.std.SerializerBase<T> {
    protected SerializerBase(JavaType javaType) {
        super(javaType);
    }

    protected SerializerBase(Class<T> cls) {
        super(cls);
    }

    protected SerializerBase(Class<?> cls, boolean z) {
        super(cls, z);
    }
}
