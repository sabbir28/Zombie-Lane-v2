.class public Lcom/flurry/android/AdReportedId$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase",
        "<",
        "Lcom/flurry/android/AdReportedId;",
        ">;",
        "Lcom/flurry/org/apache/avro/data/RecordBuilder",
        "<",
        "Lcom/flurry/android/AdReportedId;",
        ">;"
    }
.end annotation


# instance fields
.field private a:I

.field private b:Ljava/nio/ByteBuffer;


# direct methods
.method synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/flurry/android/AdReportedId$Builder;-><init>(B)V

    return-void
.end method

.method private constructor <init>(B)V
    .locals 1

    sget-object v0, Lcom/flurry/android/AdReportedId;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/AdReportedId;
    .locals 3

    :try_start_0
    new-instance v1, Lcom/flurry/android/AdReportedId;

    invoke-direct {v1}, Lcom/flurry/android/AdReportedId;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x0

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/flurry/android/AdReportedId$Builder;->a:I

    :goto_0
    iput v0, v1, Lcom/flurry/android/AdReportedId;->a:I

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x1

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/AdReportedId$Builder;->b:Ljava/nio/ByteBuffer;

    :goto_1
    iput-object v0, v1, Lcom/flurry/android/AdReportedId;->b:Ljava/nio/ByteBuffer;

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdReportedId$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdReportedId$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->build()Lcom/flurry/android/AdReportedId;

    move-result-object v0

    return-object v0
.end method

.method public clearId()Lcom/flurry/android/AdReportedId$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdReportedId$Builder;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearType()Lcom/flurry/android/AdReportedId$Builder;
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public getId()Ljava/nio/ByteBuffer;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdReportedId$Builder;->b:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getType()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdReportedId$Builder;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public hasId()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasType()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setId(Ljava/nio/ByteBuffer;)Lcom/flurry/android/AdReportedId$Builder;
    .locals 2

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdReportedId$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdReportedId$Builder;->b:Ljava/nio/ByteBuffer;

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public setType(I)Lcom/flurry/android/AdReportedId$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdReportedId$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdReportedId$Builder;->a:I

    invoke-virtual {p0}, Lcom/flurry/android/AdReportedId$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
