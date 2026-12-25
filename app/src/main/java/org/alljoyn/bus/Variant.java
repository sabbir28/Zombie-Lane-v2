package org.alljoyn.bus;

import java.lang.reflect.ParameterizedType;
import java.lang.reflect.Type;

/* JADX INFO: loaded from: classes.dex */
public class Variant {
    private long handle;
    private String signature;
    private Object value;

    private native synchronized void destroy();

    native void setMsgArg(long j);

    Variant() {
    }

    public <T> Variant(T t) {
        this.value = t;
    }

    public <T> Variant(T t, String str) {
        this.value = t;
        this.signature = str;
    }

    protected void finalize() throws Throwable {
        try {
            destroy();
        } finally {
            super.finalize();
        }
    }

    long getMsgArg() {
        return this.handle;
    }

    Object getValue() {
        return this.value;
    }

    String getSignature() throws AnnotationBusException {
        if (this.value != null) {
            return Signature.typeSig(this.value.getClass(), this.signature);
        }
        return null;
    }

    public <T> T getObject(Type type) throws BusException {
        if (this.value == null) {
            this.value = MsgArg.unmarshal(this.handle, type);
        }
        return (T) this.value;
    }

    public <T> T getObject(Class<T> cls) throws BusException {
        if (this.value == null) {
            this.value = MsgArg.unmarshal(this.handle, cls);
        }
        return (T) this.value;
    }

    public <T> T getObject(VariantTypeReference<T> variantTypeReference) throws BusException {
        if (this.value == null) {
            this.value = MsgArg.unmarshal(this.handle, ((ParameterizedType) variantTypeReference.getClass().getGenericSuperclass()).getActualTypeArguments()[0]);
        }
        return (T) this.value;
    }

    public boolean equals(Object obj) {
        try {
            return getObject((Class) this.value.getClass()).equals(((Variant) obj).getObject((Class) this.value.getClass()));
        } catch (ClassCastException e) {
            return false;
        } catch (BusException e2) {
            return false;
        }
    }
}
