.class public Lcom/fortumo/android/PaymentRequestBuilder;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/PaymentRequest;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/fortumo/android/PaymentRequest;

    invoke-direct {v0}, Lcom/fortumo/android/PaymentRequest;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    return-void
.end method


# virtual methods
.method public build()Lcom/fortumo/android/PaymentRequest;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iget-boolean v0, v0, Lcom/fortumo/android/PaymentRequest;->a:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iget-object v0, v0, Lcom/fortumo/android/PaymentRequest;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Product name is empty or invalid. Please specify a valid product name for non-consumable item by calling setProductName()."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-static {}, Lcom/fortumo/android/er;->a()Lcom/fortumo/android/er;

    move-result-object v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iget-object v0, v0, Lcom/fortumo/android/PaymentRequest;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iget-object v0, v0, Lcom/fortumo/android/PaymentRequest;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "No valid serviceId/appSecret found in bundled resources. You probably want to specify service manually by calling setService(String, String)"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    return-object v0
.end method

.method public setConsumable(Z)Lcom/fortumo/android/PaymentRequestBuilder;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iput-boolean p1, v0, Lcom/fortumo/android/PaymentRequest;->a:Z

    return-object p0
.end method

.method public setCreditsMultiplier(D)Lcom/fortumo/android/PaymentRequestBuilder;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iput-wide p1, v0, Lcom/fortumo/android/PaymentRequest;->e:D

    return-object p0
.end method

.method public setDisplayString(Ljava/lang/String;)Lcom/fortumo/android/PaymentRequestBuilder;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iput-object p1, v0, Lcom/fortumo/android/PaymentRequest;->b:Ljava/lang/String;

    return-object p0
.end method

.method public setProductName(Ljava/lang/String;)Lcom/fortumo/android/PaymentRequestBuilder;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    invoke-static {p1}, Lcom/fortumo/android/dg;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fortumo/android/PaymentRequest;->c:Ljava/lang/String;

    return-object p0
.end method

.method public setService(Ljava/lang/String;Ljava/lang/String;)Lcom/fortumo/android/PaymentRequestBuilder;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iput-object p1, v0, Lcom/fortumo/android/PaymentRequest;->f:Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    iput-object p2, v0, Lcom/fortumo/android/PaymentRequest;->g:Ljava/lang/String;

    return-object p0
.end method

.method public setSku(Ljava/lang/String;)Lcom/fortumo/android/PaymentRequestBuilder;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/PaymentRequestBuilder;->a:Lcom/fortumo/android/PaymentRequest;

    invoke-static {p1}, Lcom/fortumo/android/dg;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/fortumo/android/PaymentRequest;->d:Ljava/lang/String;

    return-object p0
.end method
