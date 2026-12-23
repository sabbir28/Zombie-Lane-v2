.class public Lcom/dchoc/idead/servlets/UpdateDeviceToken;
.super Lcom/dchoc/idead/servlets/ServletRequest;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-string v0, "UpdateDeviceToken"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequest;-><init>(Ljava/lang/String;Z)V

    const-string v0, "pid"

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/servlets/UpdateDeviceToken;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "device_token"

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/servlets/UpdateDeviceToken;->addParameter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "UpdateDeviceToken: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method
