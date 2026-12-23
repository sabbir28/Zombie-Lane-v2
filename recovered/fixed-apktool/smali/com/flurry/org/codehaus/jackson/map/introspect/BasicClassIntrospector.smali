.class public Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;
.super Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;
.source "BasicClassIntrospector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$1;,
        Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterAndGetterMethodFilter;,
        Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterMethodFilter;,
        Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$GetterMethodFilter;,
        Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$MinimalMethodFilter;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector",
        "<",
        "Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;",
        ">;"
    }
.end annotation


# static fields
.field protected static final BOOLEAN_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

.field public static final DEFAULT_GETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$GetterMethodFilter;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DEFAULT_SETTER_AND_GETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterAndGetterMethodFilter;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field public static final DEFAULT_SETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterMethodFilter;
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation
.end field

.field protected static final INT_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

.field protected static final LONG_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

.field protected static final MINIMAL_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;

.field protected static final STRING_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

.field public static final instance:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v2, 0x0

    const-class v1, Ljava/lang/String;

    invoke-static {v1, v2, v2}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->constructWithoutSuperTypes(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;->constructUnsafe(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forOtherUse(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v1

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->STRING_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2, v2}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->constructWithoutSuperTypes(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;->constructUnsafe(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forOtherUse(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v1

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->BOOLEAN_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2, v2}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->constructWithoutSuperTypes(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;->constructUnsafe(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forOtherUse(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v1

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->INT_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v2, v2}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->constructWithoutSuperTypes(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;->constructUnsafe(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;

    move-result-object v1

    invoke-static {v2, v1, v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forOtherUse(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v1

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->LONG_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$GetterMethodFilter;

    invoke-direct {v1, v2}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$GetterMethodFilter;-><init>(Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$1;)V

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->DEFAULT_GETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$GetterMethodFilter;

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterMethodFilter;

    invoke-direct {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterMethodFilter;-><init>()V

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->DEFAULT_SETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterMethodFilter;

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterAndGetterMethodFilter;

    invoke-direct {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterAndGetterMethodFilter;-><init>()V

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->DEFAULT_SETTER_AND_GETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterAndGetterMethodFilter;

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$MinimalMethodFilter;

    invoke-direct {v1, v2}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$MinimalMethodFilter;-><init>(Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$1;)V

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->MINIMAL_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;

    new-instance v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;

    invoke-direct {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;-><init>()V

    sput-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->instance:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector;-><init>()V

    return-void
.end method


# virtual methods
.method protected _findCachedDesc(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;
    .locals 2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Ljava/lang/String;

    if-ne v0, v1, :cond_0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->STRING_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    :goto_0
    return-object v1

    :cond_0
    sget-object v1, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_1

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->BOOLEAN_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    goto :goto_0

    :cond_1
    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_2

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->INT_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    goto :goto_0

    :cond_2
    sget-object v1, Ljava/lang/Long;->TYPE:Ljava/lang/Class;

    if-ne v0, v1, :cond_3

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->LONG_DESC:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public classWithCreators(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/MapperConfig",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->isAnnotationProcessingEnabled()Z

    move-result v2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v3

    if-eqz v2, :cond_0

    :goto_0
    invoke-static {v3, v1, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->construct(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    sget-object v3, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->MINIMAL_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;

    invoke-virtual {v0, v3}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->resolveMemberMethods(Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;)V

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->resolveCreators(Z)V

    return-object v0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public collectProperties(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;Z)Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/MapperConfig",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;",
            "Z)",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->classWithCreators(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    sget-object v1, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->MINIMAL_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->resolveMemberMethods(Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;)V

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->resolveFields()V

    invoke-virtual {p0, p1, v0, p2, p4}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->constructPropertyCollector(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;Lcom/flurry/org/codehaus/jackson/type/JavaType;Z)Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;

    move-result-object v1

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;->collect()Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;

    move-result-object v1

    return-object v1
.end method

.method protected constructPropertyCollector(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;Lcom/flurry/org/codehaus/jackson/type/JavaType;Z)Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/MapperConfig",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Z)",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;"
        }
    .end annotation

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;

    invoke-direct {v0, p1, p4, p3, p2}, Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;-><init>(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;ZLcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)V

    return-object v0
.end method

.method public bridge synthetic forClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->forClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public forClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/MapperConfig",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->isAnnotationProcessingEnabled()Z

    move-result v2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v3

    if-eqz v2, :cond_0

    :goto_0
    invoke-static {v3, v1, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->construct(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forOtherUse(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v3

    return-object v3

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public bridge synthetic forCreation(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->forCreation(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public forCreation(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;
    .locals 2

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->_findCachedDesc(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->collectProperties(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;Z)Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;

    move-result-object v1

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forDeserialization(Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic forDeserialization(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->forDeserialization(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public forDeserialization(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;
    .locals 2

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->_findCachedDesc(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->collectProperties(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;Z)Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;

    move-result-object v1

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forDeserialization(Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method public bridge synthetic forDirectClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->forDirectClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public forDirectClassAnnotations(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/MapperConfig",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            "Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;",
            ")",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->isAnnotationProcessingEnabled()Z

    move-result v2

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/MapperConfig;->getAnnotationIntrospector()Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;

    move-result-object v1

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v3

    if-eqz v2, :cond_0

    :goto_0
    invoke-static {v3, v1, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;->constructWithoutSuperTypes(Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/map/AnnotationIntrospector;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forOtherUse(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedClass;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v3

    return-object v3

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public bridge synthetic forSerialization(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/BeanDescription;
    .locals 1

    invoke-virtual {p0, p1, p2, p3}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->forSerialization(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    return-object v0
.end method

.method public forSerialization(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;
    .locals 2

    invoke-virtual {p0, p2}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->_findCachedDesc(Lcom/flurry/org/codehaus/jackson/type/JavaType;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x1

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->collectProperties(Lcom/flurry/org/codehaus/jackson/map/MapperConfig;Lcom/flurry/org/codehaus/jackson/type/JavaType;Lcom/flurry/org/codehaus/jackson/map/ClassIntrospector$MixInResolver;Z)Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;

    move-result-object v1

    invoke-static {v1}, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;->forSerialization(Lcom/flurry/org/codehaus/jackson/map/introspect/POJOPropertiesCollector;)Lcom/flurry/org/codehaus/jackson/map/introspect/BasicBeanDescription;

    move-result-object v0

    :cond_0
    return-object v0
.end method

.method protected getDeserializationMethodFilter(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;)Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;->USE_GETTERS_AS_SETTERS:Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;

    invoke-virtual {p1, v0}, Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig;->isEnabled(Lcom/flurry/org/codehaus/jackson/map/DeserializationConfig$Feature;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->DEFAULT_SETTER_AND_GETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterAndGetterMethodFilter;

    :goto_0
    return-object v0

    :cond_0
    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->DEFAULT_SETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$SetterMethodFilter;

    goto :goto_0
.end method

.method protected getSerializationMethodFilter(Lcom/flurry/org/codehaus/jackson/map/SerializationConfig;)Lcom/flurry/org/codehaus/jackson/map/introspect/MethodFilter;
    .locals 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector;->DEFAULT_GETTER_FILTER:Lcom/flurry/org/codehaus/jackson/map/introspect/BasicClassIntrospector$GetterMethodFilter;

    return-object v0
.end method
