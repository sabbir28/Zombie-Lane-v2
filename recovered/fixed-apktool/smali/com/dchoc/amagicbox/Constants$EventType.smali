.class public final enum Lcom/dchoc/amagicbox/Constants$EventType;
.super Ljava/lang/Enum;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/Constants;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "EventType"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lcom/dchoc/amagicbox/Constants$EventType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum APP_INSTALLED:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum EARN_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum EARN_PC:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum FEED:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum INVITE:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum LEVEL_UP:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum PURCHASE_GC:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum PURCHASE_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum SESSION_STARTED:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum SPEND_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

.field public static final enum SPEND_PC:Lcom/dchoc/amagicbox/Constants$EventType;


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

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "APP_INSTALLED"

    const-string v2, "App Installed"

    invoke-direct {v0, v1, v4, v2}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->APP_INSTALLED:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "SESSION_STARTED"

    const-string v2, "Session Started"

    invoke-direct {v0, v1, v5, v2}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->SESSION_STARTED:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "SPEND_OTHER"

    const-string v2, "Spend "

    invoke-direct {v0, v1, v6, v2}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "EARN_OTHER"

    const-string v2, "Earn "

    invoke-direct {v0, v1, v7, v2}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "PURCHASE_OTHER"

    const-string v2, "Purchase "

    invoke-direct {v0, v1, v8, v2}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "SPEND_GC"

    const/4 v2, 0x5

    const-string v3, "Spend GC"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "SPEND_PC"

    const/4 v2, 0x6

    const-string v3, "Spend PC"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "EARN_GC"

    const/4 v2, 0x7

    const-string v3, "Earn GC"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "EARN_PC"

    const/16 v2, 0x8

    const-string v3, "Earn PC"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "PURCHASE_GC"

    const/16 v2, 0x9

    const-string v3, "Purchase GC"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "PURCHASE_PC"

    const/16 v2, 0xa

    const-string v3, "Purchase PC"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "LEVEL_UP"

    const/16 v2, 0xb

    const-string v3, "Level Up"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->LEVEL_UP:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "GIFT"

    const/16 v2, 0xc

    const-string v3, "Gift"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "REQUEST"

    const/16 v2, 0xd

    const-string v3, "Request"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "INVITE"

    const/16 v2, 0xe

    const-string v3, "Invite"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->INVITE:Lcom/dchoc/amagicbox/Constants$EventType;

    new-instance v0, Lcom/dchoc/amagicbox/Constants$EventType;

    const-string v1, "FEED"

    const/16 v2, 0xf

    const-string v3, "Feed"

    invoke-direct {v0, v1, v2, v3}, Lcom/dchoc/amagicbox/Constants$EventType;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->FEED:Lcom/dchoc/amagicbox/Constants$EventType;

    const/16 v0, 0x10

    new-array v0, v0, [Lcom/dchoc/amagicbox/Constants$EventType;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventType;->APP_INSTALLED:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v1, v0, v4

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventType;->SESSION_STARTED:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v1, v0, v5

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v1, v0, v6

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v1, v0, v7

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_OTHER:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->SPEND_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->EARN_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_GC:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->LEVEL_UP:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->INVITE:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventType;->FEED:Lcom/dchoc/amagicbox/Constants$EventType;

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->$VALUES:[Lcom/dchoc/amagicbox/Constants$EventType;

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

    iput-object p3, p0, Lcom/dchoc/amagicbox/Constants$EventType;->id:Ljava/lang/String;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/dchoc/amagicbox/Constants$EventType;
    .locals 1

    const-class v0, Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lcom/dchoc/amagicbox/Constants$EventType;

    return-object v0
.end method

.method public static values()[Lcom/dchoc/amagicbox/Constants$EventType;
    .locals 1

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventType;->$VALUES:[Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v0}, [Lcom/dchoc/amagicbox/Constants$EventType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/amagicbox/Constants$EventType;

    return-object v0
.end method


# virtual methods
.method public getId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/Constants$EventType;->id:Ljava/lang/String;

    return-object v0
.end method
