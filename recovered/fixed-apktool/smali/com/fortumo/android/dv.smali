.class public final Lcom/fortumo/android/dv;
.super Lcom/fortumo/android/ct;
.source "SourceFile"


# instance fields
.field private i:Landroid/content/BroadcastReceiver;

.field private j:Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Lcom/fortumo/android/ct;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    iput-object v0, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/df;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/fortumo/android/ct;->a(Lcom/fortumo/android/df;)V

    new-instance v0, Lcom/fortumo/android/dw;

    invoke-direct {v0, p0, p1}, Lcom/fortumo/android/dw;-><init>(Lcom/fortumo/android/dv;Lcom/fortumo/android/df;)V

    iput-object v0, p0, Lcom/fortumo/android/dv;->a:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/fortumo/android/dv;->a:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    new-instance v0, Lcom/fortumo/android/dy;

    invoke-direct {v0, p0}, Lcom/fortumo/android/dy;-><init>(Lcom/fortumo/android/dv;)V

    iput-object v0, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.provider.Telephony.SMS_RECEIVED"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    const/16 v1, 0x3e7

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->setPriority(I)V

    iget-object v1, p0, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    invoke-static {v1, v2, v0}, Lcom/dchoc/compat/Compat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    new-instance v0, Lcom/fortumo/android/dz;

    invoke-direct {v0, p0}, Lcom/fortumo/android/dz;-><init>(Lcom/fortumo/android/dv;)V

    iput-object v0, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    iget-object v0, p0, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.fortumo.android.intent.MESSAGE_DELIVERY"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v2}, Lcom/dchoc/compat/Compat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_0
.end method

.method protected final b(Lcom/fortumo/android/df;)V
    .locals 6

    const/4 v2, 0x0

    invoke-static {}, Landroid/telephony/SmsManager;->getDefault()Landroid/telephony/SmsManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v3, "com.fortumo.android.intent.MESSAGE_DELIVERY"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "com.fortumo.android.extra.MESSAGE_ID"

    invoke-virtual {p1}, Lcom/fortumo/android/df;->b()J

    move-result-wide v4

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    iget-object v3, p0, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    const/4 v4, 0x0

    const/high16 v5, 0x8000000

    invoke-static {v3, v4, v1, v5}, Lcom/dchoc/compat/Compat;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    invoke-virtual {p1}, Lcom/fortumo/android/df;->c()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/fortumo/android/df;->t()Ljava/lang/String;

    move-result-object v3

    move-object v5, v2

    invoke-virtual/range {v0 .. v5}, Landroid/telephony/SmsManager;->sendTextMessage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/app/PendingIntent;Landroid/app/PendingIntent;)V

    return-void
.end method

.method public final c()V
    .locals 3

    const/4 v2, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    iput-object v2, p0, Lcom/fortumo/android/dv;->i:Landroid/content/BroadcastReceiver;

    iput-object v2, p0, Lcom/fortumo/android/dv;->j:Landroid/content/BroadcastReceiver;

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
