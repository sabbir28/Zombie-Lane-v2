.class public abstract Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;
.super Lcom/flurry/org/apache/avro/data/RecordBuilderBase;
.source "SpecificErrorBuilderBase.java"

# interfaces
.implements Lcom/flurry/org/apache/avro/data/ErrorBuilder;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Lcom/flurry/org/apache/avro/specific/SpecificExceptionBase;",
        ">",
        "Lcom/flurry/org/apache/avro/data/RecordBuilderBase",
        "<TT;>;",
        "Lcom/flurry/org/apache/avro/data/ErrorBuilder",
        "<TT;>;"
    }
.end annotation


# instance fields
.field private cause:Ljava/lang/Throwable;

.field private errorConstructor:Ljava/lang/reflect/Constructor;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/reflect/Constructor",
            "<TT;>;"
        }
    .end annotation
.end field

.field private hasCause:Z

.field private hasValue:Z

.field private value:Ljava/lang/Object;


# direct methods
.method protected constructor <init>(Lcom/flurry/org/apache/avro/Schema;)V
    .locals 1

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase",
            "<TT;>;)V"
        }
    .end annotation

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/data/RecordBuilderBase;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    iget-object v0, p1, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->errorConstructor:Ljava/lang/reflect/Constructor;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->errorConstructor:Ljava/lang/reflect/Constructor;

    iget-object v0, p1, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->value:Ljava/lang/Object;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->value:Ljava/lang/Object;

    iget-boolean v0, p1, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasValue:Z

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasValue:Z

    iget-object v0, p1, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->cause:Ljava/lang/Throwable;

    iput-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->cause:Ljava/lang/Throwable;

    iget-boolean v0, p1, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasCause:Z

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasCause:Z

    return-void
.end method

.method protected constructor <init>(Lcom/flurry/org/apache/avro/specific/SpecificExceptionBase;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/specific/SpecificExceptionBase;->getSchema()Lcom/flurry/org/apache/avro/Schema;

    move-result-object v2

    invoke-static {}, Lcom/flurry/org/apache/avro/specific/SpecificData;->get()Lcom/flurry/org/apache/avro/specific/SpecificData;

    move-result-object v3

    invoke-direct {p0, v2, v3}, Lcom/flurry/org/apache/avro/data/RecordBuilderBase;-><init>(Lcom/flurry/org/apache/avro/Schema;Lcom/flurry/org/apache/avro/generic/GenericData;)V

    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/specific/SpecificExceptionBase;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0, v1}, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->setValue(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;

    :cond_0
    invoke-virtual {p1}, Lcom/flurry/org/apache/avro/specific/SpecificExceptionBase;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->setCause(Ljava/lang/Throwable;)Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;

    :cond_1
    return-void
.end method


# virtual methods
.method public bridge synthetic clearCause()Lcom/flurry/org/apache/avro/data/ErrorBuilder;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->clearCause()Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;

    move-result-object v0

    return-object v0
.end method

.method public clearCause()Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase",
            "<TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->cause:Ljava/lang/Throwable;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasCause:Z

    return-object p0
.end method

.method public bridge synthetic clearValue()Lcom/flurry/org/apache/avro/data/ErrorBuilder;
    .locals 1

    invoke-virtual {p0}, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->clearValue()Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;

    move-result-object v0

    return-object v0
.end method

.method public clearValue()Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase",
            "<TT;>;"
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->value:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasValue:Z

    return-object p0
.end method

.method public getCause()Ljava/lang/Throwable;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->cause:Ljava/lang/Throwable;

    return-object v0
.end method

.method public getValue()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->value:Ljava/lang/Object;

    return-object v0
.end method

.method public hasCause()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasCause:Z

    return v0
.end method

.method public hasValue()Z
    .locals 1

    iget-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasValue:Z

    return v0
.end method

.method public bridge synthetic setCause(Ljava/lang/Throwable;)Lcom/flurry/org/apache/avro/data/ErrorBuilder;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->setCause(Ljava/lang/Throwable;)Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;

    move-result-object v0

    return-object v0
.end method

.method public setCause(Ljava/lang/Throwable;)Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Throwable;",
            ")",
            "Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase",
            "<TT;>;"
        }
    .end annotation

    iput-object p1, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->cause:Ljava/lang/Throwable;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasCause:Z

    return-object p0
.end method

.method public bridge synthetic setValue(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/data/ErrorBuilder;
    .locals 1

    invoke-virtual {p0, p1}, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->setValue(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;

    move-result-object v0

    return-object v0
.end method

.method public setValue(Ljava/lang/Object;)Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")",
            "Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase",
            "<TT;>;"
        }
    .end annotation

    iput-object p1, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->value:Ljava/lang/Object;

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/flurry/org/apache/avro/specific/SpecificErrorBuilderBase;->hasValue:Z

    return-object p0
.end method
