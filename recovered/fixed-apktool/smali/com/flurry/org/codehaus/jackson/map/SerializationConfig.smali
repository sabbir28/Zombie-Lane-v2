.class public Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
.super Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;
.source "SerializationConfig.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl",
        "<",
        "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;",
        "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;",
        ">;"
    }
.end annotation


# instance fields
.field protected _filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

.field protected _serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

.field protected _serializationView:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector",
            "<+",
            "Lcom/flurry/org/codehaus/jackson/map/BeanDescription;",
            ">;",
            "Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;",
            "Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;",
            "Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;",
            "Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;",
            ")V"
        }
    .end annotation

    const-class v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->collectFeatureDefaults(Ljava/lang/Class;)I

    move-result v8

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    move-object/from16 v7, p7

    invoke-direct/range {v0 .. v8}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;-><init>(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;)V
    .locals 1

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;I)V
    .locals 1

    invoke-direct {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;I)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V
    .locals 1

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_subtypeResolver:Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;

    invoke-direct {p0, p1, p2, v0}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;)V
    .locals 2

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;->NON_NULL:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    if-ne p2, v0, :cond_0

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_NULL_PROPERTIES:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->getMask()I

    move-result v1

    xor-int/lit8 v1, v1, -0x1

    and-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    :goto_0
    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-void

    :cond_0
    iget v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_NULL_PROPERTIES:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->getMask()I

    move-result v1

    or-int/2addr v0, v1

    iput v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    goto :goto_0
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    invoke-direct {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Ljava/util/HashMap;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;",
            "Ljava/util/HashMap",
            "<",
            "Lcom/flurry/org/codehaus/jackson/map/type/ClassKey;",
            "Ljava/lang/Class",
            "<*>;>;",
            "Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;",
            ")V"
        }
    .end annotation

    iget-object v0, p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_mixInAnnotations:Ljava/util/HashMap;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_subtypeResolver:Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;

    return-void
.end method


# virtual methods
.method public canOverrideAccessModifiers()Z
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->CAN_OVERRIDE_ACCESS_MODIFIERS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic createUnshared(Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->createUnshared(Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public createUnshared(Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_mixInAnnotations:Ljava/util/HashMap;

    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_mixInAnnotationsShared:Z

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v1, p0, v0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Ljava/util/HashMap;Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)V

    return-object v1
.end method

.method public bridge synthetic disable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V
    .locals 0

    check-cast p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->disable(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)V

    return-void
.end method

.method public disable(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-super {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->disable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V

    return-void
.end method

.method public bridge synthetic enable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V
    .locals 0

    check-cast p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->enable(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)V

    return-void
.end method

.method public enable(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-super {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->enable(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)V

    return-void
.end method

.method public fromAnnotations(Ljava/lang/Class;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v6, 0x0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v1

    invoke-static {p1, v1, v6}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->construct(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getDefaultVisibilityChecker()Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;

    move-result-object v5

    invoke-virtual {v1, v0, v5}, Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;->findAutoDetectVisibility(Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;

    move-result-object v5

    invoke-virtual {v4, v5}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withVisibilityChecker(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v4

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, v0, v6}, Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;->findSerializationInclusion(Lcom/flurry/org/codehaus/jackson/map/introspect/Annotated;Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;)Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    move-result-object v2

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    if-eq v2, v4, :cond_0

    invoke-virtual {p0, v2}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->setSerializationInclusion(Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;)V

    :cond_0
    invoke-virtual {v1, v0}, Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;->findSerializationTyping(Lcom/flurry/org/codehaus/jackson/map/introspect/Annotated;)Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Typing;

    move-result-object v3

    if-eqz v3, :cond_1

    sget-object v5, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->USE_STATIC_TYPING:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    sget-object v4, Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Typing;->STATIC:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Typing;

    if-ne v3, v4, :cond_2

    const/4 v4, 0x1

    :goto_0
    invoke-virtual {p0, v5, v4}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->set(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;Z)V

    :cond_1
    return-void

    :cond_2
    const/4 v4, 0x0

    goto :goto_0
.end method

.method public getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->USE_ANNOTATIONS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    invoke-static {}, Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;->nopInstance()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v0

    goto :goto_0
.end method

.method public getDefaultVisibilityChecker()Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker",
            "<*>;"
        }
    .end annotation

    invoke-super {p0}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->getDefaultVisibilityChecker()Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->AUTO_DETECT_GETTERS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;->NONE:Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;

    invoke-interface {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;->withGetterVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;

    move-result-object v0

    :cond_0
    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->AUTO_DETECT_IS_GETTERS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;->NONE:Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;

    invoke-interface {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;->withIsGetterVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;

    move-result-object v0

    :cond_1
    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->AUTO_DETECT_FIELDS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v1

    if-nez v1, :cond_2

    sget-object v1, Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;->NONE:Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;

    invoke-interface {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;->withFieldVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;

    move-result-object v0

    :cond_2
    return-object v0
.end method

.method public getFilterProvider()Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_filterProvider:Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;

    return-object v0
.end method

.method public getSerializationInclusion()Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_NULL_PROPERTIES:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;->ALWAYS:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;->NON_NULL:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    goto :goto_0
.end method

.method public getSerializationView()Ljava/lang/Class;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    return-object v0
.end method

.method public introspect(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/flurry/org/codehaus/jackson/map/BeanDescription;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getClassIntrospector()Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p0}, Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;->forSerialization(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public introspectClassAnnotations(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/flurry/org/codehaus/jackson/map/BeanDescription;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getClassIntrospector()Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p0}, Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;->forClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public introspectDirectClassAnnotations(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Lcom/flurry/org/codehaus/jackson/map/BeanDescription;",
            ">(",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getClassIntrospector()Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p0}, Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;->forDirectClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public isAnnotationProcessingEnabled()Z
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->USE_ANNOTATIONS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    return v0
.end method

.method public bridge synthetic isEnabled(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Z
    .locals 1

    invoke-super {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Z

    move-result v0

    return v0
.end method

.method public isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z
    .locals 2

    iget v0, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->getMask()I

    move-result v1

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public serializerInstance(Lcom/flurry/org/codehaus/jackson/map/introspect/Annotated;Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/Annotated;",
            "Ljava/lang/Class",
            "<+",
            "Lcom/flurry/org/codehaus/jackson/map/JsonSerializer",
            "<*>;>;)",
            "Lcom/flurry/org/codehaus/jackson/map/JsonSerializer",
            "<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->getHandlerInstantiator()Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;->serializerInstance(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/introspect/Annotated;Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    move-result-object v1

    if-eqz v1, :cond_0

    :goto_0
    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->canOverrideAccessModifiers()Z

    move-result v2

    invoke-static {p2, v2}, Lcom/flurry/org/codehaus/jackson/map/util/ClassUtil;->createInstance(Ljava/lang/Class;Z)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/codehaus/jackson/map/JsonSerializer;

    move-object v1, v2

    goto :goto_0
.end method

.method public bridge synthetic set(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;Z)V
    .locals 0

    check-cast p1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->set(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;Z)V

    return-void
.end method

.method public set(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;Z)V
    .locals 0
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->set(Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;Z)V

    return-void
.end method

.method public final setDateFormat(Ljava/text/DateFormat;)V
    .locals 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    invoke-super {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;->setDateFormat(Ljava/text/DateFormat;)V

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_DATES_AS_TIMESTAMPS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    if-nez p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    invoke-virtual {p0, v1, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->set(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setSerializationInclusion(Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;)V
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationInclusion:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;->NON_NULL:Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;

    if-ne p1, v0, :cond_0

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_NULL_PROPERTIES:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->disable(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)V

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_NULL_PROPERTIES:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->enable(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)V

    goto :goto_0
.end method

.method public setSerializationView(Ljava/lang/Class;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_serializationView:Ljava/lang/Class;

    return-void
.end method

.method public shouldSortPropertiesAlphabetically()Z
    .locals 1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->SORT_PROPERTIES_ALPHABETICALLY:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[SerializationConfig: flags=0x"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic with([Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;
    .locals 1

    check-cast p1, [Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->with([Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public varargs with([Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 6

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    move-object v0, p1

    array-length v4, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v4, :cond_0

    aget-object v1, v0, v3

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->getMask()I

    move-result v5

    or-int/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-instance v5, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v5, p0, v2}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;I)V

    return-object v5
.end method

.method public bridge synthetic withAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withAppendedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withAppendedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withAppendedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withAppendedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withClassIntrospector(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withClassIntrospector(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withClassIntrospector(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector",
            "<+",
            "Lcom/flurry/org/codehaus/jackson/map/BeanDescription;",
            ">;)",
            "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;"
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withClassIntrospector(Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withDateFormat(Ljava/text/DateFormat;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withDateFormat(Ljava/text/DateFormat;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withDateFormat(Ljava/text/DateFormat;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 4

    const/4 v2, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withDateFormat(Ljava/text/DateFormat;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    if-nez p1, :cond_0

    new-array v1, v2, [Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_DATES_AS_TIMESTAMPS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->with([Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    :goto_0
    return-object v0

    :cond_0
    new-array v1, v2, [Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    sget-object v2, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->WRITE_DATES_AS_TIMESTAMPS:Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    aput-object v2, v1, v3

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->without([Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    goto :goto_0
.end method

.method public withFilters(Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/ser/FilterProvider;)V

    return-object v0
.end method

.method public bridge synthetic withHandlerInstantiator(Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withHandlerInstantiator(Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withHandlerInstantiator(Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withHandlerInstantiator(Lcom/flurry/org/codehaus/jackson/map/HandlerInstantiator;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withInsertedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withInsertedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withInsertedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withInsertedAnnotationIntrospector(Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withPropertyNamingStrategy(Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withPropertyNamingStrategy(Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withPropertyNamingStrategy(Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withPropertyNamingStrategy(Lcom/flurry/org/codehaus/jackson/map/PropertyNamingStrategy;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public withSerializationInclusion(Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/annotate/JsonSerialize$Inclusion;)V

    return-object v0
.end method

.method public bridge synthetic withSubtypeResolver(Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withSubtypeResolver(Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withSubtypeResolver(Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v0, p0}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;)V

    iput-object p1, v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_subtypeResolver:Lcom/flurry/org/codehaus/jackson/map/jsontype/SubtypeResolver;

    return-object v0
.end method

.method public bridge synthetic withTypeFactory(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withTypeFactory(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withTypeFactory(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withTypeFactory(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withTypeResolverBuilder(Lcom/flurry/org/codehaus/jackson/map/jsontype/TypeResolverBuilder;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withTypeResolverBuilder(Lcom/flurry/org/codehaus/jackson/map/jsontype/TypeResolverBuilder;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withTypeResolverBuilder(Lcom/flurry/org/codehaus/jackson/map/jsontype/TypeResolverBuilder;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/jsontype/TypeResolverBuilder",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;"
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withTypeResolverBuilder(Lcom/flurry/org/codehaus/jackson/map/jsontype/TypeResolverBuilder;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public withView(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;"
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v0, p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Ljava/lang/Class;)V

    return-object v0
.end method

.method public bridge synthetic withVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonMethod;Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonMethod;Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonMethod;Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1, p2}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withVisibility(Lcom/flurry/org/codehaus/jackson/annotate/JsonMethod;Lcom/flurry/org/codehaus/jackson/annotate/JsonAutoDetect$Visibility;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic withVisibilityChecker(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->withVisibilityChecker(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public withVisibilityChecker(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;"
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_base:Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    invoke-virtual {v1, p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;->withVisibilityChecker(Lcom/flurry/org/codehaus/jackson/map/introspect/VisibilityChecker;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Base;)V

    return-object v0
.end method

.method public bridge synthetic without([Lcom/flurry/org/codehaus/jackson/map/MapperConfig$ConfigFeature;)Lcom/flurry/org/codehaus/jackson/map/MapperConfig$Impl;
    .locals 1

    check-cast p1, [Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;

    invoke-virtual {p0, p1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->without([Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    move-result-object v0

    return-object v0
.end method

.method public varargs without([Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;)Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;
    .locals 6

    iget v2, p0, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;->_featureFlags:I

    move-object v0, p1

    array-length v4, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v4, :cond_0

    aget-object v1, v0, v3

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig$Feature;->getMask()I

    move-result v5

    xor-int/lit8 v5, v5, -0x1

    and-int/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    new-instance v5, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;

    invoke-direct {v5, p0, v2}, Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;-><init>(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;I)V

    return-object v5
.end method
