.class public Lcom/dchoc/amagicbox/FederalJob;
.super Ljava/lang/Object;
.source "FederalJob.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/amagicbox/FederalJob$Command;
    }
.end annotation


# instance fields
.field private command:Lcom/dchoc/amagicbox/FederalJob$Command;

.field private jsonInput:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getCommand()Lcom/dchoc/amagicbox/FederalJob$Command;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalJob;->command:Lcom/dchoc/amagicbox/FederalJob$Command;

    return-object v0
.end method

.method public getJsonInput()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalJob;->jsonInput:Ljava/lang/String;

    return-object v0
.end method

.method public setCommand(Lcom/dchoc/amagicbox/FederalJob$Command;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/amagicbox/FederalJob;->command:Lcom/dchoc/amagicbox/FederalJob$Command;

    return-void
.end method

.method public setJsonInput(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/amagicbox/FederalJob;->jsonInput:Ljava/lang/String;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FederalJob [command="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/amagicbox/FederalJob;->command:Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", jsonInput="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/amagicbox/FederalJob;->jsonInput:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
