.class public final enum Lcom/dchoc/amagicbox/Constants$UserAction;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "UserAction"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$UserAction;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum APP_INSTALL_INSTALLED:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum APP_INSTALL_VIEWED:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum ON_CLIENT:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

.field public static final enum VIEWED:Lcom/dchoc/amagicbox/Constants$UserAction;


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

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "APP_INSTALL_VIEWED"

    const-string v2, "Viewed"

    invoke-direct {v0, v1, v4, v2}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->APP_INSTALL_VIEWED:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "APP_INSTALL_INSTALLED"

    const-string v2, "Installed"

    invoke-direct {v0, v1, v5, v2}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->APP_INSTALL_INSTALLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "ON_CLIENT"

    const-string v2, "OnClient"

    invoke-direct {v0, v1, v6, v2}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->ON_CLIENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "STARTED"

    const-string v2, "Started"

    invoke-direct {v0, v1, v7, v2}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "CANCELLED"

    const-string v2, "Cancelled"

    invoke-direct {v0, v1, v8, v2}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "CONFIRMED"

    const/4 v2, 0x5

    const-string v3, "Confirmed"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "SENT"

    const/4 v2, 0x6

    const-string v3, "Sent"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "CLICKED"

    const/4 v2, 0x7

    const-string v3, "Clicked"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    const-string v1, "VIEWED"

    const/16 v2, 0x8

    const-string v3, "Viewed"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$UserAction;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->VIEWED:Lcom/dchoc/amagicbox/Constants$UserAction;

    const/16 v0, 0x9

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$UserAction;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->APP_INSTALL_VIEWED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->APP_INSTALL_INSTALLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v1, v0, v5

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->ON_CLIENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v1, v0, v6

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v1, v0, v7

    sget-object v1, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->VIEWED:Lcom/dchoc/amagicbox/Constants$UserAction;

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->$VALUES:[Lcom/dchoc/amagicbox/Constants$UserAction;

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

    iput-object p3, p0, Lcom/dchoc/amagicbox/Constants$UserAction;->id:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$UserAction;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$UserAction;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$UserAction;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$UserAction;->$VALUES:[Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$UserAction;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$UserAction;

    return-object v0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/Constants$UserAction;->id:Ljava/lang/String;

    return-object v0
.end method
