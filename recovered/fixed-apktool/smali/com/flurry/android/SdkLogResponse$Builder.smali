.class public Lcom/flurry/android/SdkLogResponse$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase",
        "<",
        "Lcom/flurry/android/SdkLogResponse;",
        ">;",
        "Lcom/flurry/org/apache/avro/data/RecordBuilder",
        "<",
        "Lcom/flurry/android/SdkLogResponse;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Ljava/lang/CharSequence;

.field private b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    sget-object v0, Lcom/flurry/android/SdkLogResponse;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/SdkLogResponse;
    .locals 3

    :try_start_0
    new-instance v1, Lcom/flurry/android/SdkLogResponse;

    invoke-direct {v1}, Lcom/flurry/android/SdkLogResponse;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x0

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/SdkLogResponse$Builder;->a:Ljava/lang/CharSequence;

    :goto_0
    iput-object v0, v1, Lcom/flurry/android/SdkLogResponse;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x1

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/SdkLogResponse$Builder;->b:Ljava/util/List;

    :goto_1
    iput-object v0, v1, Lcom/flurry/android/SdkLogResponse;->b:Ljava/util/List;

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/SdkLogResponse$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/SdkLogResponse$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->build()Lcom/flurry/android/SdkLogResponse;

    move-result-object v0

    return-object v0
.end method

.method public clearErrors()Lcom/flurry/android/SdkLogResponse$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/SdkLogResponse$Builder;->b:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearResult()Lcom/flurry/android/SdkLogResponse$Builder;
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/SdkLogResponse$Builder;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public getErrors()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/SdkLogResponse$Builder;->b:Ljava/util/List;

    return-object v0
.end method

.method public getResult()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/SdkLogResponse$Builder;->a:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public hasErrors()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasResult()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setErrors(Ljava/util/List;)Lcom/flurry/android/SdkLogResponse$Builder;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Lcom/flurry/android/SdkLogResponse$Builder;"
        }
    .end annotation

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/SdkLogResponse$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/SdkLogResponse$Builder;->b:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public setResult(Ljava/lang/CharSequence;)Lcom/flurry/android/SdkLogResponse$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/SdkLogResponse$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/SdkLogResponse$Builder;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/SdkLogResponse$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
