.class public final enum Lcom/dchoc/amagicbox/FederalJob$Command;
.super Ljava/lang/Enum;
.source "FederalJob.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/FederalJob;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Command"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/FederalJob$Command;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/FederalJob$Command;

.field public static final enum START_SESSION:Lcom/dchoc/amagicbox/FederalJob$Command;

.field public static final enum TRACK_PURCHASE:Lcom/dchoc/amagicbox/FederalJob$Command;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/amagicbox/FederalJob$Command;

    const-string v1, "START_SESSION"

    invoke-direct {v0, v1, v2}, Lcom/dchoc/amagicbox/FederalJob$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/amagicbox/FederalJob$Command;->START_SESSION:Lcom/dchoc/amagicbox/FederalJob$Command;

    new-instance v0, Lcom/dchoc/amagicbox/FederalJob$Command;

    const-string v1, "TRACK_PURCHASE"

    invoke-direct {v0, v1, v3}, Lcom/dchoc/amagicbox/FederalJob$Command;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/amagicbox/FederalJob$Command;->TRACK_PURCHASE:Lcom/dchoc/amagicbox/FederalJob$Command;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/dchoc/amagicbox/FederalJob$Command;

    sget-object v1, Lcom/dchoc/amagicbox/FederalJob$Command;->START_SESSION:Lcom/dchoc/amagicbox/FederalJob$Command;

    aput-object v1, v0, v2

    sget-object v1, Lcom/dchoc/amagicbox/FederalJob$Command;->TRACK_PURCHASE:Lcom/dchoc/amagicbox/FederalJob$Command;

    aput-object v1, v0, v3

    sput-object v0, Lcom/dchoc/amagicbox/FederalJob$Command;->$VALUES:[Lcom/dchoc/amagicbox/FederalJob$Command;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/FederalJob$Command;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/FederalJob$Command;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/FederalJob$Command;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/FederalJob$Command;->$VALUES:[Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/FederalJob$Command;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/FederalJob$Command;

    return-object v0
.end method
