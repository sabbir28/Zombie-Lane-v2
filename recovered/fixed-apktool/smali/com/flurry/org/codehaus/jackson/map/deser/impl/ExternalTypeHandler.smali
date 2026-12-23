.class public Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;
.super Ljava/lang/Object;
.source "ExternalTypeHandler.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;,
        Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$Builder;
    }
.end annotation


# instance fields
.field private final _nameToPropertyIndex:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final _properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

.field private final _tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

.field private final _typeIds:[Ljava/lang/String;


# direct methods
.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v1, p1, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    iget-object v1, p1, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_nameToPropertyIndex:Ljava/util/HashMap;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_nameToPropertyIndex:Ljava/util/HashMap;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    array-length v0, v1

    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    new-array v1, v0, [Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    iput-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    return-void
.end method

.method protected constructor <init>([Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;Ljava/util/HashMap;[Ljava/lang/String;[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;",
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;[",
            "Ljava/lang/String;",
            "[",
            "Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_nameToPropertyIndex:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    return-void
.end method


# virtual methods
.method protected final _deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;I)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;-><init>(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->writeStartArray()V

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    aget-object v2, v2, p4

    invoke-virtual {v0, v2}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->writeString(Ljava/lang/String;)V

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    aget-object v2, v2, p4

    invoke-virtual {v2, p1}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->asParser(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->copyCurrentStructure(Lcom/flurry/org/codehaus/jackson/JsonParser;)V

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->writeEndArray()V

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->asParser(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    aget-object v2, v2, p4

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;->getProperty()Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;

    move-result-object v2

    invoke-virtual {v2, v1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;->deserializeAndSet(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;)V

    return-void
.end method

.method public complete(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    const/4 v0, 0x0

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    array-length v1, v3

    :goto_0
    if-ge v0, v1, :cond_3

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    aget-object v3, v3, v0

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    aget-object v3, v3, v0

    if-nez v3, :cond_0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing external type id property \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;->getTypePropertyName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;->mappingException(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v3

    throw v3

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    aget-object v3, v3, v0

    if-nez v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    aget-object v3, v3, v0

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;->getProperty()Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Missing property \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/map/deser/SettableBeanProperty;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' for external type id \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;->getTypePropertyName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;->mappingException(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v3

    throw v3

    :cond_2
    invoke-virtual {p0, p1, p2, p3, v0}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;I)V

    goto :goto_1

    :cond_3
    return-object p3
.end method

.method public handleToken(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    const/4 v8, 0x0

    const/4 v5, 0x1

    const/4 v1, 0x0

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_nameToPropertyIndex:Ljava/util/HashMap;

    invoke-virtual {v6, p3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    :goto_0
    return v1

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v2

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_properties:[Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;

    aget-object v3, v6, v2

    invoke-virtual {v3, p3}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler$ExtTypedProperty;->hasTypePropertyName(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getText()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->skipChildren()Lcom/flurry/org/codehaus/jackson/JsonParser;

    if-eqz p4, :cond_1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    aget-object v6, v6, v2

    if-eqz v6, :cond_1

    move v1, v5

    :cond_1
    :goto_1
    if-eqz v1, :cond_2

    invoke-virtual {p0, p1, p2, p4, v2}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;I)V

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    aput-object v8, v6, v2

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    aput-object v8, v6, v2

    :cond_2
    move v1, v5

    goto :goto_0

    :cond_3
    new-instance v4, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCodec()Lcom/flurry/org/codehaus/jackson/ObjectCodec;

    move-result-object v6

    invoke-direct {v4, v6}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;-><init>(Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V

    invoke-virtual {v4, p1}, Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;->copyCurrentStructure(Lcom/flurry/org/codehaus/jackson/JsonParser;)V

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_tokens:[Lcom/flurry/org/codehaus/jackson/util/TokenBuffer;

    aput-object v4, v6, v2

    if-eqz p4, :cond_4

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;->_typeIds:[Ljava/lang/String;

    aget-object v6, v6, v2

    if-eqz v6, :cond_4

    move v1, v5

    :cond_4
    goto :goto_1
.end method

.method public start()Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;

    invoke-direct {v0, p0}, Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;-><init>(Lcom/flurry/org/codehaus/jackson/map/deser/impl/ExternalTypeHandler;)V

    return-object v0
.end method
