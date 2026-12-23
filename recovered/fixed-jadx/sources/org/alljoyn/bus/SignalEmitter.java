package org.alljoyn.bus;

import java.lang.reflect.InvocationHandler;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;

/* JADX INFO: loaded from: classes.dex */
public class SignalEmitter {
    private static final int COMPRESSED = 64;
    private static final int GLOBAL_BROADCAST = 32;
    private String destination;
    private int flags;
    private Object proxy;
    private int sessionId;
    private BusObject source;
    private int timeToLive;

    private class Emitter implements InvocationHandler {
        private Emitter() {
        }

        @Override // java.lang.reflect.InvocationHandler
        public Object invoke(Object obj, Method method, Object[] objArr) throws BusException {
            for (Class<?> cls : obj.getClass().getInterfaces()) {
                Method[] methods = cls.getMethods();
                int length = methods.length;
                int i = 0;
                while (true) {
                    int i2 = i;
                    if (i2 < length) {
                        Method method2 = methods[i2];
                        if (method.getName().equals(method2.getName())) {
                            SignalEmitter.this.signal(SignalEmitter.this.source, SignalEmitter.this.destination, SignalEmitter.this.sessionId, InterfaceDescription.getName(cls), InterfaceDescription.getName(method2), InterfaceDescription.getInputSig(method2), objArr, SignalEmitter.this.timeToLive, SignalEmitter.this.flags);
                        }
                        i = i2 + 1;
                    }
                }
            }
            return null;
        }
    }

    public enum GlobalBroadcast {
        Off,
        On
    }

    public SignalEmitter(BusObject busObject) {
        this(busObject, null, 0, GlobalBroadcast.Off);
    }

    public SignalEmitter(BusObject busObject, int i, GlobalBroadcast globalBroadcast) {
        this(busObject, null, i, globalBroadcast);
    }

    public SignalEmitter(BusObject busObject, String str, int i, GlobalBroadcast globalBroadcast) {
        this.source = busObject;
        this.destination = str;
        this.sessionId = i;
        this.flags = globalBroadcast == GlobalBroadcast.On ? this.flags | 32 : this.flags & (-33);
        this.proxy = Proxy.newProxyInstance(busObject.getClass().getClassLoader(), busObject.getClass().getInterfaces(), new Emitter());
    }

    public SignalEmitter(BusObject busObject, GlobalBroadcast globalBroadcast) {
        this(busObject, null, 0, globalBroadcast);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public native void signal(BusObject busObject, String str, int i, String str2, String str3, String str4, Object[] objArr, int i2, int i3) throws BusException;

    public <T> T getInterface(Class<T> cls) {
        return (T) this.proxy;
    }

    public void setCompressHeader(boolean z) {
        this.flags = z ? this.flags | 64 : this.flags & (-65);
    }

    public void setTimeToLive(int i) {
        this.timeToLive = i;
    }
}
