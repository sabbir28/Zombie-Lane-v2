.class public Lorg/alljoyn/bus/BusAttachment;
.super Ljava/lang/Object;
.source "BusAttachment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/alljoyn/bus/BusAttachment$1;,
        Lorg/alljoyn/bus/BusAttachment$RemoteMessage;,
        Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;
    }
.end annotation


# static fields
.field public static final ALLJOYN_MAX_ARRAY_LEN:I = 0x20000

.field public static final ALLJOYN_MAX_PACKET_LEN:I = 0x20000

.field public static final ALLJOYN_NAME_FLAG_ALLOW_REPLACEMENT:I = 0x1

.field public static final ALLJOYN_REQUESTNAME_FLAG_DO_NOT_QUEUE:I = 0x4

.field public static final ALLJOYN_REQUESTNAME_FLAG_REPLACE_EXISTING:I = 0x2

.field public static final SESSION_ID_ANY:I

.field public static final SESSION_PORT_ANY:S


# instance fields
.field private address:Ljava/lang/String;

.field private allowRemoteMessages:Z

.field private authMechanisms:Ljava/lang/String;

.field private busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

.field private dbus:Lorg/alljoyn/bus/ifaces/DBusProxyObj;

.field private dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

.field private executor:Ljava/util/concurrent/ExecutorService;

.field private foundAdvertisedName:Ljava/lang/reflect/Method;

.field private handle:J

.field private isConnected:Z

.field private isShared:Z

.field private keyStoreFileName:Ljava/lang/String;

.field private keyStoreListener:Lorg/alljoyn/bus/KeyStoreListener;

.field private lostAdvertisedName:Ljava/lang/reflect/Method;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    sget-object v0, Lorg/alljoyn/bus/BusAttachment$RemoteMessage;->Ignore:Lorg/alljoyn/bus/BusAttachment$RemoteMessage;

    invoke-direct {p0, p1, v0}, Lorg/alljoyn/bus/BusAttachment;-><init>(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$RemoteMessage;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$RemoteMessage;)V
    .locals 7

    const/4 v1, 0x1

    const/4 v4, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean v4, p0, Lorg/alljoyn/bus/BusAttachment;->isShared:Z

    iput-boolean v4, p0, Lorg/alljoyn/bus/BusAttachment;->isConnected:Z

    sget-object v0, Lorg/alljoyn/bus/BusAttachment$RemoteMessage;->Receive:Lorg/alljoyn/bus/BusAttachment$RemoteMessage;

    if-ne p2, v0, :cond_0

    move v0, v1

    :goto_0
    iput-boolean v0, p0, Lorg/alljoyn/bus/BusAttachment;->allowRemoteMessages:Z

    new-instance v0, Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;-><init>(Lorg/alljoyn/bus/BusAttachment;Lorg/alljoyn/bus/BusAttachment$1;)V

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "foundAdvertisedName"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v3, v5

    const/4 v5, 0x1

    const-class v6, Ljava/lang/Short;

    aput-object v6, v3, v5

    const/4 v5, 0x2

    const-class v6, Ljava/lang/String;

    aput-object v6, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->foundAdvertisedName:Ljava/lang/reflect/Method;

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->foundAdvertisedName:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v2, "lostAdvertisedName"

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v5, 0x0

    const-class v6, Ljava/lang/String;

    aput-object v6, v3, v5

    const/4 v5, 0x1

    const-class v6, Ljava/lang/Short;

    aput-object v6, v3, v5

    const/4 v5, 0x2

    const-class v6, Ljava/lang/String;

    aput-object v6, v3, v5

    invoke-virtual {v0, v2, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->lostAdvertisedName:Ljava/lang/reflect/Method;

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->lostAdvertisedName:Ljava/lang/reflect/Method;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/NoSuchMethodException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    iget-boolean v0, p0, Lorg/alljoyn/bus/BusAttachment;->allowRemoteMessages:Z

    invoke-direct {p0, p1, v0}, Lorg/alljoyn/bus/BusAttachment;->create(Ljava/lang/String;Z)V

    new-instance v0, Lorg/alljoyn/bus/ProxyBusObject;

    const-string v2, "org.freedesktop.DBus"

    const-string v3, "/org/freedesktop/DBus"

    new-array v5, v1, [Ljava/lang/Class;

    const-class v1, Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    aput-object v1, v5, v4

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lorg/alljoyn/bus/ProxyBusObject;-><init>(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/Class;)V

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

    const-class v1, Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/ProxyBusObject;->getInterface(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbus:Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->executor:Ljava/util/concurrent/ExecutorService;

    return-void

    :cond_0
    move v0, v4

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method private native connect(Ljava/lang/String;Lorg/alljoyn/bus/KeyStoreListener;Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;Ljava/lang/String;Z)Lorg/alljoyn/bus/Status;
.end method

.method private native create(Ljava/lang/String;Z)V
.end method

.method private synchronized native declared-synchronized destroy()V
.end method

.method private native disconnect(Ljava/lang/String;)V
.end method

.method private native enablePeerSecurity(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/alljoyn/bus/Status;
.end method

.method static encode([C)[B
    .locals 2

    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {v0}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newEncoder()Ljava/nio/charset/CharsetEncoder;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/CharBuffer;->wrap([C)Ljava/nio/CharBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetEncoder;->encode(Ljava/nio/CharBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    new-array v0, v0, [B

    invoke-virtual {v1, v0}, Ljava/nio/ByteBuffer;->get([B)Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lorg/alljoyn/bus/BusException;->log(Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method private native joinSessionAsync(Ljava/lang/String;SLorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionListener;Lorg/alljoyn/bus/OnJoinSessionListener;Ljava/lang/Object;)Lorg/alljoyn/bus/Status;
.end method

.method private native registerBusObject(Ljava/lang/String;Lorg/alljoyn/bus/BusObject;[Lorg/alljoyn/bus/InterfaceDescription;)Lorg/alljoyn/bus/Status;
.end method

.method private native registerNativeSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method


# virtual methods
.method public native addMatch(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method public native advertiseName(Ljava/lang/String;S)Lorg/alljoyn/bus/Status;
.end method

.method public native bindSessionPort(Lorg/alljoyn/bus/Mutable$ShortValue;Lorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionPortListener;)Lorg/alljoyn/bus/Status;
.end method

.method public native cancelAdvertiseName(Ljava/lang/String;S)Lorg/alljoyn/bus/Status;
.end method

.method public native cancelFindAdvertisedName(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method public native clearKeyStore()V
.end method

.method public native clearKeys(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method public connect()Lorg/alljoyn/bus/Status;
    .locals 7

    const-string v0, "os.name"

    invoke-static {v0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "Windows"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "org.alljoyn.bus.address"

    const-string/jumbo v1, "tcp:addr=127.0.0.1,port=9955"

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->address:Ljava/lang/String;

    :goto_0
    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->address:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v1, p0, Lorg/alljoyn/bus/BusAttachment;->address:Ljava/lang/String;

    iget-object v2, p0, Lorg/alljoyn/bus/BusAttachment;->keyStoreListener:Lorg/alljoyn/bus/KeyStoreListener;

    iget-object v3, p0, Lorg/alljoyn/bus/BusAttachment;->authMechanisms:Ljava/lang/String;

    iget-object v4, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    iget-object v5, p0, Lorg/alljoyn/bus/BusAttachment;->keyStoreFileName:Ljava/lang/String;

    iget-boolean v6, p0, Lorg/alljoyn/bus/BusAttachment;->isShared:Z

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/alljoyn/bus/BusAttachment;->connect(Ljava/lang/String;Lorg/alljoyn/bus/KeyStoreListener;Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;Ljava/lang/String;Z)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    const/4 v1, 0x1

    iput-boolean v1, p0, Lorg/alljoyn/bus/BusAttachment;->isConnected:Z

    :cond_0
    :goto_1
    return-object v0

    :cond_1
    const-string v0, "org.alljoyn.bus.address"

    const-string/jumbo v1, "unix:abstract=alljoyn"

    invoke-static {v0, v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->address:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object v0, Lorg/alljoyn/bus/Status;->INVALID_CONNECT_ARGS:Lorg/alljoyn/bus/Status;

    goto :goto_1
.end method

.method public disconnect()V
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->address:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->address:Ljava/lang/String;

    invoke-direct {p0, v0}, Lorg/alljoyn/bus/BusAttachment;->disconnect(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lorg/alljoyn/bus/BusAttachment;->isConnected:Z

    :cond_0
    return-void
.end method

.method execute(Ljava/lang/Runnable;)V
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->executor:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected finalize()V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    iget-boolean v0, p0, Lorg/alljoyn/bus/BusAttachment;->isConnected:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/alljoyn/bus/BusAttachment;->disconnect()V

    :cond_0
    const/4 v0, 0x0

    :try_start_0
    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

    const/4 v0, 0x0

    iput-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbus:Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    invoke-direct {p0}, Lorg/alljoyn/bus/BusAttachment;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method

.method public native findAdvertisedName(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method public getDBusProxyObj()Lorg/alljoyn/bus/ifaces/DBusProxyObj;
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbus:Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    return-object v0
.end method

.method public native getGlobalGUIDString()Ljava/lang/String;
.end method

.method public native getKeyExpiration(Ljava/lang/String;Lorg/alljoyn/bus/Mutable$IntegerValue;)Lorg/alljoyn/bus/Status;
.end method

.method public native getMessageContext()Lorg/alljoyn/bus/MessageContext;
.end method

.method public native getPeerGUID(Ljava/lang/String;Lorg/alljoyn/bus/Mutable$StringValue;)Lorg/alljoyn/bus/Status;
.end method

.method public getProxyBusObject(Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/Class;)Lorg/alljoyn/bus/ProxyBusObject;
    .locals 6

    new-instance v0, Lorg/alljoyn/bus/ProxyBusObject;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lorg/alljoyn/bus/ProxyBusObject;-><init>(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;Ljava/lang/String;I[Ljava/lang/Class;)V

    return-object v0
.end method

.method public native getSessionFd(ILorg/alljoyn/bus/Mutable$IntegerValue;)Lorg/alljoyn/bus/Status;
.end method

.method public native getUniqueName()Ljava/lang/String;
.end method

.method public native joinSession(Ljava/lang/String;SLorg/alljoyn/bus/Mutable$IntegerValue;Lorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionListener;)Lorg/alljoyn/bus/Status;
.end method

.method public joinSession(Ljava/lang/String;SLorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionListener;Lorg/alljoyn/bus/OnJoinSessionListener;Ljava/lang/Object;)Lorg/alljoyn/bus/Status;
    .locals 1

    invoke-direct/range {p0 .. p6}, Lorg/alljoyn/bus/BusAttachment;->joinSessionAsync(Ljava/lang/String;SLorg/alljoyn/bus/SessionOpts;Lorg/alljoyn/bus/SessionListener;Lorg/alljoyn/bus/OnJoinSessionListener;Ljava/lang/Object;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    return-object v0
.end method

.method public native leaveSession(I)Lorg/alljoyn/bus/Status;
.end method

.method public registerAuthListener(Ljava/lang/String;Lorg/alljoyn/bus/AuthListener;)Lorg/alljoyn/bus/Status;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, v0, v1}, Lorg/alljoyn/bus/BusAttachment;->registerAuthListener(Ljava/lang/String;Lorg/alljoyn/bus/AuthListener;Ljava/lang/String;Z)Lorg/alljoyn/bus/Status;

    move-result-object v0

    return-object v0
.end method

.method public registerAuthListener(Ljava/lang/String;Lorg/alljoyn/bus/AuthListener;Ljava/lang/String;)Lorg/alljoyn/bus/Status;
    .locals 1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, p3, v0}, Lorg/alljoyn/bus/BusAttachment;->registerAuthListener(Ljava/lang/String;Lorg/alljoyn/bus/AuthListener;Ljava/lang/String;Z)Lorg/alljoyn/bus/Status;

    move-result-object v0

    return-object v0
.end method

.method public registerAuthListener(Ljava/lang/String;Lorg/alljoyn/bus/AuthListener;Ljava/lang/String;Z)Lorg/alljoyn/bus/Status;
    .locals 5

    const/4 v4, 0x0

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    invoke-virtual {v0}, Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;->authListenerSet()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lorg/alljoyn/bus/Status;->ALREADY_REGISTERED:Lorg/alljoyn/bus/Status;

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    iput-object p1, p0, Lorg/alljoyn/bus/BusAttachment;->authMechanisms:Ljava/lang/String;

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    invoke-virtual {v0, p2}, Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;->setAuthListener(Lorg/alljoyn/bus/AuthListener;)V

    iput-object p3, p0, Lorg/alljoyn/bus/BusAttachment;->keyStoreFileName:Ljava/lang/String;

    iput-boolean p4, p0, Lorg/alljoyn/bus/BusAttachment;->isShared:Z

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->authMechanisms:Ljava/lang/String;

    iget-object v1, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    iget-object v2, p0, Lorg/alljoyn/bus/BusAttachment;->keyStoreFileName:Ljava/lang/String;

    invoke-static {p4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {p0, v0, v1, v2, v3}, Lorg/alljoyn/bus/BusAttachment;->enablePeerSecurity(Ljava/lang/String;Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    invoke-virtual {v1, v4}, Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;->setAuthListener(Lorg/alljoyn/bus/AuthListener;)V

    iput-object v4, p0, Lorg/alljoyn/bus/BusAttachment;->authMechanisms:Ljava/lang/String;

    goto :goto_0
.end method

.method public native registerBusListener(Lorg/alljoyn/bus/BusListener;)V
.end method

.method public registerBusObject(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;)Lorg/alljoyn/bus/Status;
    .locals 3

    :try_start_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v0

    invoke-static {p0, v0, v1}, Lorg/alljoyn/bus/InterfaceDescription;->create(Lorg/alljoyn/bus/BusAttachment;[Ljava/lang/Class;Ljava/util/List;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v2, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v2, :cond_0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    new-array v0, v0, [Lorg/alljoyn/bus/InterfaceDescription;

    invoke-interface {v1, v0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/alljoyn/bus/InterfaceDescription;

    invoke-direct {p0, p2, p1, v0}, Lorg/alljoyn/bus/BusAttachment;->registerBusObject(Ljava/lang/String;Lorg/alljoyn/bus/BusObject;[Lorg/alljoyn/bus/InterfaceDescription;)Lorg/alljoyn/bus/Status;
    :try_end_0
    .catch Lorg/alljoyn/bus/AnnotationBusException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lorg/alljoyn/bus/BusException;->log(Ljava/lang/Throwable;)V

    sget-object v0, Lorg/alljoyn/bus/Status;->BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

    goto :goto_0
.end method

.method public registerKeyStoreListener(Lorg/alljoyn/bus/KeyStoreListener;)V
    .locals 0

    iput-object p1, p0, Lorg/alljoyn/bus/BusAttachment;->keyStoreListener:Lorg/alljoyn/bus/KeyStoreListener;

    return-void
.end method

.method public registerSecurityViolationListener(Lorg/alljoyn/bus/SecurityViolationListener;)V
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->busAuthListener:Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;

    invoke-virtual {v0, p1}, Lorg/alljoyn/bus/BusAttachment$AuthListenerInternal;->setSecurityViolationListener(Lorg/alljoyn/bus/SecurityViolationListener;)V

    return-void
.end method

.method public registerSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;)Lorg/alljoyn/bus/Status;
    .locals 6

    const-string v5, ""

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-virtual/range {v0 .. v5}, Lorg/alljoyn/bus/BusAttachment;->registerSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    return-object v0
.end method

.method public registerSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)Lorg/alljoyn/bus/Status;
    .locals 6

    invoke-direct/range {p0 .. p5}, Lorg/alljoyn/bus/BusAttachment;->registerNativeSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    new-instance v0, Lorg/alljoyn/bus/InterfaceDescription;

    invoke-direct {v0}, Lorg/alljoyn/bus/InterfaceDescription;-><init>()V

    invoke-virtual {v0, p0, v2}, Lorg/alljoyn/bus/InterfaceDescription;->create(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/Class;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    invoke-static {v2}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/Class;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Lorg/alljoyn/bus/AnnotationBusException; {:try_start_0 .. :try_end_0} :catch_2

    move-result-object v1

    :try_start_1
    invoke-virtual {p4}, Ljava/lang/reflect/Method;->getParameterTypes()[Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, p2, v0}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-static {v0}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/reflect/Method;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/NoSuchMethodException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Lorg/alljoyn/bus/AnnotationBusException; {:try_start_1 .. :try_end_1} :catch_2

    move-result-object v2

    :goto_0
    move-object v0, p0

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    :try_start_2
    invoke-direct/range {v0 .. v5}, Lorg/alljoyn/bus/BusAttachment;->registerNativeSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)Lorg/alljoyn/bus/Status;
    :try_end_2
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Lorg/alljoyn/bus/AnnotationBusException; {:try_start_2 .. :try_end_2} :catch_2

    move-result-object v0

    :cond_0
    :goto_1
    return-object v0

    :catch_0
    move-exception v0

    move-object v2, p2

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-static {v0}, Lorg/alljoyn/bus/BusException;->log(Ljava/lang/Throwable;)V

    sget-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

    goto :goto_1

    :catch_2
    move-exception v0

    invoke-static {v0}, Lorg/alljoyn/bus/BusException;->log(Ljava/lang/Throwable;)V

    sget-object v0, Lorg/alljoyn/bus/Status;->BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

    goto :goto_1
.end method

.method public registerSignalHandlers(Ljava/lang/Object;)Lorg/alljoyn/bus/Status;
    .locals 9

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v7

    array-length v8, v7

    const/4 v0, 0x0

    move v6, v0

    :goto_0
    if-ge v6, v8, :cond_2

    aget-object v4, v7, v6

    const-class v0, Lorg/alljoyn/bus/annotation/BusSignalHandler;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusSignalHandler;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignalHandler;->iface()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignalHandler;->signal()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignalHandler;->source()Ljava/lang/String;

    move-result-object v5

    move-object v0, p0

    move-object v3, p1

    invoke-virtual/range {v0 .. v5}, Lorg/alljoyn/bus/BusAttachment;->registerSignalHandler(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;Ljava/lang/reflect/Method;Ljava/lang/String;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_1

    :goto_1
    return-object v0

    :cond_0
    move-object v0, v1

    :cond_1
    add-int/lit8 v1, v6, 0x1

    move v6, v1

    move-object v1, v0

    goto :goto_0

    :cond_2
    move-object v0, v1

    goto :goto_1
.end method

.method public release()V
    .locals 3

    const/4 v2, 0x0

    iget-boolean v0, p0, Lorg/alljoyn/bus/BusAttachment;->isConnected:Z

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-virtual {p0}, Lorg/alljoyn/bus/BusAttachment;->disconnect()V

    :cond_0
    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lorg/alljoyn/bus/BusAttachment;->dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-virtual {v0}, Lorg/alljoyn/bus/ProxyBusObject;->release()V

    iput-object v2, p0, Lorg/alljoyn/bus/BusAttachment;->dbusbo:Lorg/alljoyn/bus/ProxyBusObject;

    :cond_1
    iput-object v2, p0, Lorg/alljoyn/bus/BusAttachment;->dbus:Lorg/alljoyn/bus/ifaces/DBusProxyObj;

    invoke-direct {p0}, Lorg/alljoyn/bus/BusAttachment;->destroy()V

    return-void
.end method

.method public native releaseName(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method public native reloadKeyStore()Lorg/alljoyn/bus/Status;
.end method

.method public native removeMatch(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method public native requestName(Ljava/lang/String;I)Lorg/alljoyn/bus/Status;
.end method

.method public native setDaemonDebug(Ljava/lang/String;I)Lorg/alljoyn/bus/Status;
.end method

.method public native setDebugLevel(Ljava/lang/String;I)V
.end method

.method public native setKeyExpiration(Ljava/lang/String;I)Lorg/alljoyn/bus/Status;
.end method

.method public native setLinkTimeout(ILorg/alljoyn/bus/Mutable$IntegerValue;)Lorg/alljoyn/bus/Status;
.end method

.method public native setLogLevels(Ljava/lang/String;)V
.end method

.method public native setSessionListener(ILorg/alljoyn/bus/SessionListener;)Lorg/alljoyn/bus/Status;
.end method

.method public native unbindSessionPort(S)Lorg/alljoyn/bus/Status;
.end method

.method public native unregisterBusListener(Lorg/alljoyn/bus/BusListener;)V
.end method

.method public native unregisterBusObject(Lorg/alljoyn/bus/BusObject;)V
.end method

.method public native unregisterSignalHandler(Ljava/lang/Object;Ljava/lang/reflect/Method;)V
.end method

.method public unregisterSignalHandlers(Ljava/lang/Object;)V
    .locals 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v4, v2, v1

    const-class v0, Lorg/alljoyn/bus/annotation/BusSignalHandler;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusSignalHandler;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, v4}, Lorg/alljoyn/bus/BusAttachment;->unregisterSignalHandler(Ljava/lang/Object;Ljava/lang/reflect/Method;)V

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public native useOSLogging(Z)V
.end method
