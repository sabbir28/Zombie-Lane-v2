.class public Lcom/dchoc/PurchaseObject;
.super Ljava/lang/Object;


# instance fields
.field public itemId:Ljava/lang/String;

.field public itemName:Ljava/lang/String;

.field public itemPrice:D

.field public orderId:Ljava/lang/String;

.field public quantity:J

.field public totalCost:D


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private getItemNameByItemId(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, ""

    return-object v0
.end method

.method private getItemPriceByItemId(Ljava/lang/String;)D
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method


# virtual methods
.method public clearPurchaseInfo()V
    .locals 4

    const-wide/16 v2, 0x0

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/PurchaseObject;->orderId:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/PurchaseObject;->itemId:Ljava/lang/String;

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/PurchaseObject;->quantity:J

    iput-wide v2, p0, Lcom/dchoc/PurchaseObject;->itemPrice:D

    const-string v0, ""

    iput-object v0, p0, Lcom/dchoc/PurchaseObject;->itemName:Ljava/lang/String;

    iput-wide v2, p0, Lcom/dchoc/PurchaseObject;->totalCost:D

    return-void
.end method

.method public collectPurchaseInfo(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 4

    invoke-virtual {p0, p1}, Lcom/dchoc/PurchaseObject;->setOrderId(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lcom/dchoc/PurchaseObject;->setItemId(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Lcom/dchoc/PurchaseObject;->setQuantity(I)V

    invoke-direct {p0, p2}, Lcom/dchoc/PurchaseObject;->getItemPriceByItemId(Ljava/lang/String;)D

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/PurchaseObject;->itemPrice:D

    invoke-direct {p0, p2}, Lcom/dchoc/PurchaseObject;->getItemNameByItemId(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/PurchaseObject;->itemName:Ljava/lang/String;

    iget-wide v0, p0, Lcom/dchoc/PurchaseObject;->itemPrice:D

    int-to-double v2, p3

    mul-double/2addr v0, v2

    iput-wide v0, p0, Lcom/dchoc/PurchaseObject;->totalCost:D

    return-void
.end method

.method public getItemId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/PurchaseObject;->itemId:Ljava/lang/String;

    return-object v0
.end method

.method public getItemName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/PurchaseObject;->itemName:Ljava/lang/String;

    return-object v0
.end method

.method public getItemPrice()D
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/PurchaseObject;->itemPrice:D

    return-wide v0
.end method

.method public getOrderId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/PurchaseObject;->orderId:Ljava/lang/String;

    return-object v0
.end method

.method public getQuantity()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/PurchaseObject;->quantity:J

    return-wide v0
.end method

.method public getTotalCost()D
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/PurchaseObject;->totalCost:D

    return-wide v0
.end method

.method public setItemId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/PurchaseObject;->itemId:Ljava/lang/String;

    return-void
.end method

.method public setOrderId(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/PurchaseObject;->orderId:Ljava/lang/String;

    return-void
.end method

.method public setQuantity(I)V
    .locals 2

    int-to-long v0, p1

    iput-wide v0, p0, Lcom/dchoc/PurchaseObject;->quantity:J

    return-void
.end method
