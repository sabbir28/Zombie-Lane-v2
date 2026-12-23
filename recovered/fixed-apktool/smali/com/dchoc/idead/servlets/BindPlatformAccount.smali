.class public Lcom/dchoc/idead/servlets/BindPlatformAccount;
.super Lcom/dchoc/idead/servlets/ServletRequest;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "BindPlatformAccount"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequest;-><init>(Ljava/lang/String;Z)V

    const-string v0, "pid"

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/servlets/BindPlatformAccount;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "puid"

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/servlets/BindPlatformAccount;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "name"

    invoke-virtual {p0, v0, p3}, Lcom/dchoc/idead/servlets/BindPlatformAccount;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
