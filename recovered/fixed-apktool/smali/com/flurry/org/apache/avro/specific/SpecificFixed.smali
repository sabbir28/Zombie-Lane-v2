.class public abstract Lcom/flurry/org/apache/avro/specific/SpecificFixed;
.super Lcom/flurry/org/apache/avro/generic/GenericData$Fixed;
.source "SpecificFixed.java"


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/generic/GenericData$Fixed;-><init>()V

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/specific/SpecificData;->getSchema(Ljava/lang/reflect/Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificFixed;->setSchema(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method

.method public constructor <init>([B)V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/specific/SpecificFixed;-><init>()V

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/specific/SpecificFixed;->bytes([B)V

    return-void
.end method
