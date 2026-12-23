.class public final enum Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FederalPaymentStatus"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

.field public static final enum CANCELLED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

.field public static final enum CAPTURED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

.field public static final enum FAILED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

.field public static final enum FORCE_REVERSED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

.field public static final enum INITIATED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;


# instance fields
.field private final value:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    const-string v1, "INITIATED"

    const-string v2, "initiated"

    invoke-direct {v0, v1, v3, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->INITIATED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    const-string v1, "CAPTURED"

    const-string v2, "captured"

    invoke-direct {v0, v1, v4, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->CAPTURED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    const-string v1, "CANCELLED"

    const-string v2, "cancelled"

    invoke-direct {v0, v1, v5, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->CANCELLED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    const-string v1, "FAILED"

    const-string v2, "failed"

    invoke-direct {v0, v1, v6, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->FAILED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    const-string v1, "FORCE_REVERSED"

    const-string v2, "force_reversed"

    invoke-direct {v0, v1, v7, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->FORCE_REVERSED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->INITIATED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    aput-object v1, v0, v3

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->CAPTURED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->CANCELLED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    aput-object v1, v0, v5

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->FAILED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    aput-object v1, v0, v6

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->FORCE_REVERSED:Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    aput-object v1, v0, v7

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->$VALUES:[Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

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

    iput-object p3, p0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->value:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->$VALUES:[Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;

    return-object v0
.end method


# virtual methods
.method public getValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;->value:Ljava/lang/String;

    return-object v0
.end method
