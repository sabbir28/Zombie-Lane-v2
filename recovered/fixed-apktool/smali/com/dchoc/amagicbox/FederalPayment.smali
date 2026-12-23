.class public Lcom/dchoc/amagicbox/FederalPayment;
.super Ljava/lang/Object;
.source "FederalPayment.java"


# instance fields
.field private amount:I

.field private createdAt:J

.field private currencyCode:Ljava/lang/String;

.field private gameCurrencyId:I

.field private paymentType:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

.field private realPrice:D

.field private transactionId:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/amagicbox/FederalPayment;->paymentType:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    iput-object p2, p0, Lcom/dchoc/amagicbox/FederalPayment;->transactionId:Ljava/lang/String;

    iput p3, p0, Lcom/dchoc/amagicbox/FederalPayment;->amount:I

    iput-wide p5, p0, Lcom/dchoc/amagicbox/FederalPayment;->realPrice:D

    iput-wide p8, p0, Lcom/dchoc/amagicbox/FederalPayment;->createdAt:J

    iput-object p7, p0, Lcom/dchoc/amagicbox/FederalPayment;->currencyCode:Ljava/lang/String;

    iput p4, p0, Lcom/dchoc/amagicbox/FederalPayment;->gameCurrencyId:I

    return-void
.end method


# virtual methods
.method public getAmount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->amount:I

    return v0
.end method

.method public getCreatedAt()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->createdAt:J

    return-wide v0
.end method

.method public getCurrencyCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->currencyCode:Ljava/lang/String;

    return-object v0
.end method

.method public getGameCurrencyId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->gameCurrencyId:I

    return v0
.end method

.method public getPaymentType()Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->paymentType:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    return-object v0
.end method

.method public getRealPrice()D
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->realPrice:D

    return-wide v0
.end method

.method public getTransactionId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->transactionId:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "FederalPayment [paymentType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->paymentType:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", transactionId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->transactionId:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", amount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->amount:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", realPrice="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->realPrice:D

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", createdAt="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->createdAt:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currencyCode="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->currencyCode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", currencyId="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget v1, p0, Lcom/dchoc/amagicbox/FederalPayment;->gameCurrencyId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public validate()Z
    .locals 4

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->transactionId:Ljava/lang/String;

    invoke-static {v0}, Lcom/dchoc/amagicbox/Utils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->amount:I

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->realPrice:D

    const-wide/16 v2, 0x0

    cmpg-double v0, v0, v2

    if-lez v0, :cond_0

    iget-wide v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->createdAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->currencyCode:Ljava/lang/String;

    invoke-static {v0}, Lcom/dchoc/amagicbox/Utils;->isEmptyOrNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/dchoc/amagicbox/FederalPayment;->gameCurrencyId:I

    if-gtz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x1

    goto :goto_0
.end method
