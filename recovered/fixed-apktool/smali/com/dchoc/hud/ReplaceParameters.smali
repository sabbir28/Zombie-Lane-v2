.class public Lcom/dchoc/hud/ReplaceParameters;
.super Ljava/lang/Object;


# static fields
.field private static smReplace1:[Ljava/lang/String;

.field private static smReplace2:[Ljava/lang/String;

.field private static smReplace3:[Ljava/lang/String;


# instance fields
.field private mParameter1:Ljava/lang/String;

.field private mParameter2:Ljava/lang/String;

.field private mParameter3:Ljava/lang/String;

.field private mParameterCount:B

.field private mParameterId1:S

.field private mParameterId2:S

.field private mParameterId3:S


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/hud/ReplaceParameters;->smReplace1:[Ljava/lang/String;

    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/hud/ReplaceParameters;->smReplace2:[Ljava/lang/String;

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/hud/ReplaceParameters;->smReplace3:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-direct {p0}, Lcom/dchoc/hud/ReplaceParameters;->clear()V

    return-void
.end method

.method private clear()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, -0x1

    iput-object v1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    iput-object v1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter2:Ljava/lang/String;

    iput-object v1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter3:Ljava/lang/String;

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId1:S

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId2:S

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId3:S

    const/4 v0, 0x1

    iput-byte v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    return-void
.end method


# virtual methods
.method public constructText(I)Ljava/lang/String;
    .locals 6

    const/4 v5, 0x2

    const/4 v4, 0x0

    const/4 v1, -0x1

    const/4 v3, 0x1

    iget-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId1:S

    if-eq v0, v1, :cond_0

    iget-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId1:S

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    :cond_0
    iget-byte v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    if-le v0, v3, :cond_1

    iget-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId2:S

    if-eq v0, v1, :cond_1

    iget-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId2:S

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter2:Ljava/lang/String;

    :cond_1
    iget-byte v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    if-le v0, v5, :cond_2

    iget-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId3:S

    if-eq v0, v1, :cond_2

    iget-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId3:S

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter3:Ljava/lang/String;

    :cond_2
    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_3
    iget-byte v1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    if-le v1, v5, :cond_4

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace3:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    aput-object v2, v1, v4

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace3:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter2:Ljava/lang/String;

    aput-object v2, v1, v3

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace3:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter3:Ljava/lang/String;

    aput-object v2, v1, v5

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace3:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_4
    iget-byte v1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    if-le v1, v3, :cond_5

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace2:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    aput-object v2, v1, v4

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace2:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter2:Ljava/lang/String;

    aput-object v2, v1, v3

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace2:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_5
    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace1:[Ljava/lang/String;

    iget-object v2, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    aput-object v2, v1, v4

    sget-object v1, Lcom/dchoc/hud/ReplaceParameters;->smReplace1:[Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public init(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/hud/ReplaceParameters;->clear()V

    iput-object p1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    int-to-short v0, p2

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId1:S

    const/4 v0, 0x1

    iput-byte v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    return-void
.end method

.method public init(Ljava/lang/String;ILjava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/hud/ReplaceParameters;->clear()V

    iput-object p1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    int-to-short v0, p2

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId1:S

    iput-object p3, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter2:Ljava/lang/String;

    int-to-short v0, p4

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId2:S

    const/4 v0, 0x2

    iput-byte v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    return-void
.end method

.method public init(Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/hud/ReplaceParameters;->clear()V

    iput-object p1, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter1:Ljava/lang/String;

    int-to-short v0, p2

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId1:S

    iput-object p3, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter2:Ljava/lang/String;

    int-to-short v0, p4

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId2:S

    iput-object p5, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameter3:Ljava/lang/String;

    int-to-short v0, p6

    iput-short v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterId3:S

    const/4 v0, 0x3

    iput-byte v0, p0, Lcom/dchoc/hud/ReplaceParameters;->mParameterCount:B

    return-void
.end method
