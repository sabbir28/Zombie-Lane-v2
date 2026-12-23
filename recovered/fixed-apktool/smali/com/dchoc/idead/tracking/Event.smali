.class public Lcom/dchoc/idead/tracking/Event;
.super Ljava/lang/Object;


# static fields
.field public static final CRM_APP_ID:I = 0x2d

.field private static final CRM_ENV_CONSTANTS:[I

.field public static final CRM_P_ID:I = 0x4

.field private static final ENVIRONMENT_DEVELOPMENT:I = 0x0

.field private static final ENVIRONMENT_PRODUCTION:I = 0x2

.field private static final ENVIRONMENT_STAGING:I = 0x1

.field public static final PARAMS_COUNT:I = 0x24

.field public static final PARAM_1:I = 0x18

.field public static final PARAM_2:I = 0x19

.field public static final PARAM_3:I = 0x1a

.field public static final PARAM_4:I = 0x1b

.field public static final PARAM_5:I = 0x1c

.field public static final PARAM_APP_FRIENDS:I = 0x14

.field public static final PARAM_APP_ID:I = 0x3

.field public static final PARAM_APP_NEIGHBORS:I = 0x15

.field public static final PARAM_APP_UID:I = 0x4

.field public static final PARAM_CLIENT_IP:I = 0x10

.field public static final PARAM_ENV:I = 0x0

.field public static final PARAM_FRIENDS:I = 0x13

.field public static final PARAM_GC_BALANCE:I = 0x1f

.field public static final PARAM_GC_DELTA:I = 0x1e

.field public static final PARAM_GROUP:I = 0x7

.field public static final PARAM_IS_FAN:I = 0x16

.field public static final PARAM_LEVEL:I = 0x5

.field public static final PARAM_PC_BALANCE:I = 0x21

.field public static final PARAM_PC_DELTA:I = 0x20

.field public static final PARAM_PRODUCT:I = 0x11

.field public static final PARAM_PRODUCT_DETAIL:I = 0x12

.field public static final PARAM_P_ID:I = 0x1

.field public static final PARAM_P_UID:I = 0x2

.field public static final PARAM_RC_DELTA:I = 0x22

.field public static final PARAM_RECIPIENT_P_UIDS:I = 0x23

.field public static final PARAM_REF:I = 0xb

.field public static final PARAM_REF_APP_ID:I = 0xe

.field public static final PARAM_REF_APP_UID:I = 0xf

.field public static final PARAM_REF_P_ID:I = 0xc

.field public static final PARAM_REF_P_UID:I = 0xd

.field public static final PARAM_SESSION_COUNT:I = 0x6

.field public static final PARAM_SRC:I = 0xa

.field public static final PARAM_TYPE:I = 0x8

.field public static final PARAM_USER_ACTION:I = 0x9

.field public static final PARAM_VALUE:I = 0x17

.field public static final PARAM_VERSION:I = 0x1d

.field private static smAmountOfNeighbors:Lcom/dchoc/idead/tracking/TrackingParameter;

.field private static smAppIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

.field private static smAppUIdPatameter:Lcom/dchoc/idead/tracking/TrackingParameter;

.field public static smCrmEnv:I

.field private static smEnvParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

.field private static smInitialized:Z

.field private static smLevelParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

.field private static smPIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

.field private static smPUIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

.field private static smParameterNames:[Ljava/lang/String;

.field private static smSessionCountParameter:Lcom/dchoc/idead/tracking/TrackingParameter;


# instance fields
.field private mGroup:Ljava/lang/String;

.field private mName:Ljava/lang/String;

.field private mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

.field private mType:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const/4 v4, 0x3

    const/4 v3, 0x0

    new-array v0, v4, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->CRM_ENV_CONSTANTS:[I

    sput v3, Lcom/dchoc/idead/tracking/Event;->smCrmEnv:I

    const/16 v0, 0x24

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "env"

    aput-object v1, v0, v3

    const/4 v1, 0x1

    const-string v2, "p_id"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "p_uid"

    aput-object v2, v0, v1

    const-string v1, "app_id"

    aput-object v1, v0, v4

    const/4 v1, 0x4

    const-string v2, "app_uid"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "level"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string/jumbo v2, "session_count"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "group"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string/jumbo v2, "type"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string/jumbo v2, "user_action"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string/jumbo v2, "src"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "ref"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "ref_p_id"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "ref_p_uid"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "ref_app_id"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "ref_app_uid"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "client_ip"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "product"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "product_detail"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "friends"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "app_friends"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "app_neighbors"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "is_fan"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string/jumbo v2, "value"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "param_1"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "param_2"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "param_3"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "param_4"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "param_5"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string/jumbo v2, "version"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "game_currency_delta"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "game_currency_balance"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "paid_currency_delta"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "paid_currency_balance"

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "real_currency_delta"

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "recipient_p_uids"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    sput-boolean v3, Lcom/dchoc/idead/tracking/Event;->smInitialized:Z

    return-void

    :array_0
    .array-data 4
        0x0
        0x1
        0x2
    .end array-data
.end method

.method public constructor <init>(III)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x24

    new-array v0, v0, [Lcom/dchoc/idead/tracking/TrackingParameter;

    iput-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/tracking/Event;->setGroup(I)V

    invoke-virtual {p0, p2}, Lcom/dchoc/idead/tracking/Event;->setType(I)V

    const/4 v0, -0x1

    if-eq p3, v0, :cond_0

    invoke-virtual {p0, p3}, Lcom/dchoc/idead/tracking/Event;->setAction(I)V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-static {v0}, Lcom/dchoc/idead/tracking/Event;->getRequiredParameters([Lcom/dchoc/idead/tracking/TrackingParameter;)V

    return-void
.end method

.method public static close()V
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/tracking/Event;->smInitialized:Z

    if-eqz v0, :cond_0

    :cond_0
    return-void
.end method

.method public static getRequiredParameters([Lcom/dchoc/idead/tracking/TrackingParameter;)V
    .locals 8

    const/4 v7, 0x5

    const/4 v6, 0x3

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/4 v3, 0x4

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smLevelParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v1, v1, v4

    sget v2, Lcom/dchoc/idead/tracking/Event;->smCrmEnv:I

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smEnvParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v1, v1, v5

    invoke-direct {v0, v1, v3}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smPIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v1, v1, v6

    const/16 v2, 0x2d

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smAppIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v2, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v2, v2, v3

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lcom/dchoc/idead/tracking/Event;->smAppUIdPatameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    :goto_0
    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v1, v1, v7

    invoke-direct {v0, v1, v4}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smLevelParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    const/4 v2, 0x6

    aget-object v1, v1, v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getSessionCount()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smSessionCountParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    const/16 v2, 0x15

    aget-object v1, v1, v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getAmountOfNeighbors()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smAmountOfNeighbors:Lcom/dchoc/idead/tracking/TrackingParameter;

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tracking/Event;->updateFixedParameters()V

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smEnvParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v0, p0, v4

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smPIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v0, p0, v5

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smAppIdParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v0, p0, v6

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smAppUIdPatameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v0, p0, v3

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smLevelParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v0, p0, v7

    const/4 v0, 0x6

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smSessionCountParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v1, p0, v0

    const/16 v0, 0x15

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smAmountOfNeighbors:Lcom/dchoc/idead/tracking/TrackingParameter;

    aput-object v1, p0, v0

    return-void

    :cond_1
    new-instance v0, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v1, v1, v3

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->getUDID()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/idead/tracking/Event;->smAppUIdPatameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    goto :goto_0
.end method

.method public static initialize()V
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/tracking/Event;->smInitialized:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->getEnvironment()I

    move-result v0

    sput v0, Lcom/dchoc/idead/tracking/Event;->smCrmEnv:I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/tracking/Event;->smInitialized:Z

    :cond_0
    return-void
.end method

.method public static updateFixedParameters()V
    .locals 5

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->getUDID()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getSessionCount()I

    move-result v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getAmountOfNeighbors()I

    move-result v0

    :goto_0
    sget-object v4, Lcom/dchoc/idead/tracking/Event;->smLevelParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-virtual {v4, v3}, Lcom/dchoc/idead/tracking/TrackingParameter;->setValue(I)V

    sget-object v3, Lcom/dchoc/idead/tracking/Event;->smAppUIdPatameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-virtual {v3, v1}, Lcom/dchoc/idead/tracking/TrackingParameter;->setValue(Ljava/lang/String;)V

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smSessionCountParameter:Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->setValue(I)V

    sget-object v1, Lcom/dchoc/idead/tracking/Event;->smAmountOfNeighbors:Lcom/dchoc/idead/tracking/TrackingParameter;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/tracking/TrackingParameter;->setValue(I)V

    return-void

    :cond_0
    move v2, v0

    move v3, v0

    goto :goto_0
.end method


# virtual methods
.method public clearParameters()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/idead/tracking/TrackingParameter;->clear()V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method public getAction()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getGroup()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mGroup:Ljava/lang/String;

    return-object v0
.end method

.method public getParamName(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v0, v0, p1

    return-object v0
.end method

.method public getParamsString()Ljava/lang/String;
    .locals 6

    const-string v1, "Event:"

    const/4 v0, 0x0

    move v5, v0

    move-object v0, v1

    move v1, v5

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getDataType()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ":"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getDataType()I

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getIntValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getStringValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    return-object v0
.end method

.method public getType()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mType:Ljava/lang/String;

    return-object v0
.end method

.method public removeParameter(I)V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    const/4 v1, 0x0

    aput-object v1, v0, p1

    return-void
.end method

.method public setAction(I)V
    .locals 2

    invoke-static {p1}, Lcom/dchoc/idead/tracking/TrackingEvents;->getUserAction(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mName:Ljava/lang/String;

    const/16 v0, 0x9

    iget-object v1, p0, Lcom/dchoc/idead/tracking/Event;->mName:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/Event;->setParameter(ILjava/lang/String;)V

    return-void
.end method

.method public setGroup(I)V
    .locals 2

    invoke-static {p1}, Lcom/dchoc/idead/tracking/TrackingEvents;->getEventGroup(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mGroup:Ljava/lang/String;

    const/4 v0, 0x7

    iget-object v1, p0, Lcom/dchoc/idead/tracking/Event;->mGroup:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/Event;->setParameter(ILjava/lang/String;)V

    return-void
.end method

.method public setParameter(II)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v1, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v2, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-direct {v1, v2, p2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;I)V

    aput-object v1, v0, p1

    return-void
.end method

.method public setParameter(ILjava/lang/String;)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v1, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v2, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-direct {v1, v2, p2}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, p1

    return-void
.end method

.method public setParameterCSV(II)V
    .locals 4

    const/4 v0, -0x1

    if-eq p2, v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    new-instance v1, Lcom/dchoc/idead/tracking/TrackingParameter;

    sget-object v2, Lcom/dchoc/idead/tracking/Event;->smParameterNames:[Ljava/lang/String;

    aget-object v2, v2, p1

    sget-object v3, Lcom/dchoc/toolkit/CsvIDs;->CSV_ID_NAMES:[Ljava/lang/String;

    aget-object v3, v3, p2

    invoke-direct {v1, v2, v3}, Lcom/dchoc/idead/tracking/TrackingParameter;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    aput-object v1, v0, p1

    :cond_0
    return-void
.end method

.method public setType(I)V
    .locals 2

    invoke-static {p1}, Lcom/dchoc/idead/tracking/TrackingEvents;->getEventType(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/tracking/Event;->mType:Ljava/lang/String;

    const/16 v0, 0x8

    iget-object v1, p0, Lcom/dchoc/idead/tracking/Event;->mType:Ljava/lang/String;

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/tracking/Event;->setParameter(ILjava/lang/String;)V

    return-void
.end method

.method public trackEvent()V
    .locals 6

    invoke-static {}, Lcom/dchoc/idead/tracking/Event;->updateFixedParameters()V

    const-string v1, "Event:"

    const/4 v0, 0x0

    move v5, v0

    move-object v0, v1

    move v1, v5

    :goto_0
    iget-object v2, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/tracking/Event;->mParameters:[Lcom/dchoc/idead/tracking/TrackingParameter;

    aget-object v2, v2, v1

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getDataType()I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " :"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getDataType()I

    move-result v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getIntValue()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v2}, Lcom/dchoc/idead/tracking/TrackingParameter;->getStringValue()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    return-void
.end method
