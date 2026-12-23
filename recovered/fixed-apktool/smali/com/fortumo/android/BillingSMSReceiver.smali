.class public Lcom/fortumo/android/BillingSMSReceiver;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 18

    const-string v1, "android.provider.Telephony.SMS_RECEIVED"

    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "com.fortumo.android.BillingSMSReceiver.onReceive(Context, Intent) can be called only with \"android.provider.Telephony.SMS_RECEIVED\" intent. Pleas check your manifest file."

    invoke-static {v1}, Lcom/fortumo/android/eo;->c(Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static/range {p1 .. p1}, Lcom/fortumo/android/Fortumo;->isPaymentBroadcastEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "Broadcast is disabled, there is no sense, to countinue."

    invoke-static {v1}, Lcom/fortumo/android/eo;->c(Ljava/lang/String;)I

    goto :goto_0

    :cond_2
    new-instance v5, Lcom/fortumo/android/dn;

    move-object/from16 v0, p1

    invoke-direct {v5, v0}, Lcom/fortumo/android/dn;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->a()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->a()I

    move-result v6

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->b()[Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->c()[Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->f()[Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->d()[Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->e()[Ljava/lang/String;

    move-result-object v11

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    const-string v3, "pdus"

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    array-length v12, v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v3, 0x0

    move v4, v3

    move v3, v2

    :goto_1
    if-ge v4, v12, :cond_a

    :try_start_1
    aget-object v2, v1, v4

    check-cast v2, [B

    invoke-static {v2}, Landroid/telephony/SmsMessage;->createFromPdu([B)Landroid/telephony/SmsMessage;

    move-result-object v13

    invoke-virtual {v13}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result-object v14

    const/4 v2, 0x0

    move/from16 v17, v2

    move v2, v3

    move/from16 v3, v17

    :goto_2
    if-ge v3, v6, :cond_7

    :try_start_2
    aget-object v15, v8, v3

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_3

    aget-object v15, v8, v3

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_5

    aget-object v15, v8, v3

    invoke-virtual {v5, v15}, Lcom/fortumo/android/dn;->b(Ljava/lang/String;)V

    const/4 v2, 0x1

    :cond_3
    :goto_3
    aget-object v15, v7, v3

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_4

    aget-object v15, v7, v3

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_6

    aget-object v15, v7, v3

    invoke-virtual {v5, v15}, Lcom/fortumo/android/dn;->a(Ljava/lang/String;)V

    const/4 v2, 0x1

    :cond_4
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    aget-object v15, v11, v3

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_3

    aget-object v15, v11, v3

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_3

    aget-object v15, v8, v3

    invoke-virtual {v5, v15}, Lcom/fortumo/android/dn;->b(Ljava/lang/String;)V

    const/4 v2, 0x1

    goto :goto_3

    :cond_6
    aget-object v15, v10, v3

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v15

    if-nez v15, :cond_4

    aget-object v15, v10, v3

    invoke-virtual {v14, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v15

    if-eqz v15, :cond_4

    aget-object v15, v7, v3

    invoke-virtual {v5, v15}, Lcom/fortumo/android/dn;->a(Ljava/lang/String;)V

    const/4 v2, 0x1

    goto :goto_4

    :cond_7
    array-length v14, v9

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v14, :cond_9

    aget-object v15, v9, v3

    invoke-static {v15}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :cond_8

    invoke-virtual {v13}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v0, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-virtual {v13}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v16

    move-object/from16 v0, v16

    invoke-virtual {v5, v15, v0}, Lcom/fortumo/android/dn;->a(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_9
    add-int/lit8 v3, v4, 0x1

    move v4, v3

    move v3, v2

    goto/16 :goto_1

    :cond_a
    if-eqz v3, :cond_0

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->h()V

    goto/16 :goto_0

    :catch_0
    move-exception v1

    :goto_6
    :try_start_3
    invoke-static {v1}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->h()V

    goto/16 :goto_0

    :catchall_0
    move-exception v1

    :goto_7
    if-eqz v2, :cond_b

    invoke-virtual {v5}, Lcom/fortumo/android/dn;->h()V

    :cond_b
    throw v1

    :catchall_1
    move-exception v1

    move v2, v3

    goto :goto_7

    :catch_1
    move-exception v1

    move v2, v3

    goto :goto_6
.end method
