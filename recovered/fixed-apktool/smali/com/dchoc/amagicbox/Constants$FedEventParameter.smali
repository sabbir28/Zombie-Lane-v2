.class public final enum Lcom/dchoc/amagicbox/Constants$FedEventParameter;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "FedEventParameter"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$FedEventParameter;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum AD_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum AMOUNT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum CREATED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum CRM_PROJ_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum CURRENCY_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum GAME_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum HASH:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum KEY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum PAYMENT_TYPE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum PRICE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum PRICE_CURRENCY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum STARTED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

.field public static final enum TRANSACTION_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;


# instance fields
.field private id:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "GAME_ID"

    const-string v2, "game_id"

    invoke-direct {v0, v1, v4, v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->GAME_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "AD_ID"

    const-string v2, "ad_id"

    invoke-direct {v0, v1, v5, v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AD_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "CURRENCY_ID"

    const-string v2, "currency_id"

    invoke-direct {v0, v1, v6, v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CURRENCY_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "PAYMENT_TYPE"

    const-string v2, "payment_type"

    invoke-direct {v0, v1, v7, v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PAYMENT_TYPE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "TRANSACTION_ID"

    const-string/jumbo v2, "transaction_id"

    invoke-direct {v0, v1, v8, v2}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->TRANSACTION_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "AMOUNT"

    const/4 v2, 0x5

    const-string v3, "amount"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AMOUNT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "PRICE"

    const/4 v2, 0x6

    const-string v3, "price"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PRICE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "CREATED_AT"

    const/4 v2, 0x7

    const-string v3, "created_at"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CREATED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "PRICE_CURRENCY"

    const/16 v2, 0x8

    const-string v3, "price_currency"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PRICE_CURRENCY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "HASH"

    const/16 v2, 0x9

    const-string v3, "hash"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->HASH:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "STARTED_AT"

    const/16 v2, 0xa

    const-string/jumbo v3, "start_at"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->STARTED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "CRM_PROJ_ID"

    const/16 v2, 0xb

    const-string v3, "crm_proj_id"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CRM_PROJ_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const-string v1, "KEY"

    const/16 v2, 0xc

    const-string v3, "key"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$FedEventParameter;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->KEY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    const/16 v0, 0xd

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->GAME_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AD_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v1, v0, v5

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CURRENCY_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v1, v0, v6

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PAYMENT_TYPE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v1, v0, v7

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->TRANSACTION_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->AMOUNT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PRICE:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CREATED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->PRICE_CURRENCY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->HASH:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->STARTED_AT:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->CRM_PROJ_ID:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->KEY:Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->$VALUES:[Lcom/dchoc/amagicbox/Constants$FedEventParameter;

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

    iput-object p3, p0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->id:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$FedEventParameter;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$FedEventParameter;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->$VALUES:[Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$FedEventParameter;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$FedEventParameter;

    return-object v0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/Constants$FedEventParameter;->id:Ljava/lang/String;

    return-object v0
.end method
