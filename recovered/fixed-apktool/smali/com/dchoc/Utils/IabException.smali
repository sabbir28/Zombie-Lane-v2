.class public Lcom/dchoc/Utils/IabException;
.super Ljava/lang/Exception;


# instance fields
.field mResult:Lcom/dchoc/Utils/IabResult;


# direct methods
.method public constructor <init>(ILjava/lang/String;)V
    .locals 1

    new-instance v0, Lcom/dchoc/Utils/IabResult;

    invoke-direct {v0, p1, p2}, Lcom/dchoc/Utils/IabResult;-><init>(ILjava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/dchoc/Utils/IabException;-><init>(Lcom/dchoc/Utils/IabResult;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/String;Ljava/lang/Exception;)V
    .locals 1

    new-instance v0, Lcom/dchoc/Utils/IabResult;

    invoke-direct {v0, p1, p2}, Lcom/dchoc/Utils/IabResult;-><init>(ILjava/lang/String;)V

    invoke-direct {p0, v0, p3}, Lcom/dchoc/Utils/IabException;-><init>(Lcom/dchoc/Utils/IabResult;Ljava/lang/Exception;)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/Utils/IabResult;)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/dchoc/Utils/IabException;-><init>(Lcom/dchoc/Utils/IabResult;Ljava/lang/Exception;)V

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/Utils/IabResult;Ljava/lang/Exception;)V
    .locals 1

    invoke-virtual {p1}, Lcom/dchoc/Utils/IabResult;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0, p2}, Ljava/lang/Exception;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    iput-object p1, p0, Lcom/dchoc/Utils/IabException;->mResult:Lcom/dchoc/Utils/IabResult;

    return-void
.end method


# virtual methods
.method public getResult()Lcom/dchoc/Utils/IabResult;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/Utils/IabException;->mResult:Lcom/dchoc/Utils/IabResult;

    return-object v0
.end method
