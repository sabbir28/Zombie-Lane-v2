.class Lcom/flurry/org/apache/avro/Schema$Names;
.super Ljava/util/LinkedHashMap;
.source "Schema.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/flurry/org/apache/avro/Schema;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Names"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/LinkedHashMap",
        "<",
        "Lcom/flurry/org/apache/avro/Schema$Name;",
        "Lcom/flurry/org/apache/avro/Schema;",
        ">;"
    }
.end annotation


# instance fields
.field private space:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lcom/flurry/org/apache/avro/Schema$Names;->space:Ljava/lang/String;

    return-void
.end method

.method static synthetic access$1100(Lcom/flurry/org/apache/avro/Schema$Names;)Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$Names;->space:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1102(Lcom/flurry/org/apache/avro/Schema$Names;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/apache/avro/Schema$Names;->space:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method public add(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 1

    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$NamedSchema;

    iget-object v0, v0, Lcom/flurry/org/apache/avro/Schema$NamedSchema;->name:Lcom/flurry/org/apache/avro/Schema$Name;

    invoke-virtual {p0, v0, p1}, Lcom/flurry/org/apache/avro/Schema$Names;->put(Lcom/flurry/org/apache/avro/Schema$Name;Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/Schema;

    return-void
.end method

.method public contains(Lcom/flurry/org/apache/avro/Schema;)Z
    .locals 1

    check-cast p1, Lcom/flurry/org/apache/avro/Schema$NamedSchema;

    iget-object v0, p1, Lcom/flurry/org/apache/avro/Schema$NamedSchema;->name:Lcom/flurry/org/apache/avro/Schema$Name;

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/Schema$Names;->get(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public get(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;
    .locals 4

    instance-of v2, p1, Ljava/lang/String;

    if-eqz v2, :cond_1

    sget-object v3, Lcom/flurry/org/apache/avro/Schema;->PRIMITIVES:Ljava/util/Map;

    move-object v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/Schema$Type;

    if-eqz v1, :cond_0

    invoke-static {v1}, Lcom/flurry/org/apache/avro/Schema;->create(Lcom/flurry/org/apache/avro/Schema$Type;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    :goto_0
    return-object v2

    :cond_0
    new-instance v0, Lcom/flurry/org/apache/avro/Schema$Name;

    check-cast p1, Ljava/lang/String;

    iget-object v2, p0, Lcom/flurry/org/apache/avro/Schema$Names;->space:Ljava/lang/String;

    invoke-direct {v0, p1, v2}, Lcom/flurry/org/apache/avro/Schema$Name;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :goto_1
    invoke-super {p0, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/flurry/org/apache/avro/Schema;

    goto :goto_0

    :cond_1
    move-object v0, p1

    check-cast v0, Lcom/flurry/org/apache/avro/Schema$Name;

    goto :goto_1
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/Schema$Names;->get(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    return-object v0
.end method

.method public put(Lcom/flurry/org/apache/avro/Schema$Name;Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/Schema;
    .locals 3

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/Schema$Names;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/flurry/org/apache/avro/SchemaParseException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t redefine: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/flurry/org/apache/avro/SchemaParseException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-super {p0, p1, p2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/org/apache/avro/Schema;

    return-object v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    check-cast p1, Lcom/flurry/org/apache/avro/Schema$Name;

    check-cast p2, Lcom/flurry/org/apache/avro/Schema;

    invoke-virtual {p0, p1, p2}, Lcom/flurry/org/apache/avro/Schema$Names;->put(Lcom/flurry/org/apache/avro/Schema$Name;Lcom/flurry/org/apache/avro/Schema;)Lcom/flurry/org/apache/avro/Schema;

    move-result-object v0

    return-object v0
.end method

.method public space()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/Schema$Names;->space:Ljava/lang/String;

    return-object v0
.end method

.method public space(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/flurry/org/apache/avro/Schema$Names;->space:Ljava/lang/String;

    return-void
.end method
