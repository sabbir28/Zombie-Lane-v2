.class public abstract Lcom/fortumo/android/PaymentActivity;
.super Landroid/app/Activity;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .locals 3

    invoke-virtual {p0, p1}, Lcom/fortumo/android/PaymentActivity;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "Required permission \"%s\" is NOT granted."

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v1, v2

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    :cond_0
    return-void
.end method


# virtual methods
.method protected final makePayment(Lcom/fortumo/android/PaymentRequest;)V
    .locals 4

    const-string v0, "Starting payment. Fortumo in-app library v7.2 build 330"

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;)I

    new-instance v1, Landroid/content/Intent;

    const-class v0, Lcom/fortumo/android/FortumoActivity;

    invoke-direct {v1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-boolean v0, p1, Lcom/fortumo/android/PaymentRequest;->a:Z

    if-nez v0, :cond_0

    iget-object v0, p1, Lcom/fortumo/android/PaymentRequest;->c:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Payment is non-consumable but no valid product name was specified."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    const-string v0, "android.permission.INTERNET"

    invoke-direct {p0, v0}, Lcom/fortumo/android/PaymentActivity;->a(Ljava/lang/String;)V

    const-string v0, "android.permission.ACCESS_NETWORK_STATE"

    invoke-direct {p0, v0}, Lcom/fortumo/android/PaymentActivity;->a(Ljava/lang/String;)V

    const-string v0, "android.permission.READ_PHONE_STATE"

    invoke-direct {p0, v0}, Lcom/fortumo/android/PaymentActivity;->a(Ljava/lang/String;)V

    const-string v0, "android.permission.RECEIVE_SMS"

    invoke-direct {p0, v0}, Lcom/fortumo/android/PaymentActivity;->a(Ljava/lang/String;)V

    const-string v0, "android.permission.SEND_SMS"

    invoke-direct {p0, v0}, Lcom/fortumo/android/PaymentActivity;->a(Ljava/lang/String;)V

    const-string v0, "com.fortumo.android.extra.DISPLAY_STRING"

    iget-object v2, p1, Lcom/fortumo/android/PaymentRequest;->b:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "com.fortumo.android.extra.PRODUCT_NAME"

    iget-object v2, p1, Lcom/fortumo/android/PaymentRequest;->c:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "com.fortumo.android.extra.PRODUCT_ID"

    iget-object v2, p1, Lcom/fortumo/android/PaymentRequest;->d:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "com.fortumo.android.extra.PRODUCT_TYPE"

    iget-boolean v0, p1, Lcom/fortumo/android/PaymentRequest;->a:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "com.fortumo.android.extra.CREDITS_MULT"

    iget-wide v2, p1, Lcom/fortumo/android/PaymentRequest;->e:D

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;D)Landroid/content/Intent;

    iget-object v0, p1, Lcom/fortumo/android/PaymentRequest;->f:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p1, Lcom/fortumo/android/PaymentRequest;->g:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.fortumo.android.extra.SERVICE_ID"

    iget-object v2, p1, Lcom/fortumo/android/PaymentRequest;->f:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "com.fortumo.android.extra.APP_SECRET"

    iget-object v2, p1, Lcom/fortumo/android/PaymentRequest;->g:Ljava/lang/String;

    invoke-virtual {v1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_1
    const v0, 0x39447

    invoke-virtual {p0, v1, v0}, Lcom/fortumo/android/PaymentActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    :cond_2
    const/4 v0, 0x1

    goto :goto_0
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    const v0, 0x39447

    if-ne p1, v0, :cond_3

    if-nez p3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_0
    new-instance v0, Lcom/fortumo/android/PaymentResponse;

    invoke-direct {v0}, Lcom/fortumo/android/PaymentResponse;-><init>()V

    const-string v1, "com.fortumo.android.result.MESSAGEID"

    const-wide/16 v2, -0x1

    invoke-virtual {p3, v1, v2, v3}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Lcom/fortumo/android/PaymentResponse;->a(J)V

    const-string v1, "com.fortumo.android.result.BILLINGSTATUS"

    const/4 v2, 0x0

    invoke-virtual {p3, v1, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->a(I)V

    const-string v1, "com.fortumo.android.result.PRODUCT_NAME"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->a(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.SKU"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->i(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.PAYMENT_CODE"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->b(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.USER_ID"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->c(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.SERVICE_ID"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->d(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.CREDIT_AMOUNT"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->f(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.CREDIT_NAME"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->e(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.PRICE_AMOUNT"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->h(Ljava/lang/String;)V

    const-string v1, "com.fortumo.android.result.PRICE_CURRENCY"

    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/PaymentResponse;->g(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Payment result: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Lcom/fortumo/android/PaymentResponse;->getBillingStatus()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    if-nez p2, :cond_2

    invoke-virtual {p0, v0}, Lcom/fortumo/android/PaymentActivity;->onPaymentCanceled(Lcom/fortumo/android/PaymentResponse;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    goto/16 :goto_0

    :cond_2
    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    :try_start_1
    invoke-virtual {v0}, Lcom/fortumo/android/PaymentResponse;->getBillingStatus()I

    move-result v1

    packed-switch v1, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    invoke-virtual {p0, v0}, Lcom/fortumo/android/PaymentActivity;->onPaymentPending(Lcom/fortumo/android/PaymentResponse;)V

    goto/16 :goto_0

    :pswitch_1
    invoke-virtual {p0, v0}, Lcom/fortumo/android/PaymentActivity;->onPaymentSuccess(Lcom/fortumo/android/PaymentResponse;)V

    goto/16 :goto_0

    :pswitch_2
    invoke-virtual {p0, v0}, Lcom/fortumo/android/PaymentActivity;->onPaymentFailed(Lcom/fortumo/android/PaymentResponse;)V

    goto/16 :goto_0

    :cond_3
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method protected onPaymentCanceled(Lcom/fortumo/android/PaymentResponse;)V
    .locals 0

    return-void
.end method

.method protected onPaymentFailed(Lcom/fortumo/android/PaymentResponse;)V
    .locals 0

    return-void
.end method

.method protected onPaymentPending(Lcom/fortumo/android/PaymentResponse;)V
    .locals 0

    return-void
.end method

.method protected onPaymentSuccess(Lcom/fortumo/android/PaymentResponse;)V
    .locals 0

    return-void
.end method
