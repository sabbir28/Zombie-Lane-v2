.class public Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;
.super Ljava/lang/Object;
.source "TypeBindings.java"


# static fields
.field private static final NO_TYPES:[Lcom/flurry/org/codehaus/jackson/type/JavaType;

.field public static final UNBOUND:Lcom/flurry/org/codehaus/jackson/type/JavaType;


# instance fields
.field protected _bindings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/String;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ">;"
        }
    .end annotation
.end field

.field protected final _contextClass:Ljava/lang/Class;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/Class",
            "<*>;"
        }
    .end annotation
.end field

.field protected final _contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

.field private final _parentBindings:Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;

.field protected _placeholders:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field protected final _typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    new-array v0, v0, [Lcom/flurry/org/codehaus/jackson/type/JavaType;

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->NO_TYPES:[Lcom/flurry/org/codehaus/jackson/type/JavaType;

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;

    const-class v1, Ljava/lang/Object;

    invoke-direct {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/type/SimpleType;-><init>(Ljava/lang/Class;)V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->UNBOUND:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    return-void
.end method

.method private constructor <init>(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/type/JavaType;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;",
            "Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;",
            "Ljava/lang/Class",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;",
            ")V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_parentBindings:Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;

    iput-object p3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    iput-object p4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/type/JavaType;)V
    .locals 2

    const/4 v0, 0x0

    invoke-virtual {p2}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v1

    invoke-direct {p0, p1, v0, v1, p2}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;-><init>(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/type/JavaType;)V

    return-void
.end method

.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Ljava/lang/Class;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;",
            "Ljava/lang/Class",
            "<*>;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0, p2, v0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;-><init>(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/type/JavaType;)V

    return-void
.end method


# virtual methods
.method public _addPlaceholder(Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_placeholders:Ljava/util/HashSet;

    if-nez v0, :cond_0

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_placeholders:Ljava/util/HashSet;

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_placeholders:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method protected _resolve()V
    .locals 5

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    invoke-virtual {p0, v4}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolveBindings(Ljava/lang/reflect/Type;)V

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    if-eqz v4, :cond_1

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {v4}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->containedTypeCount()I

    move-result v0

    if-lez v0, :cond_1

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-nez v4, :cond_0

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {v4, v1}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->containedTypeName(I)Ljava/lang/String;

    move-result-object v2

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {v4, v1}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->containedType(I)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v3

    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v4, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    iget-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-nez v4, :cond_2

    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v4

    iput-object v4, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    :cond_2
    return-void
.end method

.method protected _resolveBindings(Ljava/lang/reflect/Type;)V
    .locals 20

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    move-object/from16 v0, p1

    instance-of v0, v0, Ljava/lang/reflect/ParameterizedType;

    move/from16 v17, v0

    if-eqz v17, :cond_7

    move-object/from16 v10, p1

    check-cast v10, Ljava/lang/reflect/ParameterizedType;

    invoke-interface {v10}, Ljava/lang/reflect/ParameterizedType;->getActualTypeArguments()[Ljava/lang/reflect/Type;

    move-result-object v2

    if-eqz v2, :cond_5

    array-length v0, v2

    move/from16 v17, v0

    if-lez v17, :cond_5

    invoke-interface {v10}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    move-result-object v12

    check-cast v12, Ljava/lang/Class;

    invoke-virtual {v12}, Ljava/lang/Class;->getTypeParameters()[Ljava/lang/reflect/TypeVariable;

    move-result-object v16

    move-object/from16 v0, v16

    array-length v0, v0

    move/from16 v17, v0

    array-length v0, v2

    move/from16 v18, v0

    move/from16 v0, v17

    move/from16 v1, v18

    if-eq v0, v1, :cond_2

    new-instance v17, Ljava/lang/IllegalArgumentException;

    new-instance v18, Ljava/lang/StringBuilder;

    invoke-direct/range {v18 .. v18}, Ljava/lang/StringBuilder;-><init>()V

    const-string v19, "Strange parametrized type (in class "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual {v12}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v19

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, "): number of type arguments != number of type parameters ("

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    array-length v0, v2

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, " vs "

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    move-object/from16 v0, v16

    array-length v0, v0

    move/from16 v19, v0

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v18

    const-string v19, ")"

    invoke-virtual/range {v18 .. v19}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v18

    invoke-virtual/range {v18 .. v18}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v18

    invoke-direct/range {v17 .. v18}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v17

    :cond_2
    const/4 v4, 0x0

    array-length v7, v2

    :goto_0
    if-ge v4, v7, :cond_5

    aget-object v14, v16, v4

    invoke-interface {v14}, Ljava/lang/reflect/TypeVariable;->getName()Ljava/lang/String;

    move-result-object v9

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    if-nez v17, :cond_4

    new-instance v17, Ljava/util/LinkedHashMap;

    invoke-direct/range {v17 .. v17}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    :cond_3
    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_addPlaceholder(Ljava/lang/String;)V

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    move-object/from16 v18, v0

    aget-object v19, v2, v4

    invoke-virtual/range {v18 .. v20}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->_constructType(Ljava/lang/reflect/Type;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_3

    goto :goto_1

    :cond_5
    invoke-interface {v10}, Ljava/lang/reflect/ParameterizedType;->getRawType()Ljava/lang/reflect/Type;

    move-result-object v11

    check-cast v11, Ljava/lang/Class;

    :cond_6
    invoke-virtual {v11}, Ljava/lang/Class;->getGenericSuperclass()Ljava/lang/reflect/Type;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolveBindings(Ljava/lang/reflect/Type;)V

    invoke-virtual {v11}, Ljava/lang/Class;->getGenericInterfaces()[Ljava/lang/reflect/Type;

    move-result-object v3

    array-length v8, v3

    const/4 v5, 0x0

    :goto_2
    if-ge v5, v8, :cond_0

    aget-object v6, v3, v5

    move-object/from16 v0, p0

    invoke-virtual {v0, v6}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolveBindings(Ljava/lang/reflect/Type;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_7
    move-object/from16 v0, p1

    instance-of v0, v0, Ljava/lang/Class;

    move/from16 v17, v0

    if-eqz v17, :cond_0

    move-object/from16 v11, p1

    check-cast v11, Ljava/lang/Class;

    invoke-virtual {v11}, Ljava/lang/Class;->getDeclaringClass()Ljava/lang/Class;

    move-result-object v17

    move-object/from16 v0, p0

    move-object/from16 v1, v17

    invoke-virtual {v0, v1}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolveBindings(Ljava/lang/reflect/Type;)V

    invoke-virtual {v11}, Ljava/lang/Class;->getTypeParameters()[Ljava/lang/reflect/TypeVariable;

    move-result-object v16

    if-eqz v16, :cond_6

    move-object/from16 v0, v16

    array-length v0, v0

    move/from16 v17, v0

    if-lez v17, :cond_6

    const/4 v13, 0x0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-object/from16 v17, v0

    if-eqz v17, :cond_8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-object/from16 v17, v0

    invoke-virtual/range {v17 .. v17}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->getRawClass()Ljava/lang/Class;

    move-result-object v17

    move-object/from16 v0, v17

    invoke-virtual {v11, v0}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v17

    if-eqz v17, :cond_8

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-object/from16 v18, v0

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-virtual {v0, v1, v11}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->findTypeParameters(Lcom/flurry/org/codehaus/jackson/type/JavaType;Ljava/lang/Class;)[Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v13

    :cond_8
    const/4 v4, 0x0

    :goto_3
    move-object/from16 v0, v16

    array-length v0, v0

    move/from16 v17, v0

    move/from16 v0, v17

    if-ge v4, v0, :cond_6

    aget-object v14, v16, v4

    invoke-interface {v14}, Ljava/lang/reflect/TypeVariable;->getName()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v14}, Ljava/lang/reflect/TypeVariable;->getBounds()[Ljava/lang/reflect/Type;

    move-result-object v17

    const/16 v18, 0x0

    aget-object v15, v17, v18

    if-eqz v15, :cond_a

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    if-nez v17, :cond_b

    new-instance v17, Ljava/util/LinkedHashMap;

    invoke-direct/range {v17 .. v17}, Ljava/util/LinkedHashMap;-><init>()V

    move-object/from16 v0, v17

    move-object/from16 v1, p0

    iput-object v0, v1, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    :cond_9
    move-object/from16 v0, p0

    invoke-virtual {v0, v9}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_addPlaceholder(Ljava/lang/String;)V

    if-eqz v13, :cond_c

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    aget-object v18, v13, v4

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_b
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v17

    if-eqz v17, :cond_9

    goto :goto_4

    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    move-object/from16 v17, v0

    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    move-object/from16 v18, v0

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-virtual {v0, v15, v1}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->_constructType(Ljava/lang/reflect/Type;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v18

    move-object/from16 v0, v17

    move-object/from16 v1, v18

    invoke-interface {v0, v9, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4
.end method

.method public addBinding(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/type/JavaType;)V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public childInstance()Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;
    .locals 4

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-direct {v0, v1, p0, v2, v3}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;-><init>(Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;Ljava/lang/Class;Lcom/flurry/org/codehaus/jackson/type/JavaType;)V

    return-object v0
.end method

.method public findType(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/type/JavaType;
    .locals 6

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-nez v3, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolve()V

    :cond_0
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/codehaus/jackson/type/JavaType;

    if-eqz v2, :cond_1

    :goto_0
    return-object v2

    :cond_1
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_placeholders:Ljava/util/HashSet;

    if-eqz v3, :cond_2

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_placeholders:Ljava/util/HashSet;

    invoke-virtual {v3, p1}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    sget-object v2, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->UNBOUND:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    goto :goto_0

    :cond_2
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_parentBindings:Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;

    if-eqz v3, :cond_3

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_parentBindings:Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;

    invoke-virtual {v3, p1}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->findType(Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v2

    goto :goto_0

    :cond_3
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Class;->getEnclosingClass()Ljava/lang/Class;

    move-result-object v1

    if-eqz v1, :cond_4

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Class;->getModifiers()I

    move-result v3

    invoke-static {v3}, Ljava/lang/reflect/Modifier;->isStatic(I)Z

    move-result v3

    if-nez v3, :cond_4

    sget-object v2, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->UNBOUND:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    goto :goto_0

    :cond_4
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    if-eqz v3, :cond_5

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v3, Ljava/lang/IllegalArgumentException;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Type variable \'"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\' can not be resolved (with context of class "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_5
    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    if-eqz v3, :cond_6

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {v3}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_6
    const-string v0, "UNKNOWN"

    goto :goto_1
.end method

.method public getBindingCount()I
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolve()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public resolveType(Ljava/lang/Class;)Lcom/flurry/org/codehaus/jackson/type/JavaType;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Class",
            "<*>;)",
            "Lcom/flurry/org/codehaus/jackson/type/JavaType;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    invoke-virtual {v0, p1, p0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->_constructType(Ljava/lang/reflect/Type;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v0

    return-object v0
.end method

.method public resolveType(Ljava/lang/reflect/Type;)Lcom/flurry/org/codehaus/jackson/type/JavaType;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_typeFactory:Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;

    invoke-virtual {v0, p1, p0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeFactory;->_constructType(Ljava/lang/reflect/Type;Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;)Lcom/flurry/org/codehaus/jackson/type/JavaType;

    move-result-object v0

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-nez v1, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolve()V

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "[TypeBindings for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextType:Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/type/JavaType;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "]"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :cond_1
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_contextClass:Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0
.end method

.method public typesAsArray()[Lcom/flurry/org/codehaus/jackson/type/JavaType;
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_resolve()V

    :cond_0
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->NO_TYPES:[Lcom/flurry/org/codehaus/jackson/type/JavaType;

    :goto_0
    return-object v0

    :cond_1
    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/map/type/TypeBindings;->_bindings:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    new-array v1, v1, [Lcom/flurry/org/codehaus/jackson/type/JavaType;

    invoke-interface {v0, v1}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/flurry/org/codehaus/jackson/type/JavaType;

    goto :goto_0
.end method
