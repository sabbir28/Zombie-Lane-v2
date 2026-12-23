.class Lorg/alljoyn/bus/SignalEmitter$Emitter;
.super Ljava/lang/Object;
.source "SignalEmitter.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/SignalEmitter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Emitter"
.end annotation


# instance fields
.field final synthetic this$0:Lorg/alljoyn/bus/SignalEmitter;


# direct methods
.method private constructor <init>(Lorg/alljoyn/bus/SignalEmitter;)V
    .locals 0

    iput-object p1, p0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lorg/alljoyn/bus/SignalEmitter;Lorg/alljoyn/bus/SignalEmitter$1;)V
    .locals 0

    invoke-direct {p0, p1}, Lorg/alljoyn/bus/SignalEmitter$Emitter;-><init>(Lorg/alljoyn/bus/SignalEmitter;)V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/BusException;
        }
    .end annotation

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getInterfaces()[Ljava/lang/Class;

    move-result-object v13

    array-length v14, v13

    const/4 v1, 0x0

    move v12, v1

    :goto_0
    if-ge v12, v14, :cond_2

    aget-object v15, v13, v12

    invoke-virtual {v15}, Ljava/lang/Class;->getMethods()[Ljava/lang/reflect/Method;

    move-result-object v16

    move-object/from16 v0, v16

    array-length v0, v0

    move/from16 v17, v0

    const/4 v1, 0x0

    move v11, v1

    :goto_1
    move/from16 v0, v17

    if-ge v11, v0, :cond_1

    aget-object v7, v16, v11

    invoke-virtual/range {p2 .. p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object/from16 v0, p0

    iget-object v1, v0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    move-object/from16 v0, p0

    iget-object v2, v0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    invoke-static {v2}, Lorg/alljoyn/bus/SignalEmitter;->access$100(Lorg/alljoyn/bus/SignalEmitter;)Lorg/alljoyn/bus/BusObject;

    move-result-object v2

    move-object/from16 v0, p0

    iget-object v3, v0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    invoke-static {v3}, Lorg/alljoyn/bus/SignalEmitter;->access$200(Lorg/alljoyn/bus/SignalEmitter;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v0, p0

    iget-object v4, v0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    invoke-static {v4}, Lorg/alljoyn/bus/SignalEmitter;->access$300(Lorg/alljoyn/bus/SignalEmitter;)I

    move-result v4

    invoke-static {v15}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/Class;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v7}, Lorg/alljoyn/bus/InterfaceDescription;->getName(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v7}, Lorg/alljoyn/bus/InterfaceDescription;->getInputSig(Ljava/lang/reflect/Method;)Ljava/lang/String;

    move-result-object v7

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    invoke-static {v8}, Lorg/alljoyn/bus/SignalEmitter;->access$400(Lorg/alljoyn/bus/SignalEmitter;)I

    move-result v9

    move-object/from16 v0, p0

    iget-object v8, v0, Lorg/alljoyn/bus/SignalEmitter$Emitter;->this$0:Lorg/alljoyn/bus/SignalEmitter;

    invoke-static {v8}, Lorg/alljoyn/bus/SignalEmitter;->access$500(Lorg/alljoyn/bus/SignalEmitter;)I

    move-result v10

    move-object/from16 v8, p3

    invoke-static/range {v1 .. v10}, Lorg/alljoyn/bus/SignalEmitter;->access$600(Lorg/alljoyn/bus/SignalEmitter;Lorg/alljoyn/bus/BusObject;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;II)V

    :cond_0
    add-int/lit8 v1, v11, 0x1

    move v11, v1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v12, 0x1

    move v12, v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    return-object v1
.end method
