.class public Lcom/dchoc/toolkit/ProductResponse;
.super Ljava/lang/Object;


# instance fields
.field private products:[Lcom/dchoc/toolkit/Product;

.field private success:Z


# direct methods
.method public constructor <init>([Lcom/dchoc/toolkit/Product;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/ProductResponse;->products:[Lcom/dchoc/toolkit/Product;

    iput-boolean p2, p0, Lcom/dchoc/toolkit/ProductResponse;->success:Z

    return-void
.end method


# virtual methods
.method public getProducts()[Lcom/dchoc/toolkit/Product;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/ProductResponse;->products:[Lcom/dchoc/toolkit/Product;

    return-object v0
.end method

.method public isSuccess()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/ProductResponse;->success:Z

    return v0
.end method
