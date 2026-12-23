.class public interface abstract Lcom/dchoc/toolkit/IWcrmParams;
.super Ljava/lang/Object;


# static fields
.field public static final APPLICATION_FRIENDS_TOTAL:I = 0x14

.field public static final CAMPAIGN_CHANNEL:I = 0x1a

.field public static final CAMPAIGN_SOURCE:I = 0x19

.field public static final FRIENDS_TOTAL:I = 0x13

.field public static final GAME_CURRENCY_BALANCE:I = 0xb

.field public static final GAME_CURRENCY_DELTA:I = 0xa

.field public static final GAME_CURRENCY_TOTAL:I = 0xc

.field public static final IS_BOOKMARKED:I = 0x16

.field public static final IS_FAN:I = 0x15

.field public static final LEVEL:I = 0x6

.field public static final OTHER_USER_ID:I = 0x0

.field public static final P1:I = 0x1

.field public static final P2:I = 0x2

.field public static final P3:I = 0x3

.field public static final P4:I = 0x4

.field public static final P5:I = 0x5

.field public static final PAID_CURRENCY_BALANCE:I = 0xe

.field public static final PAID_CURRENCY_DELTA:I = 0xd

.field public static final PAID_CURRENCY_TOTAL:I = 0xf

.field public static final PARENT_EVENT_ID:I = 0x1e

.field public static final PRODUCT:I = 0x17

.field public static final PRODUCT_DETAIL:I = 0x18

.field public static final REAL_CURRENCY_BALANCE:I = 0x11

.field public static final REAL_CURRENCY_DELTA:I = 0x10

.field public static final REAL_CURRENCY_TOTAL:I = 0x12

.field public static final RESOURCE_1_BALANCE:I = 0x8

.field public static final RESOURCE_1_DELTA:I = 0x7

.field public static final RESOURCE_1_TOTAL:I = 0x9

.field public static final SESSION_ACCUMULATED_TIME:I = 0x1d

.field public static final SESSION_DURATION:I = 0x1c

.field public static final SESSION_ID:I = 0x1b

.field public static final SUPPORTED_PARAMS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/16 v0, 0x1e

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "other_user_id"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "p1"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "p2"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "p3"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "p4"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "p5"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "level"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "resource_1_delta"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "resource_1_balance"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "resource_1_total"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "game_currency_delta"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "game_currency_balance"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "game_currency_total"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "paid_currency_delta"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "paid_currency_balance"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "paid_currency_total"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "real_currency_delta"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "real_currency_balance"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "real_currency_total"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "friends_total"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "application_friends_total"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "is_fan"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "is_bookmarked"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "product"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "product_detail"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "campaign_source"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "campaign_channel"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string/jumbo v2, "session_id"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string/jumbo v2, "session_duration"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string/jumbo v2, "session_accumulated_time"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/toolkit/IWcrmParams;->SUPPORTED_PARAMS:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public abstract getParamString()Ljava/lang/String;
.end method

.method public abstract setValue(ILjava/lang/String;)V
.end method
