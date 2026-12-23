.class public Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
.super Lcom/flurry/org/codehaus/jackson/ObjectCodec;
.source "ObjectReader.java"

# interfaces
.implements Lcom/flurry/org/codehaus/jackson/Versioned;


# static fields
.field private static final JSON_NODE_TYPE:Lcom/flurry/org/codehaus/jackson/type/JavaType;


# instance fields
.field protected final _config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

.field protected final _injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

.field protected final _jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

.field protected final _provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

.field protected final _rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap",
            "<",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer",
            "<",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field protected final _schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

.field protected final _unwrapRoot:Z

.field protected final _valueToUpdate:Ljava/lang/Object;

.field protected final _valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-class v0, Lcom/flurry/org/codehaus/jackson/JsonNode;

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;->constructUnsafe(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;

    move-result-object v0

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->JSON_NODE_TYPE:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ObjectMapper;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)V
    .locals 7

    const/4 v3, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;-><init>(Lcom/flurry/org/codehaus/jackson/map/ObjectMapper;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ObjectMapper;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V
    .locals 2

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/ObjectCodec;-><init>()V

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/ObjectMapper;->_rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/ObjectMapper;->_deserializerProvider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/ObjectMapper;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-eqz p4, :cond_0

    invoke-virtual {p3}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->isArrayType()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Can not update an array value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    iput-object p6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;->UNWRAP_ROOT_VALUE:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapRoot:Z

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ObjectReader;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V
    .locals 2

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/ObjectCodec;-><init>()V

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-eqz p4, :cond_0

    invoke-virtual {p3}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->isArrayType()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Can not update an array value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    iput-object p6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;->UNWRAP_ROOT_VALUE:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;

    invoke-virtual {p2, v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapRoot:Z

    return-void
.end method

.method protected static _initForReading(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonToken;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;,
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v1, Ljava/io/EOFException;

    const-string v2, "No content to map to Object due to end of input"

    invoke-direct {v1, v2}, Ljava/io/EOFException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_0
    return-object v0
.end method


# virtual methods
.method protected _bind(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;,
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    invoke-static {p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_initForReading(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v3, v4, :cond_1

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-nez v4, :cond_0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->getNullValue()Ljava/lang/Object;

    move-result-object v2

    :goto_0
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->clearCurrentToken()V

    return-object v2

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    goto :goto_0

    :cond_1
    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_2

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v3, v4, :cond_3

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    goto :goto_0

    :cond_3
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, p1, v4}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v1

    iget-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapRoot:Z

    if-eqz v4, :cond_4

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, p1, v0, v4, v1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapAndDeserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_4
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-nez v4, :cond_5

    invoke-virtual {v1, p1, v0}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_5
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-virtual {v1, p1, v0, v4}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    goto :goto_0
.end method

.method protected _bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;,
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {p1, v4}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    :try_start_0
    invoke-static {p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_initForReading(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v3, v4, :cond_2

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-nez v4, :cond_1

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->getNullValue()Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v2

    :goto_0
    :try_start_1
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_1
    return-object v2

    :cond_1
    :try_start_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    goto :goto_0

    :cond_2
    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v3, v4, :cond_4

    :cond_3
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    goto :goto_0

    :cond_4
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, p1, v4}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v1

    iget-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapRoot:Z

    if-eqz v4, :cond_5

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, p1, v0, v4, v1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapAndDeserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_5
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-nez v4, :cond_6

    invoke-virtual {v1, p1, v0}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;

    move-result-object v2

    goto :goto_0

    :cond_6
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-virtual {v1, p1, v0, v4}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v4

    :try_start_3
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_1

    :goto_2
    throw v4

    :catch_0
    move-exception v4

    goto :goto_1

    :catch_1
    move-exception v5

    goto :goto_2
.end method

.method protected _bindAndCloseAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;,
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {p1, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    :try_start_1
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    return-object v0

    :catchall_0
    move-exception v0

    :try_start_2
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1

    :goto_1
    throw v0

    :catch_0
    move-exception v1

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_1
.end method

.method protected _bindAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;,
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    invoke-static {p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_initForReading(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->VALUE_NULL:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_0

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_ARRAY:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_0

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-ne v3, v4, :cond_1

    :cond_0
    sget-object v2, Lcom/flurry/org/codehaus/jackson/node/NullNode;->instance:Lcom/flurry/org/codehaus/jackson/node/NullNode;

    :goto_0
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->clearCurrentToken()V

    return-object v2

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, p1, v4}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    sget-object v5, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->JSON_NODE_TYPE:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v1

    iget-boolean v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapRoot:Z

    if-eqz v4, :cond_2

    sget-object v4, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->JSON_NODE_TYPE:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, p1, v0, v4, v1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_unwrapAndDeserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/codehaus/jackson/JsonNode;

    goto :goto_0

    :cond_2
    invoke-virtual {v1, p1, v0}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/codehaus/jackson/JsonNode;

    goto :goto_0
.end method

.method protected _createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;
    .locals 3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/deser/StdDeserializationContext;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    invoke-direct {v0, p2, p1, v1, v2}, Lcom/flurry/org/codehaus/jackson/map/deser/StdDeserializationContext;-><init>(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    return-object v0
.end method

.method protected _findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    if-nez p2, :cond_0

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    const-string v3, "No value type configured for ObjectReader"

    invoke-direct {v2, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    if-eqz v0, :cond_1

    move-object v1, v0

    :goto_0
    return-object v1

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    const/4 v3, 0x0

    invoke-virtual {v2, p1, p2, v3}, Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;->findTypedValueDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/BeanProperty;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v0

    if-nez v0, :cond_2

    new-instance v2, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can not find a deserializer for type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_rootDeserializers:Ljava/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v2, p2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v0

    goto :goto_0
.end method

.method protected _unwrapAndDeserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;)Ljava/lang/Object;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer",
            "<",
            "Ljava/lang/Object;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonParseException;,
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_provider:Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;->getConfig()Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    move-result-object v4

    invoke-virtual {v3, v4, p3}, Lcom/flurry/org/codehaus/jackson/map/DeserializerProvider;->findExpectedRootName(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/io/SerializedString;

    move-result-object v2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->START_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Current token not START_OBJECT (needed to unwrap root name \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'), but "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;->from(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v3

    throw v3

    :cond_0
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->FIELD_NAME:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Current token not FIELD_NAME (to contain expected root name \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'), but "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;->from(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v3

    throw v3

    :cond_1
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/io/SerializedString;->getValue()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Root name \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\' does not match expected (\'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\') for type "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;->from(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v3

    throw v3

    :cond_2
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-nez v3, :cond_3

    invoke-virtual {p4, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;

    move-result-object v1

    :goto_0
    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->nextToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v3

    sget-object v4, Lcom/flurry/org/codehaus/jackson/JsonToken;->END_OBJECT:Lcom/flurry/org/codehaus/jackson/JsonToken;

    if-eq v3, v4, :cond_4

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Current token not END_OBJECT (to match wrapper object with root name \'"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\'), but "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/JsonParser;->getCurrentToken()Lcom/flurry/org/codehaus/jackson/JsonToken;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;->from(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v3

    throw v3

    :cond_3
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-virtual {p4, p1, p2, v3}, Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;->deserialize(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method public createArrayNode()Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->getNodeFactory()Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;->arrayNode()Lcom/flurry/org/codehaus/jackson/node/ArrayNode;

    move-result-object v0

    return-object v0
.end method

.method public createObjectNode()Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->getNodeFactory()Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;

    move-result-object v0

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;->objectNode()Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    move-result-object v0

    return-object v0
.end method

.method public readTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    return-object v0
.end method

.method public readTree(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndCloseAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    return-object v0
.end method

.method public readTree(Ljava/io/Reader;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/Reader;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndCloseAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    return-object v0
.end method

.method public readTree(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndCloseAsTree(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Lcom/flurry/org/codehaus/jackson/JsonNode;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonNode;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->treeAsTokens(Lcom/flurry/org/codehaus/jackson/JsonNode;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bind(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/type/TypeReference;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Lcom/flurry/org/codehaus/jackson/type/TypeReference",
            "<*>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/TypeReference;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Ljava/io/File;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/File;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/File;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Ljava/io/InputStream;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/InputStream;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Ljava/io/Reader;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/Reader;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/Reader;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Ljava/lang/String;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue(Ljava/net/URL;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/net/URL;",
            ")TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/net/URL;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue([B)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([B)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser([B)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValue([BII)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([BII)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser([BII)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_bindAndClose(Lcom/flurry/org/codehaus/jackson/JsonParser;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v2, v4}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    move-object v2, p1

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public readValues(Ljava/io/File;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/File;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/File;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public readValues(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/InputStream;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/InputStream;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public readValues(Ljava/io/Reader;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/io/Reader;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/io/Reader;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public readValues(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/String;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public readValues(Ljava/net/URL;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/net/URL;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser(Ljava/net/URL;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public final readValues([B)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([B)",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    const/4 v0, 0x0

    array-length v1, p1

    invoke-virtual {p0, p1, v0, v1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValues([BII)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    move-result-object v0

    return-object v0
.end method

.method public readValues([BII)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([BII)",
            "Lcom/flurry/org/codehaus/jackson/map/MappingIterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_jsonFactory:Lcom/flurry/org/codehaus/jackson/JsonFactory;

    invoke-virtual {v0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/JsonFactory;->createJsonParser([BII)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    invoke-virtual {v2, v0}, Lcom/flurry/org/codehaus/jackson/JsonParser;->setSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p0, v2, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_createDeserializationContext(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;

    move-result-object v3

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {p0, v4, v5}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_findRootDeserializer(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;

    move-result-object v4

    const/4 v5, 0x1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/MappingIterator;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;ZLjava/lang/Object;)V

    return-object v0
.end method

.method public readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/type/JavaType;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")",
            "Ljava/util/Iterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    move-result-object v0

    return-object v0
.end method

.method public readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;Lcom/flurry/org/codehaus/jackson/type/TypeReference;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Lcom/flurry/org/codehaus/jackson/type/TypeReference",
            "<*>;)",
            "Ljava/util/Iterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/TypeReference;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    move-result-object v0

    return-object v0
.end method

.method public readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/Class;)Ljava/util/Iterator;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonParser;",
            "Ljava/lang/Class",
            "<TT;>;)",
            "Ljava/util/Iterator",
            "<TT;>;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValues(Lcom/flurry/org/codehaus/jackson/JsonParser;)Lcom/flurry/org/codehaus/jackson/map/MappingIterator;

    move-result-object v0

    return-object v0
.end method

.method public treeAsTokens(Lcom/flurry/org/codehaus/jackson/JsonNode;)Lcom/flurry/org/codehaus/jackson/JsonParser;
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/node/TreeTraversingParser;

    invoke-direct {v0, p1, p0}, Lcom/flurry/org/codehaus/jackson/node/TreeTraversingParser;-><init>(Lcom/flurry/org/codehaus/jackson/JsonNode;Lcom/flurry/org/codehaus/jackson/ObjectCodec;)V

    return-object v0
.end method

.method public treeToValue(Lcom/flurry/org/codehaus/jackson/JsonNode;Ljava/lang/Class;)Ljava/lang/Object;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/JsonNode;",
            "Ljava/lang/Class",
            "<TT;>;)TT;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->treeAsTokens(Lcom/flurry/org/codehaus/jackson/JsonNode;)Lcom/flurry/org/codehaus/jackson/JsonParser;

    move-result-object v0

    invoke-virtual {p0, v0, p2}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->readValue(Lcom/flurry/org/codehaus/jackson/JsonParser;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public version()Lcom/flurry/org/codehaus/jackson/Version;
    .locals 1

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/util/VersionUtil;->versionFor(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/Version;

    move-result-object v0

    return-object v0
.end method

.method public withInjectableValues(Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 7

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    if-ne v0, p1, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    move-object v1, p0

    move-object v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;-><init>(Lcom/flurry/org/codehaus/jackson/map/ObjectReader;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    move-object p0, v0

    goto :goto_0
.end method

.method public withNodeFactory(Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 7

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->getNodeFactory()Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;

    move-result-object v0

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->withNodeFactory(Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;)Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    move-result-object v2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;-><init>(Lcom/flurry/org/codehaus/jackson/map/ObjectReader;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    move-object p0, v0

    goto :goto_0
.end method

.method public withSchema(Lcom/flurry/org/codehaus/jackson/FormatSchema;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 7

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    if-ne v0, p1, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    move-object v1, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;-><init>(Lcom/flurry/org/codehaus/jackson/map/ObjectReader;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    move-object p0, v0

    goto :goto_0
.end method

.method public withType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 7

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;-><init>(Lcom/flurry/org/codehaus/jackson/map/ObjectReader;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    move-object p0, v0

    goto :goto_0
.end method

.method public withType(Lcom/flurry/org/codehaus/jackson/type/TypeReference;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/type/TypeReference",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/ObjectReader;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->getTypeFactory()Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    move-result-object v0

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/type/TypeReference;->getType()Ljava/lang/reflect/Type;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->constructType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method public withType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/ObjectReader;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->constructType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method public withType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->getTypeFactory()Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->constructType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->withType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    move-result-object v0

    return-object v0
.end method

.method public withValueToUpdate(Ljava/lang/Object;)Lcom/flurry/org/codehaus/jackson/map/ObjectReader;
    .locals 7

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueToUpdate:Ljava/lang/Object;

    if-ne p1, v0, :cond_0

    :goto_0
    return-object p0

    :cond_0
    if-nez p1, :cond_1

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "cat not update null value"

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->constructType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v3

    :goto_1
    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_config:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;

    iget-object v5, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_schema:Lcom/flurry/org/codehaus/jackson/FormatSchema;

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_injectableValues:Lcom/flurry/org/codehaus/jackson/map/InjectableValues;

    move-object v1, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v6}, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;-><init>(Lcom/flurry/org/codehaus/jackson/map/ObjectReader;Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/FormatSchema;Lcom/flurry/org/codehaus/jackson/map/InjectableValues;)V

    move-object p0, v0

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/ObjectReader;->_valueType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    goto :goto_1
.end method

.method public writeTree(Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/JsonNode;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not implemented for ObjectReader"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public writeValue(Lcom/flurry/org/codehaus/jackson/JsonGenerator;Ljava/lang/Object;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonProcessingException;
        }
    .end annotation

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Not implemented for ObjectReader"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
