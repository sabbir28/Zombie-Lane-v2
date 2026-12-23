.class public Lcom/dchoc/idead/servlets/ServletsManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_REQUESTS_CAPACITY:I = 0x10

.field public static final INITIAL_RESPONSES_CAPACITY:I = 0x10

.field private static smRequests:Ljava/util/Vector;

.field private static smResponses:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRequest(Lcom/dchoc/idead/servlets/ServletRequest;)V
    .locals 1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smRequests:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static init()V
    .locals 2

    const/16 v1, 0x10

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smRequests:Ljava/util/Vector;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smResponses:Ljava/util/Vector;

    return-void
.end method

.method public static logicUpdate(I)I
    .locals 2

    sget-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smResponses:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smResponses:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->firstElement()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/servlets/ServletRequest;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/ServletRequest;->processResponse()V

    sget-object v1, Lcom/dchoc/idead/servlets/ServletsManager;->smResponses:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public static processRequest(Lcom/dchoc/idead/servlets/ServletRequest;)V
    .locals 1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smResponses:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0
.end method

.method public static removeRequest(Lcom/dchoc/idead/servlets/ServletRequest;)V
    .locals 1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/idead/servlets/ServletsManager;->smRequests:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    goto :goto_0
.end method
