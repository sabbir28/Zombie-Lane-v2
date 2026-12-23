.class public final enum Lcom/dchoc/amagicbox/Constants$Env;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "Env"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$Env;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$Env;

.field public static final enum DEV:Lcom/dchoc/amagicbox/Constants$Env;

.field public static final enum PROD:Lcom/dchoc/amagicbox/Constants$Env;

.field public static final enum STAGE:Lcom/dchoc/amagicbox/Constants$Env;


# instance fields
.field private id:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/amagicbox/Constants$Env;

    const-string v1, "DEV"

    invoke-direct {v0, v1, v2, v2}, Lcom/dchoc/amagicbox/Constants$Env;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Env;->DEV:Lcom/dchoc/amagicbox/Constants$Env;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$Env;

    const-string v1, "STAGE"

    invoke-direct {v0, v1, v3, v3}, Lcom/dchoc/amagicbox/Constants$Env;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Env;->STAGE:Lcom/dchoc/amagicbox/Constants$Env;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$Env;

    const-string v1, "PROD"

    invoke-direct {v0, v1, v4, v4}, Lcom/dchoc/amagicbox/Constants$Env;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Env;->PROD:Lcom/dchoc/amagicbox/Constants$Env;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$Env;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Env;->DEV:Lcom/dchoc/amagicbox/Constants$Env;

    aput-object v1, v0, v2

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Env;->STAGE:Lcom/dchoc/amagicbox/Constants$Env;

    aput-object v1, v0, v3

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Env;->PROD:Lcom/dchoc/amagicbox/Constants$Env;

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/amagicbox/Constants$Env;->$VALUES:[Lcom/dchoc/amagicbox/Constants$Env;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/dchoc/amagicbox/Constants$Env;->id:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$Env;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$Env;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$Env;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$Env;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$Env;->$VALUES:[Lcom/dchoc/amagicbox/Constants$Env;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$Env;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$Env;

    return-object v0
.end method


# virtual methods
.method public getId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/Constants$Env;->id:I

    return v0
.end method
