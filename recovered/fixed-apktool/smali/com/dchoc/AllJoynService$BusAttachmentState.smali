.class public final enum Lcom/dchoc/AllJoynService$BusAttachmentState;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/AllJoynService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "BusAttachmentState"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/AllJoynService$BusAttachmentState;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/AllJoynService$BusAttachmentState;

.field public static final enum CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

.field public static final enum DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

.field public static final enum DISCOVERING:Lcom/dchoc/AllJoynService$BusAttachmentState;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/AllJoynService$BusAttachmentState;

    const-string v1, "DISCONNECTED"

    invoke-direct {v0, v1, v2}, Lcom/dchoc/AllJoynService$BusAttachmentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    new-instance v0, Lcom/dchoc/AllJoynService$BusAttachmentState;

    const-string v1, "CONNECTED"

    invoke-direct {v0, v1, v3}, Lcom/dchoc/AllJoynService$BusAttachmentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    new-instance v0, Lcom/dchoc/AllJoynService$BusAttachmentState;

    const-string v1, "DISCOVERING"

    invoke-direct {v0, v1, v4}, Lcom/dchoc/AllJoynService$BusAttachmentState;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCOVERING:Lcom/dchoc/AllJoynService$BusAttachmentState;

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/dchoc/AllJoynService$BusAttachmentState;

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    aput-object v1, v0, v2

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->CONNECTED:Lcom/dchoc/AllJoynService$BusAttachmentState;

    aput-object v1, v0, v3

    sget-object v1, Lcom/dchoc/AllJoynService$BusAttachmentState;->DISCOVERING:Lcom/dchoc/AllJoynService$BusAttachmentState;

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->$VALUES:[Lcom/dchoc/AllJoynService$BusAttachmentState;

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

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/AllJoynService$BusAttachmentState;
    .locals 1

    const-class v0, Lcom/dchoc/AllJoynService$BusAttachmentState;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/AllJoynService$BusAttachmentState;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/AllJoynService$BusAttachmentState;
    .locals 1

    sget-object v0, Lcom/dchoc/AllJoynService$BusAttachmentState;->$VALUES:[Lcom/dchoc/AllJoynService$BusAttachmentState;

    invoke-virtual {v0}, [Lcom/dchoc/AllJoynService$BusAttachmentState;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/AllJoynService$BusAttachmentState;

    return-object v0
.end method
