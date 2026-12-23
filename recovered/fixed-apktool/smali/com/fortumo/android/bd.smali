.class final Lcom/fortumo/android/bd;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/df;

.field private synthetic b:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    iput-object p2, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    const/4 v8, 0x2

    const/4 v7, 0x1

    const/4 v3, 0x0

    iget-object v0, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    if-nez v0, :cond_1

    move v2, v3

    :goto_0
    if-nez v2, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0, v7}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;Z)V

    :cond_0
    :goto_1
    return-void

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->f()I

    move-result v0

    move v2, v0

    goto :goto_0

    :cond_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.fortumo.android.result.BILLINGSTATUS"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.MESSAGEID"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->b()J

    move-result-wide v4

    invoke-virtual {v0, v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.PRODUCT_NAME"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->d()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.SKU"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->A()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.SERVICE_ID"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->g()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.USER_ID"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->i()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.PAYMENT_CODE"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->n()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v1

    if-eqz v1, :cond_3

    if-ne v2, v8, :cond_3

    const-string v1, "com.fortumo.android.result.PRICE_CURRENCY"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->r()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.PRICE_AMOUNT"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->s()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->e()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "com.fortumo.android.result.CREDIT_NAME"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->p()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "com.fortumo.android.result.CREDIT_AMOUNT"

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->q()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_3
    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const/4 v4, -0x1

    invoke-virtual {v1, v4, v0}, Lcom/fortumo/android/FortumoActivity;->setResult(ILandroid/content/Intent;)V

    const/4 v0, 0x0

    iget-object v1, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v1}, Lcom/fortumo/android/df;->e()I

    move-result v1

    if-ne v1, v8, :cond_6

    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v0, v3}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    if-ne v2, v8, :cond_5

    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const-string v1, "getjar_success"

    new-array v4, v3, [Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v8, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->q()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    iget-object v3, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v3}, Lcom/fortumo/android/df;->p()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v7

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    if-eqz v0, :cond_4

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1, v0, v7}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_4
    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->t(Lcom/fortumo/android/FortumoActivity;)V

    if-eq v2, v7, :cond_0

    const/4 v0, 0x3

    if-eq v2, v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoActivity;->finish()V

    goto/16 :goto_1

    :cond_5
    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const-string v1, "getjar_fail"

    new-array v4, v3, [Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v8, [Ljava/lang/Object;

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->q()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v3

    iget-object v3, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v3}, Lcom/fortumo/android/df;->p()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v7

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_6
    packed-switch v2, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const/4 v3, 0x7

    invoke-virtual {v1, v3}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    goto :goto_2

    :pswitch_1
    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v0

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->s(Lcom/fortumo/android/FortumoActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/do;->e()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_8

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v1

    iget-object v4, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v4}, Lcom/fortumo/android/FortumoActivity;->s(Lcom/fortumo/android/FortumoActivity;)I

    move-result v4

    invoke-virtual {v1, v4}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v1

    invoke-virtual {v1, v3}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/do;->b()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v1}, Lcom/fortumo/android/FortumoActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "com.fortumo.android.extra.DISPLAY_STRING"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v4, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v4}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v4

    invoke-virtual {v4}, Lcom/fortumo/android/cy;->e()Z

    move-result v4

    if-eqz v4, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->q()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v4, p0, Lcom/fortumo/android/bd;->a:Lcom/fortumo/android/df;

    invoke-virtual {v4}, Lcom/fortumo/android/df;->p()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_7
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_9

    iget-object v4, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const-string v5, "payment_success_product"

    new-array v6, v8, [Ljava/lang/String;

    aput-object v0, v6, v3

    aput-object v1, v6, v7

    invoke-static {v4, v5, v6}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-array v5, v8, [Ljava/lang/Object;

    aput-object v0, v5, v3

    aput-object v1, v5, v7

    invoke-static {v4, v5}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_8
    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v1}, Lcom/fortumo/android/FortumoActivity;->s(Lcom/fortumo/android/FortumoActivity;)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/do;->e()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_9
    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const-string v4, "payment_success"

    new-array v5, v3, [Ljava/lang/String;

    invoke-static {v1, v4, v5}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-array v4, v7, [Ljava/lang/Object;

    aput-object v0, v4, v3

    invoke-static {v1, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_a
    iget-object v0, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const-string v1, "nonconsumable_already_purchased"

    new-array v4, v3, [Ljava/lang/String;

    invoke-static {v0, v1, v4}, Lcom/fortumo/android/eq;->a(Landroid/content/Context;Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v3, [Ljava/lang/Object;

    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :pswitch_2
    iget-object v1, p0, Lcom/fortumo/android/bd;->b:Lcom/fortumo/android/FortumoActivity;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    goto/16 :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
