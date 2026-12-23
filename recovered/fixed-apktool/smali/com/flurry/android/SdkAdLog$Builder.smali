.class public Lcom/flurry/android/SdkAdLog$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase",
        "<",
        "Lcom/flurry/android/SdkAdLog;",
        ">;",
        "Lcom/flurry/org/apache/avro/data/RecordBuilder",
        "<",
        "Lcom/flurry/android/SdkAdLog;",
        ">;"
    }
.end annotation


# instance fields
.field private a:J

.field private b:Ljava/lang/CharSequence;

.field private c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/SdkAdEvent;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method private constructor <init>()V
    .locals 1

    sget-object v0, Lcom/flurry/android/SdkAdLog;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/SdkAdLog;
    .locals 3

    :try_start_0
    new-instance v2, Lcom/flurry/android/SdkAdLog;

    invoke-direct {v2}, Lcom/flurry/android/SdkAdLog;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->a:J

    :goto_0
    iput-wide v0, v2, Lcom/flurry/android/SdkAdLog;->a:J

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->b:Ljava/lang/CharSequence;

    :goto_1
    iput-object v0, v2, Lcom/flurry/android/SdkAdLog;->b:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->c:Ljava/util/List;

    :goto_2
    iput-object v0, v2, Lcom/flurry/android/SdkAdLog;->c:Ljava/util/List;

    return-object v2

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/SdkAdLog$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/SdkAdLog$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/SdkAdLog$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->build()Lcom/flurry/android/SdkAdLog;

    move-result-object v0

    return-object v0
.end method

.method public clearAdLogGUID()Lcom/flurry/android/SdkAdLog$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->b:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearSdkAdEvents()Lcom/flurry/android/SdkAdLog$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->c:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearSessionId()Lcom/flurry/android/SdkAdLog$Builder;
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public getAdLogGUID()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->b:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getSdkAdEvents()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/SdkAdEvent;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->c:Ljava/util/List;

    return-object v0
.end method

.method public getSessionId()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/SdkAdLog$Builder;->a:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public hasAdLogGUID()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasSdkAdEvents()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasSessionId()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setAdLogGUID(Ljava/lang/CharSequence;)Lcom/flurry/android/SdkAdLog$Builder;
    .locals 2

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/SdkAdLog$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/SdkAdLog$Builder;->b:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public setSdkAdEvents(Ljava/util/List;)Lcom/flurry/android/SdkAdLog$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/SdkAdEvent;",
            ">;)",
            "Lcom/flurry/android/SdkAdLog$Builder;"
        }
    .end annotation

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/SdkAdLog$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/SdkAdLog$Builder;->c:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setSessionId(J)Lcom/flurry/android/SdkAdLog$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/SdkAdLog$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/SdkAdLog$Builder;->a:J

    invoke-virtual {p0}, Lcom/flurry/android/SdkAdLog$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
