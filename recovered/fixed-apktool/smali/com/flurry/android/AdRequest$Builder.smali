.class public Lcom/flurry/android/AdRequest$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase",
        "<",
        "Lcom/flurry/android/AdRequest;",
        ">;",
        "Lcom/flurry/org/apache/avro/data/RecordBuilder",
        "<",
        "Lcom/flurry/android/AdRequest;",
        ">;"
    }
.end annotation


# instance fields
.field private a:Ljava/lang/CharSequence;

.field private b:Ljava/lang/CharSequence;

.field private c:Ljava/lang/CharSequence;

.field private d:J

.field private e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdReportedId;",
            ">;"
        }
    .end annotation
.end field

.field private f:Lcom/flurry/android/Location;

.field private g:Z

.field private h:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private i:Lcom/flurry/android/AdViewContainer;

.field private j:Ljava/lang/CharSequence;

.field private k:Ljava/lang/CharSequence;

.field private l:Ljava/lang/CharSequence;

.field private m:Ljava/lang/CharSequence;

.field private n:Lcom/flurry/android/TestAds;

.field private o:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation
.end field

.field private p:Z


# direct methods
.method synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/flurry/android/AdRequest$Builder;-><init>(B)V

    return-void
.end method

.method private constructor <init>(B)V
    .locals 1

    sget-object v0, Lcom/flurry/android/AdRequest;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/AdRequest;
    .locals 3

    :try_start_0
    new-instance v2, Lcom/flurry/android/AdRequest;

    invoke-direct {v2}, Lcom/flurry/android/AdRequest;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->a:Ljava/lang/CharSequence;

    :goto_0
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->b:Ljava/lang/CharSequence;

    :goto_1
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->b:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->c:Ljava/lang/CharSequence;

    :goto_2
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->c:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_3

    iget-wide v0, p0, Lcom/flurry/android/AdRequest$Builder;->d:J

    :goto_3
    iput-wide v0, v2, Lcom/flurry/android/AdRequest;->d:J

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->e:Ljava/util/List;

    :goto_4
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->e:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->f:Lcom/flurry/android/Location;

    :goto_5
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->f:Lcom/flurry/android/Location;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Lcom/flurry/android/AdRequest$Builder;->g:Z

    :goto_6
    iput-boolean v0, v2, Lcom/flurry/android/AdRequest;->g:Z

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x7

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->h:Ljava/util/List;

    :goto_7
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->h:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x8

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->i:Lcom/flurry/android/AdViewContainer;

    :goto_8
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->i:Lcom/flurry/android/AdViewContainer;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x9

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_9

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->j:Ljava/lang/CharSequence;

    :goto_9
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->j:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xa

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->k:Ljava/lang/CharSequence;

    :goto_a
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->k:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xb

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->l:Ljava/lang/CharSequence;

    :goto_b
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->l:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xc

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->m:Ljava/lang/CharSequence;

    :goto_c
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->m:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xd

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->n:Lcom/flurry/android/TestAds;

    :goto_d
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->n:Lcom/flurry/android/TestAds;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xe

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->o:Ljava/util/Map;

    :goto_e
    iput-object v0, v2, Lcom/flurry/android/AdRequest;->o:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xf

    aget-boolean v0, v0, v1

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lcom/flurry/android/AdRequest$Builder;->p:Z

    :goto_f
    iput-boolean v0, v2, Lcom/flurry/android/AdRequest;->p:Z

    return-object v2

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x1

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    goto/16 :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto/16 :goto_4

    :cond_5
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/Location;

    goto/16 :goto_5

    :cond_6
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x6

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto/16 :goto_6

    :cond_7
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v1, 0x7

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    goto/16 :goto_7

    :cond_8
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0x8

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/AdViewContainer;

    goto/16 :goto_8

    :cond_9
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0x9

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_9

    :cond_a
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xa

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_a

    :cond_b
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xb

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_b

    :cond_c
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xc

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto/16 :goto_c

    :cond_d
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xd

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/flurry/android/TestAds;

    goto/16 :goto_d

    :cond_e
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xe

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    goto/16 :goto_e

    :cond_f
    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/16 v1, 0xf

    aget-object v0, v0, v1

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdRequest$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    goto/16 :goto_f

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->build()Lcom/flurry/android/AdRequest;

    move-result-object v0

    return-object v0
.end method

.method public clearAdReportedIds()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->e:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearAdSpaceName()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->c:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearAdViewContainer()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->i:Lcom/flurry/android/AdViewContainer;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearAgentVersion()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->b:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearApiKey()Lcom/flurry/android/AdRequest$Builder;
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public clearBindings()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->h:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x7

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearDevicePlatform()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->m:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xc

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearKeywords()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->o:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xe

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearLocale()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->j:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x9

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearLocation()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->f:Lcom/flurry/android/Location;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearOsVersion()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->l:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xb

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearRefresh()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xf

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearSessionId()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearTestAds()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->n:Lcom/flurry/android/TestAds;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xd

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearTestDevice()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearTimezone()Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->k:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xa

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public getAdReportedIds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdReportedId;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->e:Ljava/util/List;

    return-object v0
.end method

.method public getAdSpaceName()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->c:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getAdViewContainer()Lcom/flurry/android/AdViewContainer;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->i:Lcom/flurry/android/AdViewContainer;

    return-object v0
.end method

.method public getAgentVersion()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->b:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getApiKey()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->a:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getBindings()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->h:Ljava/util/List;

    return-object v0
.end method

.method public getDevicePlatform()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->m:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getKeywords()Ljava/util/Map;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->o:Ljava/util/Map;

    return-object v0
.end method

.method public getLocale()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->j:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getLocation()Lcom/flurry/android/Location;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->f:Lcom/flurry/android/Location;

    return-object v0
.end method

.method public getOsVersion()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->l:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getRefresh()Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/AdRequest$Builder;->p:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public getSessionId()Ljava/lang/Long;
    .locals 2

    iget-wide v0, p0, Lcom/flurry/android/AdRequest$Builder;->d:J

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method

.method public getTestAds()Lcom/flurry/android/TestAds;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->n:Lcom/flurry/android/TestAds;

    return-object v0
.end method

.method public getTestDevice()Ljava/lang/Boolean;
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/android/AdRequest$Builder;->g:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0
.end method

.method public getTimezone()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdRequest$Builder;->k:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public hasAdReportedIds()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAdSpaceName()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAdViewContainer()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x8

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAgentVersion()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasApiKey()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasBindings()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x7

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasDevicePlatform()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xc

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasKeywords()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xe

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasLocale()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0x9

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasLocation()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x5

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasOsVersion()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xb

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasRefresh()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xf

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasSessionId()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasTestAds()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xd

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasTestDevice()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x6

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasTimezone()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/16 v1, 0xa

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setAdReportedIds(Ljava/util/List;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/flurry/android/AdReportedId;",
            ">;)",
            "Lcom/flurry/android/AdRequest$Builder;"
        }
    .end annotation

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->e:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setAdSpaceName(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->c:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setAdViewContainer(Lcom/flurry/android/AdViewContainer;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0x8

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->i:Lcom/flurry/android/AdViewContainer;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setAgentVersion(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 2

    const/4 v1, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v1

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->b:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public setApiKey(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->a:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setBindings(Ljava/util/List;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Ljava/lang/Integer;",
            ">;)",
            "Lcom/flurry/android/AdRequest$Builder;"
        }
    .end annotation

    const/4 v2, 0x7

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->h:Ljava/util/List;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setDevicePlatform(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0xc

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->m:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setKeywords(Ljava/util/Map;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map",
            "<",
            "Ljava/lang/CharSequence;",
            "Ljava/lang/CharSequence;",
            ">;)",
            "Lcom/flurry/android/AdRequest$Builder;"
        }
    .end annotation

    const/16 v2, 0xe

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->o:Ljava/util/Map;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setLocale(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0x9

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->j:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setLocation(Lcom/flurry/android/Location;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v2, 0x5

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->f:Lcom/flurry/android/Location;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setOsVersion(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0xb

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->l:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setRefresh(Z)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0xf

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/flurry/android/AdRequest$Builder;->p:Z

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setSessionId(J)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-wide p1, p0, Lcom/flurry/android/AdRequest$Builder;->d:J

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setTestAds(Lcom/flurry/android/TestAds;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0xd

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->n:Lcom/flurry/android/TestAds;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setTestDevice(Z)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/4 v2, 0x6

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-boolean p1, p0, Lcom/flurry/android/AdRequest$Builder;->g:Z

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setTimezone(Ljava/lang/CharSequence;)Lcom/flurry/android/AdRequest$Builder;
    .locals 3

    const/16 v2, 0xa

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdRequest$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdRequest$Builder;->k:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdRequest$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
