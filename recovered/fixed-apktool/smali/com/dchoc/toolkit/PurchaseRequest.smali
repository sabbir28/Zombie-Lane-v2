.class public Lcom/dchoc/toolkit/PurchaseRequest;
.super Ljava/lang/Object;


# instance fields
.field private product:Lcom/dchoc/toolkit/Product;

.field private quantity:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/Product;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/PurchaseRequest;->product:Lcom/dchoc/toolkit/Product;

    iput p2, p0, Lcom/dchoc/toolkit/PurchaseRequest;->quantity:I

    return-void
.end method


# virtual methods
.method public getProduct()Lcom/dchoc/toolkit/Product;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/PurchaseRequest;->product:Lcom/dchoc/toolkit/Product;

    return-object v0
.end method

.method public getQuantity()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/PurchaseRequest;->quantity:I

    return v0
.end method
