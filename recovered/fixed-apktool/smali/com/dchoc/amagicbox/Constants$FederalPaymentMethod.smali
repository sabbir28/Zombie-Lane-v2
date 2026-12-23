.class public final enum Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FederalPaymentMethod"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum BOKU:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum CREDIT_CARD:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum FACEBOOK_CREDITS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum GOOGLE_IN_APP_PURCHASE:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum GREE_COIN:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum HI5_COINS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum MOBIUS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum OFFERPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum PAYPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum SPIL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum SUPERREWARDS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum SUPERSONIC_ADS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum SUPERSONIC_ADS_ADS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum THREE_UK:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum TRIALPAY:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field public static final enum WILD_TANGENT:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;


# instance fields
.field private final value:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/16 v8, 0x10

    const/16 v7, 0x8

    const/4 v6, 0x4

    const/4 v5, 0x2

    const/4 v4, 0x1

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "CREDIT_CARD"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v4}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->CREDIT_CARD:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "BOKU"

    invoke-direct {v0, v1, v4, v5}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->BOKU:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "PAYPAL"

    invoke-direct {v0, v1, v5, v6}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->PAYPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "OFFERPAL"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2, v7}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->OFFERPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "SUPERREWARDS"

    invoke-direct {v0, v1, v6, v8}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SUPERREWARDS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "TRIALPAY"

    const/4 v2, 0x5

    const/16 v3, 0x20

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->TRIALPAY:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "FACEBOOK_CREDITS"

    const/4 v2, 0x6

    const/16 v3, 0x40

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FACEBOOK_CREDITS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "HI5_COINS"

    const/4 v2, 0x7

    const/16 v3, 0x80

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->HI5_COINS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "MOBIUS"

    const/16 v2, 0x100

    invoke-direct {v0, v1, v7, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->MOBIUS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "SUPERSONIC_ADS"

    const/16 v2, 0x9

    const/16 v3, 0x200

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SUPERSONIC_ADS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "THREE_UK"

    const/16 v2, 0xa

    const/16 v3, 0x800

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->THREE_UK:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "FORTUMO"

    const/16 v2, 0xb

    const/16 v3, 0x1000

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "GOOGLE_IN_APP_PURCHASE"

    const/16 v2, 0xc

    const/16 v3, 0x2000

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->GOOGLE_IN_APP_PURCHASE:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "GREE_COIN"

    const/16 v2, 0xd

    const/16 v3, 0x4000

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->GREE_COIN:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "WILD_TANGENT"

    const/16 v2, 0xe

    const v3, 0x8000

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->WILD_TANGENT:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "SUPERSONIC_ADS_ADS"

    const/16 v2, 0xf

    const/high16 v3, 0x10000

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SUPERSONIC_ADS_ADS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const-string v1, "SPIL"

    const/high16 v2, 0x200000

    invoke-direct {v0, v1, v8, v2}, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SPIL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const/16 v0, 0x11

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const/4 v1, 0x0

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->CREDIT_CARD:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->BOKU:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->PAYPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v1, v0, v5

    const/4 v1, 0x3

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->OFFERPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SUPERREWARDS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v1, v0, v6

    const/4 v1, 0x5

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->TRIALPAY:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FACEBOOK_CREDITS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->HI5_COINS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->MOBIUS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v1, v0, v7

    const/16 v1, 0x9

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SUPERSONIC_ADS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->THREE_UK:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->GOOGLE_IN_APP_PURCHASE:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->GREE_COIN:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->WILD_TANGENT:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SUPERSONIC_ADS_ADS:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v2, v0, v1

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->SPIL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    aput-object v1, v0, v8

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->$VALUES:[Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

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

    iput p3, p0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->value:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->$VALUES:[Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    return-object v0
.end method


# virtual methods
.method public getValue()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->value:I

    return v0
.end method
