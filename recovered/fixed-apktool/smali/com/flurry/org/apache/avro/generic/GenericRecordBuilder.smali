.class public Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
.super Lcom/flurry/org/apache/avro/data/RecordBuilderBase;
.source "GenericRecordBuilder.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/apache/avro/data/RecordBuilderBase",
        "<",
        "Lcom/flurry/org/apache/avro/generic/GenericData$Record;",
        ">;"
    }
.end annotation


# instance fields
.field private final record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/generic/GenericData;->get()Lcom/flurry/org/apache/avro/generic/GenericData;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    new-instance v0, Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-direct {v0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/generic/GenericData$Record;)V
    .locals 5

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v3

    invoke-static {}, Lcom/flurry/org/apache/avro/generic/GenericData;->get()Lcom/flurry/org/apache/avro/generic/GenericData;

    move-result-object v4

    invoke-direct {p0, v3, v4}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    new-instance v3, Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    const/4 v4, 0x1

    invoke-direct {v3, p1, v4}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;-><init>(Lcom/flurry/org/apache/avro/generic/GenericData$Record;Z)V

    iput-object v3, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v3

    invoke-virtual {v3}, Lcom/flurry/org/apache/avro/Schema;->getFields()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v3

    invoke-virtual {p1, v3}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->isValidValue(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->data()Lcom/flurry/org/apache/avro/generic/GenericData;

    move-result-object v3

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v4

    invoke-virtual {v3, v4, v2}, Lcom/flurry/org/apache/avro/generic/GenericData;->deepCopy(Lcom/flurry/org/apache/avro/Schema;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p0, v0, v3}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->set(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    goto :goto_0

    :cond_1
    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;)V
    .locals 3

    invoke-static {}, Lcom/flurry/org/apache/avro/generic/GenericData;->get()Lcom/flurry/org/apache/avro/generic/GenericData;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/data/RecordBuilderBase;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    new-instance v0, Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    iget-object v1, p1, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;-><init>(Lcom/flurry/org/apache/avro/generic/GenericData$Record;Z)V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    return-void
.end method

.method private getWithDefault(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->fieldSetFlags()[Z

    move-result-object v0

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->get(I)Ljava/lang/Object;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_0
.end method

.method private set(Lcom/flurry/org/apache/avro/Schema$Field;ILjava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 2

    invoke-virtual {p0, p1, p3}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {v0, p2, p3}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->put(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, p2

    return-object p0
.end method


# virtual methods
.method public build()Lcom/flurry/org/apache/avro/generic/GenericData$Record;
    .locals 8

    :try_start_0
    new-instance v5, Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v7

    invoke-direct {v5, v7}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;-><init>(Lcom/flurry/org/apache/avro/Schema;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    array-length v4, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v4, :cond_1

    aget-object v2, v0, v3

    :try_start_1
    invoke-direct {p0, v2}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->getWithDefault(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object v6

    if-eqz v6, :cond_0

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v7

    invoke-virtual {v5, v7, v6}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->put(ILjava/lang/Object;)V

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v7, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v7, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v7

    :catch_1
    move-exception v1

    new-instance v7, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v7, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v7

    :cond_1
    return-object v5
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->build()Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    move-result-object v0

    return-object v0
.end method

.method protected clear(I)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, v1}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->put(ILjava/lang/Object;)V

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aput-boolean v1, v0, p1

    return-object p0
.end method

.method public clear(Lcom/flurry/org/apache/avro/Schema$Field;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->clear(I)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    move-result-object v0

    return-object v0
.end method

.method public clear(Ljava/lang/String;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->clear(Lcom/flurry/org/apache/avro/Schema$Field;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    move-result-object v0

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p0, p1, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    invoke-super {p0, p1}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    if-eq v3, v4, :cond_3

    move v1, v2

    goto :goto_0

    :cond_3
    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    if-nez v3, :cond_4

    iget-object v3, v0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_0

    :cond_4
    iget-object v3, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    iget-object v4, v0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {v3, v4}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_0

    move v1, v2

    goto :goto_0
.end method

.method protected get(I)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->get(I)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public get(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->get(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method protected has(I)Z
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->fieldSetFlags()[Z

    move-result-object v0

    aget-boolean v0, v0, p1

    return v0
.end method

.method public has(Lcom/flurry/org/apache/avro/Schema$Field;)Z
    .locals 1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->has(I)Z

    move-result v0

    return v0
.end method

.method public has(Ljava/lang/String;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->has(Lcom/flurry/org/apache/avro/Schema$Field;)Z

    move-result v0

    return v0
.end method

.method public hashCode()I
    .locals 4

    const/16 v0, 0x1f

    invoke-super {p0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;->hashCode()I

    move-result v1

    mul-int/lit8 v3, v1, 0x1f

    iget-object v2, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    if-nez v2, :cond_0

    const/4 v2, 0x0

    :goto_0
    add-int v1, v3, v2

    return v1

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->record:Lcom/flurry/org/apache/avro/generic/GenericData$Record;

    invoke-virtual {v2}, Lcom/flurry/org/apache/avro/generic/GenericData$Record;->hashCode()I

    move-result v2

    goto :goto_0
.end method

.method protected set(ILjava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, p1

    invoke-direct {p0, v0, p1, p2}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->set(Lcom/flurry/org/apache/avro/Schema$Field;ILjava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    move-result-object v0

    return-object v0
.end method

.method public set(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 1

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/Schema$Field;->pos()I

    move-result v0

    invoke-direct {p0, p1, v0, p2}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->set(Lcom/flurry/org/apache/avro/Schema$Field;ILjava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    move-result-object v0

    return-object v0
.end method

.method public set(Ljava/lang/String;Ljava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/apache/avro/Schema;->getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;->set(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)Lcom/flurry/org/apache/avro/generic/GenericRecordBuilder;

    move-result-object v0

    return-object v0
.end method
