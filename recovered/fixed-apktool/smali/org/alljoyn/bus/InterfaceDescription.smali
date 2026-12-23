.class Lorg/alljoyn/bus/InterfaceDescription;
.super Ljava/lang/Object;
.source "InterfaceDescription.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/alljoyn/bus/InterfaceDescription$Property;
    }
.end annotation


# static fields
.field private static final INVALID:I = 0x0

.field private static final METHOD_CALL:I = 0x1

.field private static final READ:I = 0x1

.field private static final RW:I = 0x3

.field private static final SIGNAL:I = 0x4

.field private static final WRITE:I = 0x2


# instance fields
.field private handle:J

.field private members:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/reflect/Method;",
            ">;"
        }
    .end annotation
.end field

.field private properties:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lorg/alljoyn/bus/InterfaceDescription$Property;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->members:Ljava/util/List;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->properties:Ljava/util/Map;

    return-void
.end method

.method private native activate()V
.end method

.method private native addMember(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/alljoyn/bus/Status;
.end method

.method private addMembers(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lorg/alljoyn/bus/Status;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    const/4 v7, 0x0

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_0
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    const/4 v6, 0x0

    const-class v1, Lorg/alljoyn/bus/annotation/BusMethod;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v1

    check-cast v1, Lorg/alljoyn/bus/annotation/BusMethod;

    const-class v2, Lorg/alljoyn/bus/annotation/BusSignal;

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v2

    check-cast v2, Lorg/alljoyn/bus/annotation/BusSignal;

    const-class v3, Lorg/alljoyn/bus/annotation/AccessPermission;

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v3

    check-cast v3, Lorg/alljoyn/bus/annotation/AccessPermission;

    if-eqz v1, :cond_2

    const/4 v2, 0x1

    invoke-interface {v1}, Lorg/alljoyn/bus/annotation/BusMethod;->annotation()I

    move-result v5

    move v1, v2

    :goto_0
    if-eqz v1, :cond_0

    if-eqz v3, :cond_1

    invoke-interface {v3}, Lorg/alljoyn/bus/annotation/AccessPermission;->value()Ljava/lang/String;

    move-result-object v6

    :cond_1
    invoke-static {v0}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0}, Lorg/alljoyn/bus/InterfaceDescription;->getInputSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0}, Lorg/alljoyn/bus/InterfaceDescription;->getOutSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v4

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lorg/alljoyn/bus/InterfaceDescription;->addMember(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_0

    :goto_1
    return-object v0

    :cond_2
    if-eqz v2, :cond_4

    const/4 v1, 0x4

    invoke-interface {v2}, Lorg/alljoyn/bus/annotation/BusSignal;->annotation()I

    move-result v5

    goto :goto_0

    :cond_3
    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    goto :goto_1

    :cond_4
    move v5, v7

    move v1, v7

    goto :goto_0
.end method

.method private addProperties(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lorg/alljoyn/bus/Status;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    const/4 v2, 0x0

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/InterfaceDescription$Property;

    iget-object v1, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->get:Ljava/lang/reflect/Method;

    if-eqz v1, :cond_1

    const/4 v1, 0x1

    :goto_0
    iget-object v3, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->set:Ljava/lang/reflect/Method;

    if-eqz v3, :cond_2

    const/4 v3, 0x2

    :goto_1
    or-int/2addr v1, v3

    iget-object v3, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->name:Ljava/lang/String;

    iget-object v0, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->signature:Ljava/lang/String;

    invoke-direct {p0, v3, v0, v1}, Lorg/alljoyn/bus/InterfaceDescription;->addProperty(Ljava/lang/String;Ljava/lang/String;I)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_0

    :goto_2
    return-object v0

    :cond_1
    move v1, v2

    goto :goto_0

    :cond_2
    move v3, v2

    goto :goto_1

    :cond_3
    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    goto :goto_2
.end method

.method private native addProperty(Ljava/lang/String;Ljava/lang/String;I)Lorg/alljoyn/bus/Status;
.end method

.method private native create(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;ZII)Lorg/alljoyn/bus/Status;
.end method

.method public static create(Lorg/alljoyn/bus/BusAttachment;[Ljava/lang/Class;Ljava/util/List;)Lorg/alljoyn/bus/Status;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/alljoyn/bus/BusAttachment;",
            "[",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/util/List",
            "<",
            "Lorg/alljoyn/bus/InterfaceDescription;",
            ">;)",
            "Lorg/alljoyn/bus/Status;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    array-length v2, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v2, :cond_3

    aget-object v0, p1, v1

    const-string v3, "org.freedesktop.DBus.Properties"

    invoke-static {v0}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    :cond_0
    :goto_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const-class v3, Lorg/alljoyn/bus/annotation/BusInterface;

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v3

    if-eqz v3, :cond_0

    new-instance v3, Lorg/alljoyn/bus/InterfaceDescription;

    invoke-direct {v3}, Lorg/alljoyn/bus/InterfaceDescription;-><init>()V

    invoke-virtual {v3, p0, v0}, Lorg/alljoyn/bus/InterfaceDescription;->create(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/Class;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v4, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v4, :cond_2

    :goto_2
    return-object v0

    :cond_2
    invoke-interface {p2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    goto :goto_2
.end method

.method public static getInputSig(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    const-class v0, Lorg/alljoyn/bus/annotation/BusMethod;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusMethod;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusMethod;->signature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusMethod;->signature()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/alljoyn/bus/Signature;->typeSig([Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-class v0, Lorg/alljoyn/bus/annotation/BusSignal;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusSignal;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignal;->signature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignal;->signature()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/alljoyn/bus/Signature;->typeSig([Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/alljoyn/bus/Signature;->typeSig([Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private getMember(Ljava/lang/String;)Ljava/lang/reflect/Method;
    .locals 3

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/reflect/Method;

    invoke-static {v0}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private getMembers(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lorg/alljoyn/bus/Status;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v1

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_2

    aget-object v3, v1, v0

    const-class v4, Lorg/alljoyn/bus/annotation/BusMethod;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    if-eqz v4, :cond_1

    iget-object v4, p0, Lorg/alljoyn/bus/InterfaceDescription;->members:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-class v4, Lorg/alljoyn/bus/annotation/BusSignal;

    invoke-virtual {v3, v4}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v4

    if-eqz v4, :cond_0

    iget-object v4, p0, Lorg/alljoyn/bus/InterfaceDescription;->members:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    return-object v0
.end method

.method public static getName(Ljava/lang/Class;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-class v0, Lorg/alljoyn/bus/annotation/BusInterface;

    invoke-virtual {p0, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusInterface;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusInterface;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusInterface;->name()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getName(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .locals 2

    const-class v0, Lorg/alljoyn/bus/annotation/BusMethod;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusMethod;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusMethod;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusMethod;->name()Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-class v0, Lorg/alljoyn/bus/annotation/BusSignal;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusSignal;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignal;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignal;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-class v0, Lorg/alljoyn/bus/annotation/BusProperty;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusProperty;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusProperty;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_2

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusProperty;->name()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public static getOutSig(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    const-class v0, Lorg/alljoyn/bus/annotation/BusMethod;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusMethod;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusMethod;->replySignature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusMethod;->replySignature()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/alljoyn/bus/Signature;->typeSig(Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    const-class v0, Lorg/alljoyn/bus/annotation/BusSignal;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusSignal;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignal;->replySignature()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusSignal;->replySignature()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/alljoyn/bus/Signature;->typeSig(Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lorg/alljoyn/bus/Signature;->typeSig(Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method private getProperties(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lorg/alljoyn/bus/Status;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_5

    aget-object v4, v2, v1

    const-class v0, Lorg/alljoyn/bus/annotation/BusProperty;

    invoke-virtual {v4, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v4}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->properties:Ljava/util/Map;

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/InterfaceDescription$Property;

    if-nez v0, :cond_2

    new-instance v0, Lorg/alljoyn/bus/InterfaceDescription$Property;

    invoke-static {v4}, Lorg/alljoyn/bus/InterfaceDescription;->getPropertySig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, p0, v5, v6}, Lorg/alljoyn/bus/InterfaceDescription$Property;-><init>(Lorg/alljoyn/bus/InterfaceDescription;Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "get"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    iput-object v4, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->get:Ljava/lang/reflect/Method;

    :goto_1
    iget-object v4, p0, Lorg/alljoyn/bus/InterfaceDescription;->properties:Ljava/util/Map;

    invoke-interface {v4, v5, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_2
    iget-object v6, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->signature:Ljava/lang/String;

    invoke-static {v4}, Lorg/alljoyn/bus/InterfaceDescription;->getPropertySig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_0

    sget-object v0, Lorg/alljoyn/bus/Status;->BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

    :goto_2
    return-object v0

    :cond_3
    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v6

    const-string/jumbo v7, "set"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-virtual {v4}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object v6

    sget-object v7, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v6, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    iput-object v4, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->set:Ljava/lang/reflect/Method;

    goto :goto_1

    :cond_4
    sget-object v0, Lorg/alljoyn/bus/Status;->BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

    goto :goto_2

    :cond_5
    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    goto :goto_2
.end method

.method private getProperty(Ljava/lang/String;)[Ljava/lang/reflect/Method;
    .locals 4

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/InterfaceDescription$Property;

    iget-object v2, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->name:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/reflect/Method;

    const/4 v2, 0x0

    iget-object v3, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->get:Ljava/lang/reflect/Method;

    aput-object v3, v1, v2

    const/4 v2, 0x1

    iget-object v0, v0, Lorg/alljoyn/bus/InterfaceDescription$Property;->set:Ljava/lang/reflect/Method;

    aput-object v0, v1, v2

    move-object v0, v1

    :goto_0
    return-object v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getPropertySig(Ljava/lang/reflect/Method;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    const/4 v2, 0x0

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "get"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericReturnType()Ljava/lang/reflect/Type;

    move-result-object v0

    move-object v1, v0

    :goto_0
    const-class v0, Lorg/alljoyn/bus/annotation/BusProperty;

    invoke-virtual {p0, v0}, Ljava/lang/reflect/Method;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/annotation/BusProperty;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusProperty;->signature()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-lez v3, :cond_1

    invoke-interface {v0}, Lorg/alljoyn/bus/annotation/BusProperty;->signature()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lorg/alljoyn/bus/Signature;->typeSig(Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string/jumbo v1, "set"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/lang/reflect/Method;->getGenericParameterTypes()[Ljava/lang/reflect/Type;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    move-object v1, v0

    goto :goto_0

    :cond_1
    invoke-static {v1, v2}, Lorg/alljoyn/bus/Signature;->typeSig(Ljava/lang/reflect/Type;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v1, v2

    goto :goto_0
.end method


# virtual methods
.method public create(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/Class;)Lorg/alljoyn/bus/Status;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/alljoyn/bus/BusAttachment;",
            "Ljava/lang/Class",
            "<*>;)",
            "Lorg/alljoyn/bus/Status;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/AnnotationBusException;
        }
    .end annotation

    invoke-direct {p0, p2}, Lorg/alljoyn/bus/InterfaceDescription;->getProperties(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-eq v0, v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    invoke-direct {p0, p2}, Lorg/alljoyn/bus/InterfaceDescription;->getMembers(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    const-class v0, Lorg/alljoyn/bus/annotation/Secure;

    invoke-virtual {p2, v0}, Ljava/lang/Class;->getAnnotation(Ljava/lang/Class;)Ljava/lang/annotation/Annotation;

    move-result-object v0

    if-eqz v0, :cond_2

    const/4 v3, 0x1

    :goto_1
    invoke-static {p2}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v2

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->properties:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v4

    iget-object v0, p0, Lorg/alljoyn/bus/InterfaceDescription;->members:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lorg/alljoyn/bus/InterfaceDescription;->create(Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;ZII)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p2}, Lorg/alljoyn/bus/InterfaceDescription;->addProperties(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    invoke-direct {p0, p2}, Lorg/alljoyn/bus/InterfaceDescription;->addMembers(Ljava/lang/Class;)Lorg/alljoyn/bus/Status;

    move-result-object v0

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lorg/alljoyn/bus/InterfaceDescription;->activate()V

    sget-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    goto :goto_1
.end method
