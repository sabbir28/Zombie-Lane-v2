.class public Lcom/fortumo/android/PaymentResponse;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:J

.field private b:I

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:Ljava/lang/String;

.field private f:Ljava/lang/String;

.field private g:Ljava/lang/String;

.field private h:Ljava/lang/String;

.field private i:Ljava/lang/String;

.field private j:Ljava/lang/String;

.field private k:Ljava/lang/String;


# direct methods
.method protected constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/fortumo/android/df;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Lcom/fortumo/android/df;->b()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/fortumo/android/PaymentResponse;->a:J

    invoke-virtual {p1}, Lcom/fortumo/android/df;->f()I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/PaymentResponse;->b:I

    invoke-virtual {p1}, Lcom/fortumo/android/df;->d()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->c:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->A()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->d:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->n()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->i()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->f:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->g()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->g:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->q()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->i:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->p()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->h:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->r()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->j:Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/df;->s()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/PaymentResponse;->k:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected final a(I)V
    .locals 0

    iput p1, p0, Lcom/fortumo/android/PaymentResponse;->b:I

    return-void
.end method

.method protected final a(J)V
    .locals 0

    iput-wide p1, p0, Lcom/fortumo/android/PaymentResponse;->a:J

    return-void
.end method

.method protected final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->c:Ljava/lang/String;

    return-void
.end method

.method protected final b(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->e:Ljava/lang/String;

    return-void
.end method

.method protected final c(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->f:Ljava/lang/String;

    return-void
.end method

.method protected final d(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->g:Ljava/lang/String;

    return-void
.end method

.method protected final e(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->h:Ljava/lang/String;

    return-void
.end method

.method protected final f(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->i:Ljava/lang/String;

    return-void
.end method

.method protected final g(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->j:Ljava/lang/String;

    return-void
.end method

.method public getBillingStatus()I
    .locals 1

    iget v0, p0, Lcom/fortumo/android/PaymentResponse;->b:I

    return v0
.end method

.method public getCreditAmount()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->i:Ljava/lang/String;

    return-object v0
.end method

.method public getCreditName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->h:Ljava/lang/String;

    return-object v0
.end method

.method public getMessageId()J
    .locals 2

    iget-wide v0, p0, Lcom/fortumo/android/PaymentResponse;->a:J

    return-wide v0
.end method

.method public getPaymentCode()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->e:Ljava/lang/String;

    return-object v0
.end method

.method public getPriceAmount()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->k:Ljava/lang/String;

    return-object v0
.end method

.method public getPriceCurrency()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->j:Ljava/lang/String;

    return-object v0
.end method

.method public getProductName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->c:Ljava/lang/String;

    return-object v0
.end method

.method public getServiceId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->g:Ljava/lang/String;

    return-object v0
.end method

.method public getSku()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->d:Ljava/lang/String;

    return-object v0
.end method

.method public getUserId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/PaymentResponse;->f:Ljava/lang/String;

    return-object v0
.end method

.method protected final h(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->k:Ljava/lang/String;

    return-void
.end method

.method protected final i(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/PaymentResponse;->d:Ljava/lang/String;

    return-void
.end method
