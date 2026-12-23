.class public final enum Lcom/dchoc/amagicbox/Constants$Service;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Service"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$Service;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$Service;

.field public static final enum CRM:Lcom/dchoc/amagicbox/Constants$Service;

.field public static final enum FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/amagicbox/Constants$Service;

    const-string v1, "CRM"

    invoke-direct {v0, v1, v2}, Lcom/dchoc/amagicbox/Constants$Service;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$Service;

    const-string v1, "FEDERAL"

    invoke-direct {v0, v1, v3}, Lcom/dchoc/amagicbox/Constants$Service;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$Service;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    aput-object v1, v0, v2

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    aput-object v1, v0, v3

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Service;->$VALUES:[Lcom/dchoc/amagicbox/Constants$Service;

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

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$Service;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$Service;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$Service;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$Service;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$Service;->$VALUES:[Lcom/dchoc/amagicbox/Constants$Service;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$Service;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$Service;

    return-object v0
.end method
