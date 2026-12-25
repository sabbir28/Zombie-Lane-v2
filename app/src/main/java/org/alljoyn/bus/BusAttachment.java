package org.alljoyn.bus;

import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import org.alljoyn.bus.annotation.BusSignalHandler;
import org.alljoyn.bus.ifaces.DBusProxyObj;

/* JADX INFO: loaded from: classes.dex */
public class BusAttachment {
    public static final int ALLJOYN_MAX_ARRAY_LEN = 131072;
    public static final int ALLJOYN_MAX_PACKET_LEN = 131072;
    public static final int ALLJOYN_NAME_FLAG_ALLOW_REPLACEMENT = 1;
    public static final int ALLJOYN_REQUESTNAME_FLAG_DO_NOT_QUEUE = 4;
    public static final int ALLJOYN_REQUESTNAME_FLAG_REPLACE_EXISTING = 2;
    public static final int SESSION_ID_ANY = 0;
    public static final short SESSION_PORT_ANY = 0;
    private String address;
    private boolean allowRemoteMessages;
    private String authMechanisms;
    private AuthListenerInternal busAuthListener;
    private DBusProxyObj dbus;
    private ProxyBusObject dbusbo;
    private ExecutorService executor;
    private Method foundAdvertisedName;
    private long handle;
    private boolean isConnected;
    private boolean isShared;
    private String keyStoreFileName;
    private KeyStoreListener keyStoreListener;
    private Method lostAdvertisedName;

    public enum RemoteMessage {
        Ignore,
        Receive
    }

    private native Status connect(String str, KeyStoreListener keyStoreListener, String str2, AuthListenerInternal authListenerInternal, String str3, boolean z);

    private native void create(String str, boolean z);

    private native synchronized void destroy();

    private native void disconnect(String str);

    private native Status enablePeerSecurity(String str, AuthListenerInternal authListenerInternal, String str2, Boolean bool);

    private native Status joinSessionAsync(String str, short s, SessionOpts sessionOpts, SessionListener sessionListener, OnJoinSessionListener onJoinSessionListener, Object obj);

    private native Status registerBusObject(String str, BusObject busObject, InterfaceDescription[] interfaceDescriptionArr);

    private native Status registerNativeSignalHandler(String str, String str2, Object obj, Method method, String str3);

    public native Status addMatch(String str);

    public native Status advertiseName(String str, short s);

    public native Status bindSessionPort(Mutable.ShortValue shortValue, SessionOpts sessionOpts, SessionPortListener sessionPortListener);

    public native Status cancelAdvertiseName(String str, short s);

    public native Status cancelFindAdvertisedName(String str);

    public native void clearKeyStore();

    public native Status clearKeys(String str);

    public native Status findAdvertisedName(String str);

    public native String getGlobalGUIDString();

    public native Status getKeyExpiration(String str, Mutable.IntegerValue integerValue);

    public native MessageContext getMessageContext();

    public native Status getPeerGUID(String str, Mutable.StringValue stringValue);

    public native Status getSessionFd(int i, Mutable.IntegerValue integerValue);

    public native String getUniqueName();

    public native Status joinSession(String str, short s, Mutable.IntegerValue integerValue, SessionOpts sessionOpts, SessionListener sessionListener);

    public native Status leaveSession(int i);

    public native void registerBusListener(BusListener busListener);

    public native Status releaseName(String str);

    public native Status reloadKeyStore();

    public native Status removeMatch(String str);

    public native Status requestName(String str, int i);

    public native Status setDaemonDebug(String str, int i);

    public native void setDebugLevel(String str, int i);

    public native Status setKeyExpiration(String str, int i);

    public native Status setLinkTimeout(int i, Mutable.IntegerValue integerValue);

    public native void setLogLevels(String str);

    public native Status setSessionListener(int i, SessionListener sessionListener);

    public native Status unbindSessionPort(short s);

    public native void unregisterBusListener(BusListener busListener);

    public native void unregisterBusObject(BusObject busObject);

    public native void unregisterSignalHandler(Object obj, Method method);

    public native void useOSLogging(boolean z);

    public Status joinSession(String str, short s, SessionOpts sessionOpts, SessionListener sessionListener, OnJoinSessionListener onJoinSessionListener, Object obj) {
        return joinSessionAsync(str, s, sessionOpts, sessionListener, onJoinSessionListener, obj);
    }

    private class AuthListenerInternal {
        private static final int CERT_CHAIN = 4;
        private static final int EXPIRATION = 32;
        private static final int LOGON_ENTRY = 16;
        private static final int NEW_PASSWORD = 4097;
        private static final int ONE_TIME_PWD = 8193;
        private static final int PASSWORD = 1;
        private static final int PRIVATE_KEY = 8;
        private static final int USER_NAME = 2;
        private AuthListener authListener;
        private SecurityViolationListener violationListener;

        private AuthListenerInternal() {
            this.authListener = null;
        }

        public void setAuthListener(AuthListener authListener) {
            this.authListener = authListener;
        }

        public boolean authListenerSet() {
            return this.authListener != null;
        }

        public void setSecurityViolationListener(SecurityViolationListener securityViolationListener) {
            this.violationListener = securityViolationListener;
        }

        public AuthListener.Credentials requestCredentials(String str, String str2, int i, String str3, int i2) throws BusException {
            if (this.authListener == null) {
                throw new BusException("No registered application AuthListener");
            }
            AuthListener.Credentials credentials = new AuthListener.Credentials();
            ArrayList arrayList = new ArrayList();
            if ((i2 & 1) == 1) {
                arrayList.add(new AuthListener.PasswordRequest(credentials, (i2 & 4097) == 4097, (i2 & ONE_TIME_PWD) == ONE_TIME_PWD));
            }
            if ((i2 & 2) == 2) {
                arrayList.add(new AuthListener.UserNameRequest(credentials));
            }
            if ((i2 & 4) == 4) {
                arrayList.add(new AuthListener.CertificateRequest(credentials));
            }
            if ((i2 & 8) == 8) {
                arrayList.add(new AuthListener.PrivateKeyRequest(credentials));
            }
            if ((i2 & 16) == 16) {
                arrayList.add(new AuthListener.LogonEntryRequest(credentials));
            }
            arrayList.add(new AuthListener.ExpirationRequest(credentials));
            if (this.authListener.requested(str, str2, i, str3, (AuthListener.AuthRequest[]) arrayList.toArray(new AuthListener.AuthRequest[0]))) {
                return credentials;
            }
            return null;
        }

        public boolean verifyCredentials(String str, String str2, String str3, String str4) throws BusException {
            if (this.authListener == null) {
                throw new BusException("No registered application AuthListener");
            }
            return this.authListener.requested(str, str2, 0, str3 == null ? "" : str3, new AuthListener.AuthRequest[]{new AuthListener.VerifyRequest(str4)});
        }

        public void securityViolation(Status status) {
            if (this.violationListener != null) {
                this.violationListener.violated(status);
            }
        }

        public void authenticationComplete(String str, String str2, boolean z) {
            if (this.authListener != null) {
                this.authListener.completed(str, str2, z);
            }
        }
    }

    public BusAttachment(String str, RemoteMessage remoteMessage) {
        this.isShared = false;
        this.isConnected = false;
        this.allowRemoteMessages = remoteMessage == RemoteMessage.Receive;
        this.busAuthListener = new AuthListenerInternal();
        try {
            this.foundAdvertisedName = getClass().getDeclaredMethod("foundAdvertisedName", String.class, Short.class, String.class);
            this.foundAdvertisedName.setAccessible(true);
            this.lostAdvertisedName = getClass().getDeclaredMethod("lostAdvertisedName", String.class, Short.class, String.class);
            this.lostAdvertisedName.setAccessible(true);
        } catch (NoSuchMethodException e) {
        }
        create(str, this.allowRemoteMessages);
        this.dbusbo = new ProxyBusObject(this, "org.freedesktop.DBus", "/org/freedesktop/DBus", 0, new Class[]{DBusProxyObj.class});
        this.dbus = (DBusProxyObj) this.dbusbo.getInterface(DBusProxyObj.class);
        this.executor = Executors.newSingleThreadExecutor();
    }

    public BusAttachment(String str) {
        this(str, RemoteMessage.Ignore);
    }

    public void release() {
        if (this.isConnected) {
            disconnect();
        }
        if (this.dbusbo != null) {
            this.dbusbo.release();
            this.dbusbo = null;
        }
        this.dbus = null;
        destroy();
    }

    protected void finalize() throws Throwable {
        if (this.isConnected) {
            disconnect();
        }
        try {
            this.dbusbo = null;
            this.dbus = null;
            destroy();
        } finally {
            super.finalize();
        }
    }

    static byte[] encode(char[] cArr) {
        try {
            ByteBuffer byteBufferEncode = Charset.forName("UTF-8").newEncoder().encode(CharBuffer.wrap(cArr));
            byte[] bArr = new byte[byteBufferEncode.limit()];
            byteBufferEncode.get(bArr);
            return bArr;
        } catch (CharacterCodingException e) {
            BusException.log(e);
            return null;
        }
    }

    void execute(Runnable runnable) {
        this.executor.execute(runnable);
    }

    public Status connect() {
        if (System.getProperty("os.name").startsWith("Windows")) {
            this.address = System.getProperty("org.alljoyn.bus.address", "tcp:addr=127.0.0.1,port=9955");
        } else {
            this.address = System.getProperty("org.alljoyn.bus.address", "unix:abstract=alljoyn");
        }
        if (this.address != null) {
            Status statusConnect = connect(this.address, this.keyStoreListener, this.authMechanisms, this.busAuthListener, this.keyStoreFileName, this.isShared);
            if (statusConnect == Status.OK) {
                this.isConnected = true;
                return statusConnect;
            }
            return statusConnect;
        }
        return Status.INVALID_CONNECT_ARGS;
    }

    public void disconnect() {
        if (this.address != null) {
            disconnect(this.address);
            this.isConnected = false;
        }
    }

    public Status registerBusObject(BusObject busObject, String str) {
        try {
            ArrayList arrayList = new ArrayList();
            Status statusCreate = InterfaceDescription.create(this, busObject.getClass().getInterfaces(), arrayList);
            if (statusCreate == Status.OK) {
                return registerBusObject(str, busObject, (InterfaceDescription[]) arrayList.toArray(new InterfaceDescription[0]));
            }
            return statusCreate;
        } catch (AnnotationBusException e) {
            BusException.log(e);
            return Status.BAD_ANNOTATION;
        }
    }

    public ProxyBusObject getProxyBusObject(String str, String str2, int i, Class[] clsArr) {
        return new ProxyBusObject(this, str, str2, i, clsArr);
    }

    public DBusProxyObj getDBusProxyObj() {
        return this.dbus;
    }

    public Status registerSignalHandler(String str, String str2, Object obj, Method method) {
        return registerSignalHandler(str, str2, obj, method, "");
    }

    public Status registerSignalHandler(String str, String str2, Object obj, Method method, String str3) {
        String name;
        Status statusRegisterNativeSignalHandler = registerNativeSignalHandler(str, str2, obj, method, str3);
        if (statusRegisterNativeSignalHandler == Status.BUS_NO_SUCH_INTERFACE) {
            try {
                Class<?> cls = Class.forName(str);
                Status statusCreate = new InterfaceDescription().create(this, cls);
                if (statusCreate == Status.OK) {
                    String name2 = InterfaceDescription.getName(cls);
                    try {
                        name = InterfaceDescription.getName(cls.getMethod(str2, method.getParameterTypes()));
                    } catch (NoSuchMethodException e) {
                        name = str2;
                    }
                    return registerNativeSignalHandler(name2, name, obj, method, str3);
                }
                return statusCreate;
            } catch (ClassNotFoundException e2) {
                BusException.log(e2);
                return Status.BUS_NO_SUCH_INTERFACE;
            } catch (AnnotationBusException e3) {
                BusException.log(e3);
                return Status.BAD_ANNOTATION;
            }
        }
        return statusRegisterNativeSignalHandler;
    }

    public Status registerSignalHandlers(Object obj) {
        Status statusRegisterSignalHandler;
        Status status = Status.OK;
        Method[] methods = obj.getClass().getMethods();
        int length = methods.length;
        int i = 0;
        while (i < length) {
            Method method = methods[i];
            BusSignalHandler busSignalHandler = (BusSignalHandler) method.getAnnotation(BusSignalHandler.class);
            if (busSignalHandler != null) {
                statusRegisterSignalHandler = registerSignalHandler(busSignalHandler.iface(), busSignalHandler.signal(), obj, method, busSignalHandler.source());
                if (statusRegisterSignalHandler != Status.OK) {
                    return statusRegisterSignalHandler;
                }
            } else {
                statusRegisterSignalHandler = status;
            }
            i++;
            status = statusRegisterSignalHandler;
        }
        return status;
    }

    public void unregisterSignalHandlers(Object obj) {
        for (Method method : obj.getClass().getMethods()) {
            if (((BusSignalHandler) method.getAnnotation(BusSignalHandler.class)) != null) {
                unregisterSignalHandler(obj, method);
            }
        }
    }

    public void registerKeyStoreListener(KeyStoreListener keyStoreListener) {
        this.keyStoreListener = keyStoreListener;
    }

    public Status registerAuthListener(String str, AuthListener authListener, String str2, boolean z) {
        if (this.busAuthListener.authListenerSet()) {
            return Status.ALREADY_REGISTERED;
        }
        this.authMechanisms = str;
        this.busAuthListener.setAuthListener(authListener);
        this.keyStoreFileName = str2;
        this.isShared = z;
        Status statusEnablePeerSecurity = enablePeerSecurity(this.authMechanisms, this.busAuthListener, this.keyStoreFileName, Boolean.valueOf(z));
        if (statusEnablePeerSecurity != Status.OK) {
            this.busAuthListener.setAuthListener(null);
            this.authMechanisms = null;
            return statusEnablePeerSecurity;
        }
        return statusEnablePeerSecurity;
    }

    public Status registerAuthListener(String str, AuthListener authListener, String str2) {
        return registerAuthListener(str, authListener, str2, false);
    }

    public Status registerAuthListener(String str, AuthListener authListener) {
        return registerAuthListener(str, authListener, null, false);
    }

    public void registerSecurityViolationListener(SecurityViolationListener securityViolationListener) {
        this.busAuthListener.setSecurityViolationListener(securityViolationListener);
    }
}
