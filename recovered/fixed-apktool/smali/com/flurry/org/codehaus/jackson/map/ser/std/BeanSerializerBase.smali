.class public abstract Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;
.super Lcom/flurry/org/codehaus/jackson/map/ser/std/SerializerBase;
.source "BeanSerializerBase.java"

# interfaces
.implements Lcom/flurry/org/codehaus/jackson/map/ResolvableSerializer;
.implements Lcom/flurry/org/codehaus/jackson/schema/SchemaAware;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/codehaus/jackson/map/ser/std/SerializerBase",
        "<",
        "Ljava/lang/Object;",
        ">;",
        "Lcom/flurry/org/codehaus/jackson/map/ResolvableSerializer;",
        "Lcom/flurry/org/codehaus/jackson/schema/SchemaAware;"
    }
.end annotation


# static fields
.field protected static final NO_PROPS:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;


# instance fields
.field protected final _anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

.field protected final _filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

.field protected final _propertyFilterId:Ljava/lang/Object;

.field protected final _props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->NO_PROPS:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;)V
    .locals 6

    iget-object v1, p1, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_handledType:Ljava/lang/Class;

    iget-object v2, p1, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    iget-object v3, p1, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    iget-object v4, p1, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    iget-object v5, p1, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_propertyFilterId:Ljava/lang/Object;

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;-><init>(Ljava/lang/Class;[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;Ljava/lang/Object;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ser/std/SerializerBase;-><init>(Lcom/flurry/org/codehaus/jackson/type/JavaType;)V

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_propertyFilterId:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Class;[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;[",
            "Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;",
            "[",
            "Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;",
            "Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;",
            "Ljava/lang/Object;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/ser/std/SerializerBase;-><init>(Ljava/lang/Class;)V

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    iput-object p5, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_propertyFilterId:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method protected findFilter(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyFilter;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_propertyFilterId:Ljava/lang/Object;

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->getFilterProvider()Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    move-result-object v2

    if-nez v2, :cond_0

    new-instance v3, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Can not resolve BeanPropertyFilter with id \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\'; no FilterProvider configured"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_0
    invoke-virtual {v2, v1}, Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;->findFilter(Ljava/lang/Object;)Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyFilter;

    move-result-object v0

    return-object v0
.end method

.method public getSchema(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    const-string v9, "object"

    const/4 v10, 0x1

    invoke-virtual {p0, v9, v10}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->createSchemaNode(Ljava/lang/String;Z)Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    move-result-object v2

    invoke-virtual {v2}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->objectNode()Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    move-result-object v5

    const/4 v1, 0x0

    :goto_0
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    array-length v9, v9

    if-ge v1, v9, :cond_4

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    aget-object v3, v9, v1

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getSerializationType()Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v4

    if-nez v4, :cond_2

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getGenericPropertyType()Ljava/lang/reflect/Type;

    move-result-object v0

    :goto_1
    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getSerializer()Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    move-result-object v7

    if-nez v7, :cond_1

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getRawSerializationType()Ljava/lang/Class;

    move-result-object v8

    if-nez v8, :cond_0

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getPropertyType()Ljava/lang/Class;

    move-result-object v8

    :cond_0
    invoke-virtual {p1, v8, v3}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->findValueSerializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/BeanProperty;)Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    move-result-object v7

    :cond_1
    instance-of v9, v7, Lcom/flurry/org/codehaus/jackson/schema/SchemaAware;

    if-eqz v9, :cond_3

    check-cast v7, Lcom/flurry/org/codehaus/jackson/schema/SchemaAware;

    invoke-interface {v7, p1, v0}, Lcom/flurry/org/codehaus/jackson/schema/SchemaAware;->getSchema(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v6

    :goto_2
    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5, v9, v6}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->put(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/JsonNode;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v0

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->getDefaultSchemaNode()Lcom/flurry/org/codehaus/jackson/JsonNode;

    move-result-object v6

    goto :goto_2

    :cond_4
    const-string v9, "properties"

    invoke-virtual {v2, v9, v5}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->put(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/JsonNode;)Lcom/flurry/org/codehaus/jackson/JsonNode;

    return-object v2
.end method

.method public resolve(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    if-nez v9, :cond_1

    const/4 v0, 0x0

    :goto_0
    const/4 v1, 0x0

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    array-length v2, v9

    :goto_1
    if-ge v1, v2, :cond_6

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    aget-object v3, v9, v1

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->hasSerializer()Z

    move-result v9

    if-eqz v9, :cond_2

    :cond_0
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    array-length v0, v9

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getSerializationType()Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v6

    if-nez v6, :cond_4

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getGenericPropertyType()Ljava/lang/reflect/Type;

    move-result-object v9

    invoke-virtual {p1, v9}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->constructType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v6

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->isFinal()Z

    move-result v9

    if-nez v9, :cond_4

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->isContainerType()Z

    move-result v9

    if-nez v9, :cond_3

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->containedTypeCount()I

    move-result v9

    if-lez v9, :cond_0

    :cond_3
    invoke-virtual {v3, v6}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->setNonTrivialBaseType(Lcom/flurry/org/codehaus/jackson/type/JavaType;)V

    goto :goto_2

    :cond_4
    invoke-virtual {p1, v6, v3}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->findValueSerializer(Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/BeanProperty;)Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    move-result-object v4

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->isContainerType()Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v6}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getContentType()Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v9

    invoke-virtual {v9}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getTypeHandler()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/flurry/org/codehaus/jackson/map/TypeSerializer;

    if-eqz v7, :cond_5

    instance-of v9, v4, Lcom/flurry/org/codehaus/jackson/map/ser/std/ContainerSerializerBase;

    if-eqz v9, :cond_5

    check-cast v4, Lcom/flurry/org/codehaus/jackson/map/ser/std/ContainerSerializerBase;

    invoke-virtual {v4, v7}, Lcom/flurry/org/codehaus/jackson/map/ser/std/ContainerSerializerBase;->withValueTypeSerializer(Lcom/flurry/org/codehaus/jackson/map/TypeSerializer;)Lcom/flurry/org/codehaus/jackson/map/ser/std/ContainerSerializerBase;

    move-result-object v5

    move-object v4, v5

    :cond_5
    invoke-virtual {v3, v4}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->withSerializer(Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    move-result-object v3

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    aput-object v3, v9, v1

    if-ge v1, v0, :cond_0

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    aget-object v8, v9, v1

    if-eqz v8, :cond_0

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    invoke-virtual {v8, v4}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->withSerializer(Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    move-result-object v10

    aput-object v10, v9, v1

    goto :goto_2

    :cond_6
    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    if-eqz v9, :cond_7

    iget-object v9, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    invoke-virtual {v9, p1}, Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;->resolve(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V

    :cond_7
    return-void
.end method

.method public abstract serialize(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation
.end method

.method protected serializeFields(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    if-eqz v7, :cond_1

    invoke-virtual {p3}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->getSerializationView()Ljava/lang/Class;

    move-result-object v7

    if-eqz v7, :cond_1

    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    :goto_0
    const/4 v1, 0x0

    :try_start_0
    array-length v2, v6

    :goto_1
    if-ge v1, v2, :cond_2

    aget-object v5, v6, v1

    if-eqz v5, :cond_0

    invoke-virtual {v5, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->serializeAsField(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/StackOverflowError; {:try_start_0 .. :try_end_0} :catch_1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    iget-object v6, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    goto :goto_0

    :cond_2
    :try_start_1
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    if-eqz v7, :cond_3

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    invoke-virtual {v7, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;->getAndSerialize(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/StackOverflowError; {:try_start_1 .. :try_end_1} :catch_1

    :cond_3
    :goto_2
    return-void

    :catch_0
    move-exception v0

    array-length v7, v6

    if-ne v1, v7, :cond_4

    const-string v4, "[anySetter]"

    :goto_3
    invoke-virtual {p0, p3, v0, p1, v4}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->wrapAndThrow(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Ljava/lang/Throwable;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    aget-object v7, v6, v1

    invoke-virtual {v7}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getName()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :catch_1
    move-exception v0

    new-instance v3, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    const-string v7, "Infinite recursion (StackOverflowError)"

    invoke-direct {v3, v7}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;-><init>(Ljava/lang/String;)V

    array-length v7, v6

    if-ne v1, v7, :cond_5

    const-string v4, "[anySetter]"

    :goto_4
    new-instance v7, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException$Reference;

    invoke-direct {v7, p1, v4}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException$Reference;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3, v7}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;->prependPath(Lcom/flurry/org/codehaus/jackson/map/JsonMappingException$Reference;)V

    throw v3

    :cond_5
    aget-object v7, v6, v1

    invoke-virtual {v7}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getName()Ljava/lang/String;

    move-result-object v4

    goto :goto_4
.end method

.method protected serializeFieldsFiltered(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    if-eqz v8, :cond_1

    invoke-virtual {p3}, Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;->getSerializationView()Ljava/lang/Class;

    move-result-object v8

    if-eqz v8, :cond_1

    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_filteredProps:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    :goto_0
    invoke-virtual {p0, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->findFilter(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyFilter;

    move-result-object v1

    if-nez v1, :cond_2

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->serializeFields(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V

    :cond_0
    :goto_1
    return-void

    :cond_1
    iget-object v7, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_props:[Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :try_start_0
    array-length v3, v7

    :goto_2
    if-ge v2, v3, :cond_4

    aget-object v6, v7, v2

    if-eqz v6, :cond_3

    invoke-interface {v1, p1, p2, p3, v6}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyFilter;->serializeAsField(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;)V

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_4
    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    if-eqz v8, :cond_0

    iget-object v8, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_anyGetterWriter:Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;

    invoke-virtual {v8, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/AnyGetterWriter;->getAndSerialize(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/StackOverflowError; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :catch_0
    move-exception v0

    array-length v8, v7

    if-ne v2, v8, :cond_5

    const-string v5, "[anySetter]"

    :goto_3
    invoke-virtual {p0, p3, v0, p1, v5}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->wrapAndThrow(Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Ljava/lang/Throwable;Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_1

    :cond_5
    aget-object v8, v7, v2

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getName()Ljava/lang/String;

    move-result-object v5

    goto :goto_3

    :catch_1
    move-exception v0

    new-instance v4, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    const-string v8, "Infinite recursion (StackOverflowError)"

    invoke-direct {v4, v8}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;-><init>(Ljava/lang/String;)V

    array-length v8, v7

    if-ne v2, v8, :cond_6

    const-string v5, "[anySetter]"

    :goto_4
    new-instance v8, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException$Reference;

    invoke-direct {v8, p1, v5}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException$Reference;-><init>(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4, v8}, Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;->prependPath(Lcom/flurry/org/codehaus/jackson/map/JsonMappingException$Reference;)V

    throw v4

    :cond_6
    aget-object v8, v7, v2

    invoke-virtual {v8}, Lcom/flurry/org/codehaus/jackson/map/ser/BeanPropertyWriter;->getName()Ljava/lang/String;

    move-result-object v5

    goto :goto_4
.end method

.method public serializeWithType(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;Lcom/flurry/org/codehaus/jackson/map/TypeSerializer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Lcom/flurry/org/codehaus/jackson/JsonGenerationException;
        }
    .end annotation

    invoke-virtual {p4, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/TypeSerializer;->writeTypePrefixForObject(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->_propertyFilterId:Ljava/lang/Object;

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->serializeFieldsFiltered(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V

    :goto_0
    invoke-virtual {p4, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/TypeSerializer;->writeTypeSuffixForObject(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;)V

    return-void

    :cond_0
    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/ser/std/BeanSerializerBase;->serializeFields(Ljava/lang/Object;Lcom/flurry/org/codehaus/jackson/JsonGenerator;Lcom/flurry/org/codehaus/jackson/map/SerializerProvider;)V

    goto :goto_0
.end method
