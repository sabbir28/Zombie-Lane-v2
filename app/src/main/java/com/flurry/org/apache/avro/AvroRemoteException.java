package com.flurry.org.apache.avro;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class AvroRemoteException extends IOException {
    private Object value;

    protected AvroRemoteException() {
    }

    public AvroRemoteException(Throwable value) {
        this(value.toString());
        initCause(value);
    }

    public AvroRemoteException(Object value) {
        super(value != null ? value.toString() : null);
        this.value = value;
    }

    public AvroRemoteException(Object value, Throwable cause) {
        super(value != null ? value.toString() : null, cause);
        this.value = value;
    }

    public Object getValue() {
        return this.value;
    }
}
