.class public final enum Lcom/dchoc/amagicbox/Constants$ContentType;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "ContentType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$ContentType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$ContentType;

.field public static final enum ALL:Lcom/dchoc/amagicbox/Constants$ContentType;

.field public static final enum CUSTOM_CONTENT:Lcom/dchoc/amagicbox/Constants$ContentType;

.field public static final enum POPUPS:Lcom/dchoc/amagicbox/Constants$ContentType;


# instance fields
.field private id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/dchoc/amagicbox/Constants$ContentType;

    const-string v1, "ALL"

    const-string v2, "-1"

    invoke-direct {v0, v1, v3, v2}, Lcom/dchoc/amagicbox/Constants$ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$ContentType;->ALL:Lcom/dchoc/amagicbox/Constants$ContentType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$ContentType;

    const-string v1, "POPUPS"

    const-string v2, "1"

    invoke-direct {v0, v1, v4, v2}, Lcom/dchoc/amagicbox/Constants$ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$ContentType;->POPUPS:Lcom/dchoc/amagicbox/Constants$ContentType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$ContentType;

    const-string v1, "CUSTOM_CONTENT"

    const-string v2, "4"

    invoke-direct {v0, v1, v5, v2}, Lcom/dchoc/amagicbox/Constants$ContentType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$ContentType;->CUSTOM_CONTENT:Lcom/dchoc/amagicbox/Constants$ContentType;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$ContentType;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$ContentType;->ALL:Lcom/dchoc/amagicbox/Constants$ContentType;

    aput-object v1, v0, v3

    sget-object v1, Lcom/dchoc/amagicbox/Constants$ContentType;->POPUPS:Lcom/dchoc/amagicbox/Constants$ContentType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/amagicbox/Constants$ContentType;->CUSTOM_CONTENT:Lcom/dchoc/amagicbox/Constants$ContentType;

    aput-object v1, v0, v5

    sput-object v0, Lcom/dchoc/amagicbox/Constants$ContentType;->$VALUES:[Lcom/dchoc/amagicbox/Constants$ContentType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/dchoc/amagicbox/Constants$ContentType;->id:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$ContentType;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$ContentType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$ContentType;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$ContentType;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$ContentType;->$VALUES:[Lcom/dchoc/amagicbox/Constants$ContentType;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$ContentType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$ContentType;

    return-object v0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/Constants$ContentType;->id:Ljava/lang/String;

    return-object v0
.end method
