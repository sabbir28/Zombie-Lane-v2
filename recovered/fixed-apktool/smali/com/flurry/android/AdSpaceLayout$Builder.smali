.class public Lcom/flurry/android/AdSpaceLayout$Builder;
.super Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;
.source "SourceFile"

# interfaces
.implements Lcom/flurry/org/apache/avro/data/RecordBuilder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase",
        "<",
        "Lcom/flurry/android/AdSpaceLayout;",
        ">;",
        "Lcom/flurry/org/apache/avro/data/RecordBuilder",
        "<",
        "Lcom/flurry/android/AdSpaceLayout;",
        ">;"
    }
.end annotation


# instance fields
.field private a:I

.field private b:I

.field private c:Ljava/lang/CharSequence;

.field private d:Ljava/lang/CharSequence;

.field private e:Ljava/lang/CharSequence;


# direct methods
.method private constructor <init>()V
    .locals 1

    sget-object v0, Lcom/flurry/android/AdSpaceLayout;->SCHEMA$:Lcom/flurry/org/apache/avro/Schema;

    invoke-direct {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificRecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;)V

    return-void
.end method


# virtual methods
.method public build()Lcom/flurry/android/AdSpaceLayout;
    .locals 3

    :try_start_0
    new-instance v1, Lcom/flurry/android/AdSpaceLayout;

    invoke-direct {v1}, Lcom/flurry/android/AdSpaceLayout;-><init>()V

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x0

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->a:I

    :goto_0
    iput v0, v1, Lcom/flurry/android/AdSpaceLayout;->a:I

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x1

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->b:I

    :goto_1
    iput v0, v1, Lcom/flurry/android/AdSpaceLayout;->b:I

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x2

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->c:Ljava/lang/CharSequence;

    :goto_2
    iput-object v0, v1, Lcom/flurry/android/AdSpaceLayout;->c:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x3

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->d:Ljava/lang/CharSequence;

    :goto_3
    iput-object v0, v1, Lcom/flurry/android/AdSpaceLayout;->d:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v2, 0x4

    aget-boolean v0, v0, v2

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->e:Ljava/lang/CharSequence;

    :goto_4
    iput-object v0, v1, Lcom/flurry/android/AdSpaceLayout;->e:Ljava/lang/CharSequence;

    return-object v1

    :cond_0
    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdSpaceLayout$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdSpaceLayout$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x2

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdSpaceLayout$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_2

    :cond_3
    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x3

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdSpaceLayout$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    goto :goto_3

    :cond_4
    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    const/4 v2, 0x4

    aget-object v0, v0, v2

    invoke-virtual {p0, v0}, Lcom/flurry/android/AdSpaceLayout$Builder;->defaultValue(Lcom/flurry/org/apache/avro/Schema$Field;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    new-instance v1, Lcom/flurry/org/apache/avro/AvroRuntimeException;

    invoke-direct {v1, v0}, Lcom/flurry/org/apache/avro/AvroRuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public bridge synthetic build()Ljava/lang/Object;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->build()Lcom/flurry/android/AdSpaceLayout;

    move-result-object v0

    return-object v0
.end method

.method public clearAdHeight()Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearAdWidth()Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 2

    const/4 v1, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v1, v0, v1

    return-object p0
.end method

.method public clearAlignment()Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->e:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearFix()Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->c:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public clearFormat()Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->d:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    aput-boolean v2, v0, v1

    return-object p0
.end method

.method public getAdHeight()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getAdWidth()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0
.end method

.method public getAlignment()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->e:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getFix()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->c:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public getFormat()Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->d:Ljava/lang/CharSequence;

    return-object v0
.end method

.method public hasAdHeight()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAdWidth()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x0

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasAlignment()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x4

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasFix()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x2

    aget-boolean v0, v0, v1

    return v0
.end method

.method public hasFormat()Z
    .locals 2

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x3

    aget-boolean v0, v0, v1

    return v0
.end method

.method public setAdHeight(I)Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v2, 0x1

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdSpaceLayout$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->b:I

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    aput-boolean v2, v0, v2

    return-object p0
.end method

.method public setAdWidth(I)Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/flurry/android/AdSpaceLayout$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput p1, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->a:I

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setAlignment(Ljava/lang/CharSequence;)Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v2, 0x4

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdSpaceLayout$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->e:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setFix(Ljava/lang/CharSequence;)Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v2, 0x2

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdSpaceLayout$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->c:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method

.method public setFormat(Ljava/lang/CharSequence;)Lcom/flurry/android/AdSpaceLayout$Builder;
    .locals 3

    const/4 v2, 0x3

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fields()[Lcom/flurry/org/apache/avro/Schema$Field;

    move-result-object v0

    aget-object v0, v0, v2

    invoke-virtual {p0, v0, p1}, Lcom/flurry/android/AdSpaceLayout$Builder;->validate(Lcom/flurry/org/apache/avro/Schema$Field;Ljava/lang/Object;)V

    iput-object p1, p0, Lcom/flurry/android/AdSpaceLayout$Builder;->d:Ljava/lang/CharSequence;

    invoke-virtual {p0}, Lcom/flurry/android/AdSpaceLayout$Builder;->fieldSetFlags()[Z

    move-result-object v0

    const/4 v1, 0x1

    aput-boolean v1, v0, v2

    return-object p0
.end method
