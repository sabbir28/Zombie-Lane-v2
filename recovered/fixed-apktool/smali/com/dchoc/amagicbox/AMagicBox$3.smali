.class synthetic Lcom/dchoc/amagicbox/AMagicBox$3;
.super Ljava/lang/Object;
.source "AMagicBox.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/amagicbox/AMagicBox;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

.field static final synthetic $SwitchMap$com$dchoc$amagicbox$Constants$Service:[I

.field static final synthetic $SwitchMap$com$dchoc$amagicbox$FederalJob$Command:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    invoke-static {}, Lcom/dchoc/amagicbox/FederalJob$Command;->values()[Lcom/dchoc/amagicbox/FederalJob$Command;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$FederalJob$Command:[I

    :try_start_0
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$FederalJob$Command:[I

    sget-object v1, Lcom/dchoc/amagicbox/FederalJob$Command;->START_SESSION:Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/FederalJob$Command;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_6

    :goto_0
    :try_start_1
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$FederalJob$Command:[I

    sget-object v1, Lcom/dchoc/amagicbox/FederalJob$Command;->TRACK_PURCHASE:Lcom/dchoc/amagicbox/FederalJob$Command;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/FederalJob$Command;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_5

    :goto_1
    invoke-static {}, Lcom/dchoc/amagicbox/Constants$Service;->values()[Lcom/dchoc/amagicbox/Constants$Service;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Service:[I

    :try_start_2
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Service:[I

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Service;->CRM:Lcom/dchoc/amagicbox/Constants$Service;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$Service;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_4

    :goto_2
    :try_start_3
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Service:[I

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Service;->FEDERAL:Lcom/dchoc/amagicbox/Constants$Service;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$Service;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :goto_3
    invoke-static {}, Lcom/dchoc/amagicbox/Constants$Env;->values()[Lcom/dchoc/amagicbox/Constants$Env;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

    :try_start_4
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Env;->DEV:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$Env;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_2

    :goto_4
    :try_start_5
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Env;->STAGE:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$Env;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_1

    :goto_5
    :try_start_6
    sget-object v0, Lcom/dchoc/amagicbox/AMagicBox$3;->$SwitchMap$com$dchoc$amagicbox$Constants$Env:[I

    sget-object v1, Lcom/dchoc/amagicbox/Constants$Env;->PROD:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-virtual {v1}, Lcom/dchoc/amagicbox/Constants$Env;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_6
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6 .. :try_end_6} :catch_0

    :goto_6
    return-void

    :catch_0
    move-exception v0

    goto :goto_6

    :catch_1
    move-exception v0

    goto :goto_5

    :catch_2
    move-exception v0

    goto :goto_4

    :catch_3
    move-exception v0

    goto :goto_3

    :catch_4
    move-exception v0

    goto :goto_2

    :catch_5
    move-exception v0

    goto :goto_1

    :catch_6
    move-exception v0

    goto :goto_0
.end method
