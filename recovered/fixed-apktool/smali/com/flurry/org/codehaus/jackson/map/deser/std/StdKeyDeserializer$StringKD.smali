.class final Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;
.super Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer;
.source "StdKeyDeserializer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "StringKD"
.end annotation


# static fields
.field private static final sObject:Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

.field private static final sString:Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    const-class v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;->sString:Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    const-class v1, Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;->sObject:Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    return-void
.end method

.method private constructor <init>(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer;-><init>(Ljava/lang/Class;)V

    return-void
.end method

.method public static forType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;"
        }
    .end annotation

    const-class v0, Ljava/lang/String;

    if-ne p0, v0, :cond_0

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;->sString:Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    :goto_0
    return-object v0

    :cond_0
    const-class v0, Ljava/lang/Object;

    if-ne p0, v0, :cond_1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;->sObject:Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    goto :goto_0

    :cond_1
    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;

    invoke-direct {v0, p0}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;-><init>(Ljava/lang/Class;)V

    goto :goto_0
.end method


# virtual methods
.method public bridge synthetic _parse(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$StringKD;->_parse(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public _parse(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    return-object p1
.end method
