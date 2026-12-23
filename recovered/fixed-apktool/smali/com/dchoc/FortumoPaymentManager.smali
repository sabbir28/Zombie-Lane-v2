.class public Lcom/dchoc/FortumoPaymentManager;
.super Lcom/fortumo/android/PaymentActivity;


# static fields
.field public static final PAYMENT_CANCELLED:I = 0xb

.field public static final PAYMENT_FAILED:I = 0x16

.field public static final PAYMENT_PENDING:I = 0x21

.field public static final PAYMENT_SUCCESS:I = 0x2c


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/PaymentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    invoke-super {p0, p1}, Lcom/fortumo/android/PaymentActivity;->onCreate(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string/jumbo v1, "serviceId"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "inAppSecret"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->getIntent()Landroid/content/Intent;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v2

    const-string/jumbo v3, "type"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcom/fortumo/android/PaymentRequestBuilder;

    invoke-direct {v3}, Lcom/fortumo/android/PaymentRequestBuilder;-><init>()V

    invoke-virtual {v3, v0, v1}, Lcom/fortumo/android/PaymentRequestBuilder;->setService(Ljava/lang/String;Ljava/lang/String;)Lcom/fortumo/android/PaymentRequestBuilder;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentRequestBuilder;->setConsumable(Z)Lcom/fortumo/android/PaymentRequestBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/fortumo/android/PaymentRequestBuilder;->setDisplayString(Ljava/lang/String;)Lcom/fortumo/android/PaymentRequestBuilder;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/PaymentRequestBuilder;->build()Lcom/fortumo/android/PaymentRequest;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/dchoc/FortumoPaymentManager;->makePayment(Lcom/fortumo/android/PaymentRequest;)V

    return-void
.end method

.method protected onPaymentCanceled(Lcom/fortumo/android/PaymentResponse;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/16 v1, 0xb

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/FortumoPaymentManager;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->finish()V

    invoke-super {p0, p1}, Lcom/fortumo/android/PaymentActivity;->onPaymentCanceled(Lcom/fortumo/android/PaymentResponse;)V

    return-void
.end method

.method protected onPaymentFailed(Lcom/fortumo/android/PaymentResponse;)V
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "messageId"

    invoke-virtual {p1}, Lcom/fortumo/android/PaymentResponse;->getMessageId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/16 v1, 0x16

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/FortumoPaymentManager;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->finish()V

    invoke-super {p0, p1}, Lcom/fortumo/android/PaymentActivity;->onPaymentFailed(Lcom/fortumo/android/PaymentResponse;)V

    return-void
.end method

.method protected onPaymentPending(Lcom/fortumo/android/PaymentResponse;)V
    .locals 2

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const/16 v1, 0x21

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/FortumoPaymentManager;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->finish()V

    invoke-super {p0, p1}, Lcom/fortumo/android/PaymentActivity;->onPaymentPending(Lcom/fortumo/android/PaymentResponse;)V

    return-void
.end method

.method protected onPaymentSuccess(Lcom/fortumo/android/PaymentResponse;)V
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "messageId"

    invoke-virtual {p1}, Lcom/fortumo/android/PaymentResponse;->getMessageId()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const/16 v1, 0x2c

    invoke-virtual {p0, v1, v0}, Lcom/dchoc/FortumoPaymentManager;->setResult(ILandroid/content/Intent;)V

    invoke-virtual {p0}, Lcom/dchoc/FortumoPaymentManager;->finish()V

    invoke-super {p0, p1}, Lcom/fortumo/android/PaymentActivity;->onPaymentSuccess(Lcom/fortumo/android/PaymentResponse;)V

    return-void
.end method
