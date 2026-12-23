.class public final Lorg/alljoyn/bus/MessageContext;
.super Ljava/lang/Object;
.source "MessageContext.java"


# instance fields
.field public authMechanism:Ljava/lang/String;

.field public destination:Ljava/lang/String;

.field public interfaceName:Ljava/lang/String;

.field public isUnreliable:Z

.field public memberName:Ljava/lang/String;

.field public objectPath:Ljava/lang/String;

.field public sender:Ljava/lang/String;

.field public sessionId:I

.field public signature:Ljava/lang/String;


# direct methods
.method private constructor <init>(ZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lorg/alljoyn/bus/MessageContext;->isUnreliable:Z

    iput-object p2, p0, Lorg/alljoyn/bus/MessageContext;->objectPath:Ljava/lang/String;

    iput-object p3, p0, Lorg/alljoyn/bus/MessageContext;->interfaceName:Ljava/lang/String;

    iput-object p4, p0, Lorg/alljoyn/bus/MessageContext;->memberName:Ljava/lang/String;

    iput-object p5, p0, Lorg/alljoyn/bus/MessageContext;->destination:Ljava/lang/String;

    iput-object p6, p0, Lorg/alljoyn/bus/MessageContext;->sender:Ljava/lang/String;

    iput p7, p0, Lorg/alljoyn/bus/MessageContext;->sessionId:I

    iput-object p8, p0, Lorg/alljoyn/bus/MessageContext;->signature:Ljava/lang/String;

    iput-object p9, p0, Lorg/alljoyn/bus/MessageContext;->authMechanism:Ljava/lang/String;

    return-void
.end method
