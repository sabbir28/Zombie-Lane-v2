.class Lcom/flurry/org/apache/avro/Schema$RecordSchema;
.super Lcom/flurry/org/apache/avro/Schema$NamedSchema;
.source "Schema.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/Schema;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RecordSchema"
.end annotation


# instance fields
.field private fieldMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/flurry/org/apache/avro/Schema$Field;",
            ">;"
        }
    .end annotation
.end field

.field private fields:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/flurry/org/apache/avro/Schema$Field;",
            ">;"
        }
    .end annotation
.end field

.field private final isError:Z


# direct methods
.method public constructor <init>(Lcom/flurry/org/apache/avro/Schema$Name;Ljava/lang/String;Z)V
    .locals 1

    sget-object v0, Lcom/flurry/org/apache/avro/Schema$Type;->RECORD:Lcom/flurry/org/apache/avro/Schema$Type;

    invoke-direct {p0, v0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$NamedSchema;-><init>(Lcom/flurry/org/apache/avro/Schema$Type;Lcom/flurry/org/apache/avro/Schema$Name;Ljava/lang/String;)V

    iput-boolean p3, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->isError:Z

    return-void
.end method


# virtual methods
.method computeHash()I
    .locals 4

    invoke-static {}, Lcom/flurry/org/apache/avro/Schema;->access$1000()Ljava/lang/ThreadLocal;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    invoke-interface {v1, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    return v2

    :cond_1
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    :try_start_0
    invoke-interface {v1, p0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-super {p0}, Lcom/flurry/org/apache/avro/Schema$NamedSchema;->computeHash()I

    move-result v2

    iget-object v3, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->hashCode()I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v3

    add-int/2addr v2, v3

    if-eqz v0, :cond_0

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    goto :goto_0

    :catchall_0
    move-exception v2

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    :cond_2
    throw v2
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 8

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-ne p1, p0, :cond_1

    :cond_0
    :goto_0
    return v4

    :cond_1
    instance-of v6, p1, Lcom/flurry/org/apache/avro/Schema$RecordSchema;

    if-nez v6, :cond_2

    move v4, v5

    goto :goto_0

    :cond_2
    move-object v3, p1

    check-cast v3, Lcom/flurry/org/apache/avro/Schema$RecordSchema;

    invoke-virtual {p0, v3}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->equalCachedHash(Lcom/flurry/org/apache/avro/Schema;)Z

    move-result v6

    if-nez v6, :cond_3

    move v4, v5

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v3}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->equalNames(Lcom/flurry/org/apache/avro/Schema$NamedSchema;)Z

    move-result v6

    if-nez v6, :cond_4

    move v4, v5

    goto :goto_0

    :cond_4
    iget-object v6, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->props:Lcom/flurry/org/apache/avro/Schema$Props;

    iget-object v7, v3, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->props:Lcom/flurry/org/apache/avro/Schema$Props;

    invoke-virtual {v6, v7}, Lcom/flurry/org/apache/avro/Schema$Props;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_5

    move v4, v5

    goto :goto_0

    :cond_5
    invoke-static {}, Lcom/flurry/org/apache/avro/Schema;->access$800()Ljava/lang/ThreadLocal;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Set;

    new-instance v1, Lcom/flurry/org/apache/avro/Schema$SeenPair;

    const/4 v5, 0x0

    invoke-direct {v1, p0, p1, v5}, Lcom/flurry/org/apache/avro/Schema$SeenPair;-><init>(Ljava/lang/Object;Ljava/lang/Object;Lcom/flurry/org/apache/avro/Schema$1;)V

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    :try_start_0
    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v4, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    check-cast p1, Lcom/flurry/org/apache/avro/Schema$RecordSchema;

    iget-object v5, p1, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    invoke-interface {v4, v5}, Ljava/util/List;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v4

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    goto :goto_0

    :catchall_0
    move-exception v4

    if-eqz v0, :cond_6

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    :cond_6
    throw v4
.end method

.method fieldsToJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartArray()V

    iget-object v4, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartObject()V

    const-string v4, "name"

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v4, v5}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    const-string/jumbo v4, "type"

    invoke-virtual {p2, v4}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->schema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Lcom/flurry/org/apache/avro/Schema;->toJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->doc()Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_0

    const-string v4, "doc"

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->doc()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v4, v5}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v4

    if-eqz v4, :cond_1

    const-string v4, "default"

    invoke-virtual {p2, v4}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->defaultValue()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v4

    invoke-virtual {p2, v4}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeTree(Lcom/flurry/org/codehaus/jackson/JsonNode;)V

    :cond_1
    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v4

    sget-object v5, Lcom/flurry/org/apache/avro/Schema$Field$Order;->ASCENDING:Lcom/flurry/org/apache/avro/Schema$Field$Order;

    if-eq v4, v5, :cond_2

    const-string v4, "order"

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->order()Lcom/flurry/org/apache/avro/Schema$Field$Order;

    move-result-object v5

    invoke-static {v5}, Lcom/flurry/org/apache/avro/Schema$Field$Order;->access$1200(Lcom/flurry/org/apache/avro/Schema$Field$Order;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v4, v5}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1300(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/util/Set;

    move-result-object v4

    if-eqz v4, :cond_4

    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1300(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    if-eqz v4, :cond_4

    const-string v4, "aliases"

    invoke-virtual {p2, v4}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartArray()V

    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1300(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeString(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndArray()V

    :cond_4
    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema$Field;->access$1400(Lcom/flurry/org/apache/avro/Schema$Field;)Lcom/flurry/org/apache/avro/Schema$Props;

    move-result-object v4

    invoke-virtual {v4, p2}, Lcom/flurry/org/apache/avro/Schema$Props;->write(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndObject()V

    goto/16 :goto_0

    :cond_5
    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndArray()V

    return-void
.end method

.method public getField(Ljava/lang/String;)Lcom/flurry/org/apache/avro/Schema$Field;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Schema fields not set yet"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    return-object v0
.end method

.method public getFields()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/org/apache/avro/Schema$Field;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v1, "Schema fields not set yet"

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    return-object v0
.end method

.method public isError()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->isError:Z

    return v0
.end method

.method public setFields(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/org/apache/avro/Schema$Field;",
            ">;)V"
        }
    .end annotation

    iget-object v5, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    if-eqz v5, :cond_0

    new-instance v5, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    const-string v6, "Fields are already set"

    invoke-direct {v5, v6}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v5

    :cond_0
    const/4 v2, 0x0

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    iput-object v5, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    new-instance v1, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;

    invoke-direct {v1}, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Field;

    invoke-static {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->access$700(Lcom/flurry/org/apache/avro/Schema$Field;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_1

    new-instance v5, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Field already used: "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/String;)V

    throw v5

    :cond_1
    add-int/lit8 v3, v2, 0x1

    invoke-static {v0, v2}, Lcom/flurry/org/apache/avro/Schema$Field;->access$702(Lcom/flurry/org/apache/avro/Schema$Field;I)I

    iget-object v5, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldMap:Ljava/util/Map;

    invoke-virtual {v0}, Lcom/flurry/org/apache/avro/Schema$Field;->name()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v5, v6, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v1, v0}, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;->add(Ljava/lang/Object;)Z

    move v2, v3

    goto :goto_0

    :cond_2
    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/Schema$LockableArrayList;->lock()Ljava/util/List;

    move-result-object v5

    iput-object v5, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fields:Ljava/util/List;

    const/high16 v5, -0x80000000

    iput v5, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->hashCode:I

    return-void
.end method

.method toJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->writeNameRef(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {p1}, Lcom/flurry/org/apache/avro/Schema$Names;->access$1100(Lcom/flurry/org/apache/avro/Schema$Names;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStartObject()V

    const-string/jumbo v2, "type"

    iget-boolean v1, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->isError:Z

    if-eqz v1, :cond_2

    const-string v1, "error"

    :goto_1
    invoke-virtual {p2, v2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->writeName(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->name:Lcom/flurry/org/apache/avro/Schema$Name;

    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema$Name;->access$600(Lcom/flurry/org/apache/avro/Schema$Name;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/flurry/org/apache/avro/Schema$Names;->access$1102(Lcom/flurry/org/apache/avro/Schema$Names;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->getDoc()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "doc"

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->getDoc()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeStringField(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v1, "fields"

    invoke-virtual {p2, v1}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeFieldName(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->fieldsToJson(Lcom/flurry/org/apache/avro/Schema$Names;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    iget-object v1, p0, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->props:Lcom/flurry/org/apache/avro/Schema$Props;

    invoke-virtual {v1, p2}, Lcom/flurry/org/apache/avro/Schema$Props;->write(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {p0, p2}, Lcom/flurry/org/apache/avro/Schema$RecordSchema;->aliasesToJson(Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/JsonGenerator;->writeEndObject()V

    invoke-static {p1, v0}, Lcom/flurry/org/apache/avro/Schema$Names;->access$1102(Lcom/flurry/org/apache/avro/Schema$Names;Ljava/lang/String;)Ljava/lang/String;

    goto :goto_0

    :cond_2
    const-string v1, "record"

    goto :goto_1
.end method
