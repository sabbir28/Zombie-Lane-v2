.class final Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;
.super Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer;
.source "StdKeyDeserializer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EnumKD"
.end annotation


# instance fields
.field protected final _factory:Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;

.field protected final _resolver:Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver",
            "<*>;"
        }
    .end annotation
.end field


# direct methods
.method protected constructor <init>(Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver;Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver",
            "<*>;",
            "Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;",
            ")V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver;->getEnumClass()Ljava/lang/Class;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer;-><init>(Ljava/lang/Class;)V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;->_resolver:Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver;

    iput-object p2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;->_factory:Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;

    return-void
.end method


# virtual methods
.method public _parse(Ljava/lang/String;Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;)Ljava/lang/Object;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;
        }
    .end annotation

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;->_factory:Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;

    if-eqz v2, :cond_1

    :try_start_0
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;->_factory:Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;

    invoke-virtual {v2, p1}, Lcom/flurry/org/codehaus/jackson/map/introspect/AnnotatedMethod;->call1(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    :cond_0
    return-object v1

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/flurry/org/codehaus/jackson/map/util/ClassUtil;->unwrapAndThrowAsIAE(Ljava/lang/Throwable;)V

    :cond_1
    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;->_resolver:Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver;

    invoke-virtual {v2, p1}, Lcom/flurry/org/codehaus/jackson/map/util/EnumResolver;->findEnum(Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v1

    if-nez v1, :cond_0

    iget-object v2, p0, Lcom/flurry/org/codehaus/jackson/map/deser/std/StdKeyDeserializer$EnumKD;->_keyClass:Ljava/lang/Class;

    const-string v3, "not one of values for Enum class"

    invoke-virtual {p2, v2, p1, v3}, Lcom/flurry/org/codehaus/jackson/map/DeserializationContext;->weirdKeyException(Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)Lcom/flurry/org/codehaus/jackson/map/JsonMappingException;

    move-result-object v2

    throw v2
.end method
