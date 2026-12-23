.class public Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;
.super Ljava/lang/Object;
.source "JsonSchema.java"


# instance fields
.field private final schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;


# direct methods
.method public constructor <init>(Lcom/flurry/org/codehaus/jackson/node/ObjectNode;)V
    .locals 0
    .annotation runtime Lcom/flurry/org/codehaus/jackson/annotate/JsonCreator;
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    return-void
.end method

.method public static getDefaultSchemaNode()Lcom/flurry/org/codehaus/jackson/JsonNode;
    .locals 3

    sget-object v1, Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;->instance:Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;

    invoke-virtual {v1}, Lcom/flurry/org/codehaus/jackson/node/JsonNodeFactory;->objectNode()Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    move-result-object v0

    const-string/jumbo v1, "type"

    const-string v2, "any"

    invoke-virtual {v0, v1, v2}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->put(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, p0, :cond_1

    :cond_0
    :goto_0
    return v1

    :cond_1
    if-nez p1, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    instance-of v3, p1, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;

    if-nez v3, :cond_3

    move v1, v2

    goto :goto_0

    :cond_3
    move-object v0, p1

    check-cast v0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;

    iget-object v3, p0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    if-nez v3, :cond_4

    iget-object v3, v0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    if-eqz v3, :cond_0

    move v1, v2

    goto :goto_0

    :cond_4
    iget-object v1, p0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    iget-object v2, v0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    invoke-virtual {v1, v2}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_0
.end method

.method public getSchemaNode()Lcom/flurry/org/codehaus/jackson/node/ObjectNode;
    .locals 1
    .annotation runtime Lcom/flurry/org/codehaus/jackson/annotate/JsonValue;
    .end annotation

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/codehaus/jackson/schema/JsonSchema;->schema:Lcom/flurry/org/codehaus/jackson/node/ObjectNode;

    invoke-virtual {v0}, Lcom/flurry/org/codehaus/jackson/node/ObjectNode;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
