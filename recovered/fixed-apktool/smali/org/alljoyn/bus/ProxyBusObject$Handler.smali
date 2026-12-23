.class Lorg/alljoyn/bus/ProxyBusObject$Handler;
.super Ljava/lang/Object;
.source "ProxyBusObject.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/ProxyBusObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Handler"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;
    }
.end annotation


# instance fields
.field private invocationCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Ljava/util/List",
            "<",
            "Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic this$0:Lorg/alljoyn/bus/ProxyBusObject;


# direct methods
.method public constructor <init>(Lorg/alljoyn/bus/ProxyBusObject;)V
    .locals 1

    iput-object p1, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->invocationCache:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/BusException;
        }
    .end annotation

    const/4 v2, 0x0

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->invocationCache:Ljava/util/Map;

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    if-eqz v0, :cond_3

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_1

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;

    move-object v9, v0

    :goto_0
    const/4 v6, 0x0

    iget-boolean v0, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->isMethod:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    iget-object v1, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-static {v1}, Lorg/alljoyn/bus/ProxyBusObject;->access$000(Lorg/alljoyn/bus/ProxyBusObject;)Lorg/alljoyn/bus/BusAttachment;

    move-result-object v1

    iget-object v2, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->interfaceName:Ljava/lang/String;

    iget-object v3, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->methodName:Ljava/lang/String;

    iget-object v4, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->inputSig:Ljava/lang/String;

    iget-object v5, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->genericReturnType:Ljava/lang/reflect/Type;

    iget-object v6, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-static {v6}, Lorg/alljoyn/bus/ProxyBusObject;->access$100(Lorg/alljoyn/bus/ProxyBusObject;)I

    move-result v7

    iget-object v6, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-static {v6}, Lorg/alljoyn/bus/ProxyBusObject;->access$200(Lorg/alljoyn/bus/ProxyBusObject;)I

    move-result v8

    move-object v6, p3

    invoke-static/range {v0 .. v8}, Lorg/alljoyn/bus/ProxyBusObject;->access$300(Lorg/alljoyn/bus/ProxyBusObject;Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/reflect/Type;[Ljava/lang/Object;II)Ljava/lang/Object;

    move-result-object v0

    :goto_1
    const/4 v1, 0x0

    iget-object v2, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->returnType:Ljava/lang/Class;

    if-nez v0, :cond_a

    invoke-virtual {v2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v1

    if-eqz v1, :cond_9

    sget-object v1, Ljava/lang/Void;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-nez v1, :cond_9

    const/4 v1, 0x1

    :cond_0
    :goto_2
    if-eqz v1, :cond_12

    new-instance v0, Lorg/alljoyn/bus/MarshalBusException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "cannot marshal \'"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v3, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->outSig:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "\' into "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/alljoyn/bus/MarshalBusException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;

    iget-object v4, v1, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->method:Ljava/lang/reflect/Method;

    invoke-virtual {p2, v4}, Ljava/lang/reflect/Method;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    :goto_3
    if-nez v1, :cond_14

    new-instance v1, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;

    invoke-direct {v1, p0, p2}, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;-><init>(Lorg/alljoyn/bus/ProxyBusObject$Handler;Ljava/lang/reflect/Method;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v9, v1

    goto/16 :goto_0

    :cond_3
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v6

    array-length v7, v6

    const/4 v0, 0x0

    move v11, v0

    move-object v0, v2

    move v2, v11

    :goto_4
    if-ge v2, v7, :cond_5

    aget-object v1, v6, v2

    invoke-virtual {v1}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v8

    array-length v9, v8

    const/4 v1, 0x0

    move v3, v1

    move-object v1, v0

    :goto_5
    if-ge v3, v9, :cond_4

    aget-object v10, v8, v3

    invoke-virtual {v10}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    new-instance v0, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;

    invoke-direct {v0, p0, v10}, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;-><init>(Lorg/alljoyn/bus/ProxyBusObject$Handler;Ljava/lang/reflect/Method;)V

    invoke-interface {v5, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v10, v0, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->method:Ljava/lang/reflect/Method;

    invoke-virtual {p2, v10}, Ljava/lang/reflect/Method;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_13

    :goto_6
    add-int/lit8 v1, v3, 0x1

    move v3, v1

    move-object v1, v0

    goto :goto_5

    :cond_4
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move-object v0, v1

    goto :goto_4

    :cond_5
    if-nez v0, :cond_6

    new-instance v0, Lorg/alljoyn/bus/BusException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "No such method: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/alljoyn/bus/BusException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    iget-object v1, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->invocationCache:Ljava/util/Map;

    invoke-interface {v1, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v9, v0

    goto/16 :goto_0

    :cond_7
    iget-boolean v0, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->isGet:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    iget-object v1, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-static {v1}, Lorg/alljoyn/bus/ProxyBusObject;->access$000(Lorg/alljoyn/bus/ProxyBusObject;)Lorg/alljoyn/bus/BusAttachment;

    move-result-object v1

    iget-object v2, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->interfaceName:Ljava/lang/String;

    iget-object v3, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->methodName:Ljava/lang/String;

    invoke-static {v0, v1, v2, v3}, Lorg/alljoyn/bus/ProxyBusObject;->access$400(Lorg/alljoyn/bus/ProxyBusObject;Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;Ljava/lang/String;)Lorg/alljoyn/bus/Variant;

    move-result-object v0

    iget-object v1, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->genericReturnType:Ljava/lang/reflect/Type;

    invoke-virtual {v0, v1}, Lorg/alljoyn/bus/Variant;->getObject(Ljava/lang/reflect/Type;)Ljava/lang/Object;

    move-result-object v0

    goto/16 :goto_1

    :cond_8
    iget-object v0, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    iget-object v1, p0, Lorg/alljoyn/bus/ProxyBusObject$Handler;->this$0:Lorg/alljoyn/bus/ProxyBusObject;

    invoke-static {v1}, Lorg/alljoyn/bus/ProxyBusObject;->access$000(Lorg/alljoyn/bus/ProxyBusObject;)Lorg/alljoyn/bus/BusAttachment;

    move-result-object v1

    iget-object v2, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->interfaceName:Ljava/lang/String;

    iget-object v3, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->methodName:Ljava/lang/String;

    iget-object v4, v9, Lorg/alljoyn/bus/ProxyBusObject$Handler$Invocation;->outSig:Ljava/lang/String;

    const/4 v5, 0x0

    aget-object v5, p3, v5

    invoke-static/range {v0 .. v5}, Lorg/alljoyn/bus/ProxyBusObject;->access$500(Lorg/alljoyn/bus/ProxyBusObject;Lorg/alljoyn/bus/BusAttachment;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Object;)V

    move-object v0, v6

    goto/16 :goto_1

    :cond_9
    const/4 v1, 0x0

    goto/16 :goto_2

    :cond_a
    invoke-virtual {v2}, Ljava/lang/Class;->isPrimitive()Z

    move-result v3

    if-eqz v3, :cond_11

    sget-object v3, Ljava/lang/Byte;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_b

    instance-of v3, v0, Ljava/lang/Byte;

    if-eqz v3, :cond_10

    :cond_b
    sget-object v3, Ljava/lang/Short;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_c

    instance-of v3, v0, Ljava/lang/Short;

    if-eqz v3, :cond_10

    :cond_c
    sget-object v3, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_d

    instance-of v3, v0, Ljava/lang/Integer;

    if-eqz v3, :cond_10

    :cond_d
    sget-object v3, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_e

    instance-of v3, v0, Ljava/lang/Long;

    if-eqz v3, :cond_10

    :cond_e
    sget-object v3, Ljava/lang/Double;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_f

    instance-of v3, v0, Ljava/lang/Double;

    if-eqz v3, :cond_10

    :cond_f
    sget-object v3, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-eqz v3, :cond_0

    instance-of v3, v0, Ljava/lang/Boolean;

    if-nez v3, :cond_0

    :cond_10
    const/4 v1, 0x1

    goto/16 :goto_2

    :cond_11
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v3

    if-nez v3, :cond_0

    const/4 v1, 0x1

    goto/16 :goto_2

    :cond_12
    return-object v0

    :cond_13
    move-object v0, v1

    goto/16 :goto_6

    :cond_14
    move-object v9, v1

    goto/16 :goto_0

    :cond_15
    move-object v1, v2

    goto/16 :goto_3
.end method
