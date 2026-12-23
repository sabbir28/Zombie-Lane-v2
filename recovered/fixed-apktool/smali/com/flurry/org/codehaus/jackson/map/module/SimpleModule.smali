.class public Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
.super Lcom/flurry/org/codehaus/jackson/map/Module;
.source "SimpleModule.java"


# instance fields
.field protected _abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

.field protected _deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

.field protected _keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

.field protected _keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

.field protected _mixins:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/Class",
            "<*>;>;"
        }
    .end annotation
.end field

.field protected final _name:Ljava/lang/String;

.field protected _serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

.field protected _valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

.field protected final _version:Lcom/flurry/org/codehaus/jackson/Version;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/Version;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/map/Module;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_mixins:Ljava/util/HashMap;

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_name:Ljava/lang/String;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_version:Lcom/flurry/org/codehaus/jackson/Version;

    return-void
.end method


# virtual methods
.method public addAbstractTypeMapping(Ljava/lang/Class;Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class",
            "<TT;>;",
            "Ljava/lang/Class",
            "<+TT;>;)",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;->addMapping(Ljava/lang/Class;Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    return-object p0
.end method

.method public addDeserializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class",
            "<TT;>;",
            "Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer",
            "<+TT;>;)",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;->addDeserializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonDeserializer;)V

    return-object p0
.end method

.method public addKeyDeserializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/KeyDeserializer;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/map/KeyDeserializer;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;->addDeserializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/KeyDeserializer;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    return-object p0
.end method

.method public addKeySerializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class",
            "<+TT;>;",
            "Lcom/flurry/org/codehaus/jackson/map/JsonSerializer",
            "<TT;>;)",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;->addSerializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V

    return-object p0
.end method

.method public addSerializer(Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/JsonSerializer",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-virtual {v0, p1}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;->addSerializer(Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V

    return-object p0
.end method

.method public addSerializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Class",
            "<+TT;>;",
            "Lcom/flurry/org/codehaus/jackson/map/JsonSerializer",
            "<TT;>;)",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;->addSerializer(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;)V

    return-object p0
.end method

.method public addValueInstantiator(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/deser/ValueInstantiator;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/map/deser/ValueInstantiator;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    if-nez v0, :cond_0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    invoke-virtual {v0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;->addValueInstantiator(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/deser/ValueInstantiator;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    move-result-object v0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    return-object p0
.end method

.method public getModuleName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_name:Ljava/lang/String;

    return-object v0
.end method

.method public setAbstractTypes(Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    return-void
.end method

.method public setDeserializers(Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    return-void
.end method

.method public setKeyDeserializers(Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    return-void
.end method

.method public setKeySerializers(Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    return-void
.end method

.method public setMixInAnnotation(Ljava/lang/Class;Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;",
            "Ljava/lang/Class",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_mixins:Ljava/util/HashMap;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_mixins:Ljava/util/HashMap;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_mixins:Ljava/util/HashMap;

    invoke-virtual {v0, p1, p2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method public setSerializers(Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    return-void
.end method

.method public setValueInstantiators(Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    return-void
.end method

.method public setupModule(Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;)V
    .locals 4

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_serializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-interface {p1, v2}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->addSerializers(Lcom/flurry/org/codehaus/jackson/map/Serializers;)V

    :cond_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_deserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleDeserializers;

    invoke-interface {p1, v2}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->addDeserializers(Lcom/flurry/org/codehaus/jackson/map/Deserializers;)V

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keySerializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleSerializers;

    invoke-interface {p1, v2}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->addKeySerializers(Lcom/flurry/org/codehaus/jackson/map/Serializers;)V

    :cond_2
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_keyDeserializers:Lcom/flurry/org/codehaus/jackson/map/module/SimpleKeyDeserializers;

    invoke-interface {p1, v2}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->addKeyDeserializers(Lcom/flurry/org/codehaus/jackson/map/KeyDeserializers;)V

    :cond_3
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_abstractTypes:Lcom/flurry/org/codehaus/jackson/map/module/SimpleAbstractTypeResolver;

    invoke-interface {p1, v2}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->addAbstractTypeResolver(Lcom/flurry/org/codehaus/jackson/map/AbstractTypeResolver;)V

    :cond_4
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_valueInstantiators:Lcom/flurry/org/codehaus/jackson/map/module/SimpleValueInstantiators;

    invoke-interface {p1, v2}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->addValueInstantiators(Lcom/flurry/org/codehaus/jackson/map/deser/ValueInstantiators;)V

    :cond_5
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_mixins:Ljava/util/HashMap;

    if-eqz v2, :cond_6

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_mixins:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Class;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Class;

    invoke-interface {p1, v2, v3}, Lcom/flurry/org/codehaus/jackson/map/Module$SetupContext;->setMixInAnnotations(Ljava/lang/Class;Ljava/lang/Class;)V

    goto :goto_0

    :cond_6
    return-void
.end method

.method public version()Lcom/flurry/org/codehaus/jackson/Version;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/module/SimpleModule;->_version:Lcom/flurry/org/codehaus/jackson/Version;

    return-object v0
.end method
