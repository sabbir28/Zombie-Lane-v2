.class public Lorg/alljoyn/bus/SignalEmitter;
.super Ljava/lang/Object;
.source "SignalEmitter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/alljoyn/bus/SignalEmitter$1;,
        Lorg/alljoyn/bus/SignalEmitter$Emitter;,
        Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;
    }
.end annotation


# static fields
.field private static final COMPRESSED:I = 0x40

.field private static final GLOBAL_BROADCAST:I = 0x20


# instance fields
.field private destination:Ljava/lang/String;

.field private flags:I

.field private proxy:Ljava/lang/Object;

.field private sessionId:I

.field private source:Lorg/alljoyn/bus/BusObject;

.field private timeToLive:I


# direct methods
.method public constructor <init>(Lorg/alljoyn/bus/BusObject;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    sget-object v2, Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;->Off:Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;

    invoke-direct {p0, p1, v0, v1, v2}, Lorg/alljoyn/bus/SignalEmitter;-><init>(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V

    return-void
.end method

.method public constructor <init>(Lorg/alljoyn/bus/BusObject;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, p3}, Lorg/alljoyn/bus/SignalEmitter;-><init>(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V

    return-void
.end method

.method public constructor <init>(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lorg/alljoyn/bus/SignalEmitter;->source:Lorg/alljoyn/bus/BusObject;

    iput-object p2, p0, Lorg/alljoyn/bus/SignalEmitter;->destination:Ljava/lang/String;

    iput p3, p0, Lorg/alljoyn/bus/SignalEmitter;->sessionId:I

    sget-object v0, Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;->On:Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;

    if-ne p4, v0, :cond_0

    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    or-int/lit8 v0, v0, 0x20

    :goto_0
    iput v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Lorg/alljoyn/bus/SignalEmitter$Emitter;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lorg/alljoyn/bus/SignalEmitter$Emitter;-><init>(Lorg/alljoyn/bus/SignalEmitter;Lorg/alljoyn/bus/SignalEmitter$1;)V

    invoke-static {v0, v1, v2}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lorg/alljoyn/bus/SignalEmitter;->proxy:Ljava/lang/Object;

    return-void

    :cond_0
    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    and-int/lit8 v0, v0, -0x21

    goto :goto_0
.end method

.method public constructor <init>(Lorg/alljoyn/bus/BusObject;Lorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1, p2}, Lorg/alljoyn/bus/SignalEmitter;-><init>(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILorg/alljoyn/bus/SignalEmitter$GlobalBroadcast;)V

    return-void
.end method

.method static synthetic access$100(Lorg/alljoyn/bus/SignalEmitter;)Lorg/alljoyn/bus/BusObject;
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/SignalEmitter;->source:Lorg/alljoyn/bus/BusObject;

    return-object v0
.end method

.method static synthetic access$200(Lorg/alljoyn/bus/SignalEmitter;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lorg/alljoyn/bus/SignalEmitter;->destination:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lorg/alljoyn/bus/SignalEmitter;)I
    .locals 1

    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->sessionId:I

    return v0
.end method

.method static synthetic access$400(Lorg/alljoyn/bus/SignalEmitter;)I
    .locals 1

    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->timeToLive:I

    return v0
.end method

.method static synthetic access$500(Lorg/alljoyn/bus/SignalEmitter;)I
    .locals 1

    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    return v0
.end method

.method static synthetic access$600(Lorg/alljoyn/bus/SignalEmitter;Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/BusException;
        }
    .end annotation

    invoke-direct/range {p0 .. p9}, Lorg/alljoyn/bus/SignalEmitter;->signal(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;II)V

    return-void
.end method

.method private native signal(Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;II)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/BusException;
        }
    .end annotation
.end method


# virtual methods
.method public getInterface(Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    iget-object v0, p0, Lorg/alljoyn/bus/SignalEmitter;->proxy:Ljava/lang/Object;

    return-object v0
.end method

.method public setCompressHeader(Z)V
    .locals 1

    if-eqz p1, :cond_0

    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    or-int/lit8 v0, v0, 0x40

    :goto_0
    iput v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    return-void

    :cond_0
    iget v0, p0, Lorg/alljoyn/bus/SignalEmitter;->flags:I

    and-int/lit8 v0, v0, -0x41

    goto :goto_0
.end method

.method public setTimeToLive(I)V
    .locals 0

    iput p1, p0, Lorg/alljoyn/bus/SignalEmitter;->timeToLive:I

    return-void
.end method
