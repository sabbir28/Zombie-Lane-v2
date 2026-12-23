.class synthetic Lcom/dchoc/DCiDead$26;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$dchoc$Consts$PurchaseState:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/dchoc/Consts$PurchaseState;->values()[Lcom/dchoc/Consts$PurchaseState;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/DCiDead$26;->$SwitchMap$com$dchoc$Consts$PurchaseState:[I

    :try_start_0
    sget-object v0, Lcom/dchoc/DCiDead$26;->$SwitchMap$com$dchoc$Consts$PurchaseState:[I

    sget-object v1, Lcom/dchoc/Consts$PurchaseState;->PURCHASED:Lcom/dchoc/Consts$PurchaseState;

    invoke-virtual {v1}, Lcom/dchoc/Consts$PurchaseState;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_2

    :goto_0
    :try_start_1
    sget-object v0, Lcom/dchoc/DCiDead$26;->$SwitchMap$com$dchoc$Consts$PurchaseState:[I

    sget-object v1, Lcom/dchoc/Consts$PurchaseState;->CANCELED:Lcom/dchoc/Consts$PurchaseState;

    invoke-virtual {v1}, Lcom/dchoc/Consts$PurchaseState;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :goto_1
    :try_start_2
    sget-object v0, Lcom/dchoc/DCiDead$26;->$SwitchMap$com$dchoc$Consts$PurchaseState:[I

    sget-object v1, Lcom/dchoc/Consts$PurchaseState;->REFUNDED:Lcom/dchoc/Consts$PurchaseState;

    invoke-virtual {v1}, Lcom/dchoc/Consts$PurchaseState;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_0

    :goto_2
    return-void

    :catch_0
    move-exception v0

    goto :goto_2

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    goto :goto_0
.end method
