.class public final enum Lcom/dchoc/AllJoynService$HostChannelState;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/AllJoynService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "HostChannelState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/AllJoynService$HostChannelState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/AllJoynService$HostChannelState;

.field public static final enum ADVERTISED:Lcom/dchoc/AllJoynService$HostChannelState;

.field public static final enum BOUND:Lcom/dchoc/AllJoynService$HostChannelState;

.field public static final enum CONNECTED:Lcom/dchoc/AllJoynService$HostChannelState;

.field public static final enum IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

.field public static final enum NAMED:Lcom/dchoc/AllJoynService$HostChannelState;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v6, 0x4

    const/4 v5, 0x3

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/AllJoynService$HostChannelState;

    const-string v1, "IDLE"

    invoke-direct {v0, v1, v2}, Lcom/dchoc/AllJoynService$HostChannelState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

    new-instance v0, Lcom/dchoc/AllJoynService$HostChannelState;

    const-string v1, "NAMED"

    invoke-direct {v0, v1, v3}, Lcom/dchoc/AllJoynService$HostChannelState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->NAMED:Lcom/dchoc/AllJoynService$HostChannelState;

    new-instance v0, Lcom/dchoc/AllJoynService$HostChannelState;

    const-string v1, "BOUND"

    invoke-direct {v0, v1, v4}, Lcom/dchoc/AllJoynService$HostChannelState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->BOUND:Lcom/dchoc/AllJoynService$HostChannelState;

    new-instance v0, Lcom/dchoc/AllJoynService$HostChannelState;

    const-string v1, "ADVERTISED"

    invoke-direct {v0, v1, v5}, Lcom/dchoc/AllJoynService$HostChannelState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->ADVERTISED:Lcom/dchoc/AllJoynService$HostChannelState;

    new-instance v0, Lcom/dchoc/AllJoynService$HostChannelState;

    const-string v1, "CONNECTED"

    invoke-direct {v0, v1, v6}, Lcom/dchoc/AllJoynService$HostChannelState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->CONNECTED:Lcom/dchoc/AllJoynService$HostChannelState;

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/dchoc/AllJoynService$HostChannelState;

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->IDLE:Lcom/dchoc/AllJoynService$HostChannelState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->NAMED:Lcom/dchoc/AllJoynService$HostChannelState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->BOUND:Lcom/dchoc/AllJoynService$HostChannelState;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->ADVERTISED:Lcom/dchoc/AllJoynService$HostChannelState;

    aput-object v1, v0, v5

    sget-object v1, Lcom/dchoc/AllJoynService$HostChannelState;->CONNECTED:Lcom/dchoc/AllJoynService$HostChannelState;

    aput-object v1, v0, v6

    sput-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->$VALUES:[Lcom/dchoc/AllJoynService$HostChannelState;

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

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/AllJoynService$HostChannelState;
    .locals 1

    const-class v0, Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/AllJoynService$HostChannelState;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/AllJoynService$HostChannelState;
    .locals 1

    sget-object v0, Lcom/dchoc/AllJoynService$HostChannelState;->$VALUES:[Lcom/dchoc/AllJoynService$HostChannelState;

    invoke-virtual {v0}, [Lcom/dchoc/AllJoynService$HostChannelState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/AllJoynService$HostChannelState;

    return-object v0
.end method
