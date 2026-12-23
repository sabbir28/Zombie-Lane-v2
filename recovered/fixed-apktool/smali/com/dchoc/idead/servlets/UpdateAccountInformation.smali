.class public Lcom/dchoc/idead/servlets/UpdateAccountInformation;
.super Lcom/dchoc/idead/servlets/ServletRequest;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "UpdateAccountInformation"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequest;-><init>(Ljava/lang/String;Z)V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public init(Lcom/dchoc/toolkit/DChocByteArray;Lcom/dchoc/toolkit/DChocByteArray;Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;->clearParameters()V

    if-eqz p1, :cond_0

    const-string v0, "avatar"

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/idead/network/Base64;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    if-eqz p2, :cond_1

    const-string v0, "gamefield"

    invoke-virtual {p2}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/idead/network/Base64;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    if-eqz p3, :cond_2

    const-string v0, "missions"

    invoke-virtual {p3}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/idead/network/Base64;->encode([B)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method
