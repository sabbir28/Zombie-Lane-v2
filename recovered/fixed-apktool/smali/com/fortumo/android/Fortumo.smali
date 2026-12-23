.class public final Lcom/fortumo/android/Fortumo;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final MESSAGE_STATUS_BILLED:I = 0x2

.field public static final MESSAGE_STATUS_FAILED:I = 0x3

.field public static final MESSAGE_STATUS_NOT_SENT:I = 0x0

.field public static final MESSAGE_STATUS_PENDING:I = 0x1


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)I
    .locals 3

    invoke-static {p0, p1, p2}, Lcom/fortumo/android/df;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Lcom/fortumo/android/df;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Message with product="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " not found"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_0
    invoke-virtual {v0}, Lcom/fortumo/android/df;->f()I

    move-result v0

    return v0
.end method

.method public static disablePaymentBroadcast(Landroid/content/Context;)V
    .locals 3

    const/4 v2, 0x0

    const-string v0, "com.fortumo.android.PREFS"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "broadcast_enabled"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-static {v0}, Lcom/fortumo/android/es;->a(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method public static enablePaymentBroadcast(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    const-string v0, "com.fortumo.android.PREFS"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "broadcast_enabled"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "broadcast_permission"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-static {v0}, Lcom/fortumo/android/es;->a(Landroid/content/SharedPreferences$Editor;)V

    return-void
.end method

.method public static getLocalNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    invoke-static {}, Lcom/fortumo/android/er;->a()Lcom/fortumo/android/er;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/fortumo/android/er;->a:Ljava/lang/String;

    iget-object v0, v0, Lcom/fortumo/android/er;->b:Ljava/lang/String;

    invoke-static {p0, v1, v0, p1}, Lcom/fortumo/android/Fortumo;->getLocalNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const-string v0, "No valid serviceId/appsecret found in bundled res, maybe you should use getLocalNonConsumablePaymentStatus(context, serviceId, appSecret, productName) instead?"

    invoke-static {v0}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getLocalNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    invoke-static {p3}, Lcom/fortumo/android/dg;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v3

    const/4 v0, 0x0

    :try_start_0
    invoke-static {v3, p1, v1}, Lcom/fortumo/android/Fortumo;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->b()V

    :goto_0
    return v0

    :catch_0
    move-exception v1

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->b()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->b()V

    throw v0
.end method

.method public static getNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    invoke-static {}, Lcom/fortumo/android/er;->a()Lcom/fortumo/android/er;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/fortumo/android/er;->a:Ljava/lang/String;

    iget-object v0, v0, Lcom/fortumo/android/er;->b:Ljava/lang/String;

    invoke-static {p0, v1, v0, p1}, Lcom/fortumo/android/Fortumo;->getNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const-string v0, "No valid serviceId/appsecret found in bundled res, maybe you should use getNonConsumablePaymentStatus(context, serviceId, appSecret, productName) instead?"

    invoke-static {v0}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 4

    invoke-static {p3}, Lcom/fortumo/android/dg;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, p1, p2, v1}, Lcom/fortumo/android/Fortumo;->getLocalNonConsumablePaymentStatus(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v2

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    :try_start_0
    new-instance v3, Lcom/fortumo/android/ek;

    invoke-direct {v3, p0, v0}, Lcom/fortumo/android/ek;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v3, p1, p2, v1}, Lcom/fortumo/android/ek;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0, p1, v1}, Lcom/fortumo/android/Fortumo;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->b()V

    :cond_1
    :goto_0
    return v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->b()V

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {v2}, Lcom/fortumo/android/bw;->b()V

    throw v0
.end method

.method public static getPaymentResponse(Landroid/content/Context;J)Lcom/fortumo/android/PaymentResponse;
    .locals 5

    const/4 v0, 0x0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    :try_start_0
    invoke-static {v2, p1, p2}, Lcom/fortumo/android/df;->a(Landroid/database/sqlite/SQLiteDatabase;J)Lcom/fortumo/android/df;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Message with id="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " not found"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catch_0
    move-exception v2

    if-nez v0, :cond_3

    :try_start_1
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Message with id="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " not found"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catchall_0
    move-exception v0

    invoke-virtual {v1}, Lcom/fortumo/android/bw;->b()V

    throw v0

    :cond_0
    :try_start_2
    invoke-virtual {v0}, Lcom/fortumo/android/df;->f()I

    move-result v3

    if-eqz v3, :cond_1

    invoke-virtual {v0}, Lcom/fortumo/android/df;->f()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_2

    :cond_1
    new-instance v3, Lcom/fortumo/android/eb;

    invoke-direct {v3, p0, v2}, Lcom/fortumo/android/eb;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v3, v0}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/df;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_2
    invoke-virtual {v1}, Lcom/fortumo/android/bw;->b()V

    :goto_0
    invoke-virtual {v0}, Lcom/fortumo/android/df;->x()Lcom/fortumo/android/PaymentResponse;

    move-result-object v0

    return-object v0

    :cond_3
    invoke-virtual {v1}, Lcom/fortumo/android/bw;->b()V

    goto :goto_0
.end method

.method public static isPaymentBroadcastEnabled(Landroid/content/Context;)Z
    .locals 3

    const/4 v2, 0x0

    const-string v0, "com.fortumo.android.PREFS"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "broadcast_enabled"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static isSupportedOperator(Landroid/content/Context;)Z
    .locals 2

    invoke-static {}, Lcom/fortumo/android/er;->a()Lcom/fortumo/android/er;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, v0, Lcom/fortumo/android/er;->b:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/fortumo/android/er;->a:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_1
    iget-object v1, v0, Lcom/fortumo/android/er;->a:Ljava/lang/String;

    iget-object v0, v0, Lcom/fortumo/android/er;->b:Ljava/lang/String;

    invoke-static {p0, v1, v0}, Lcom/fortumo/android/Fortumo;->isSupportedOperator(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    goto :goto_0
.end method

.method public static isSupportedOperator(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v1, 0x0

    new-instance v2, Lcom/fortumo/android/ad;

    invoke-direct {v2}, Lcom/fortumo/android/ad;-><init>()V

    invoke-static {p0}, Lcom/fortumo/android/eu;->c(Landroid/content/Context;)Lcom/fortumo/android/ew;

    move-result-object v0

    :try_start_0
    new-instance v3, Lcom/fortumo/android/dk;

    invoke-direct {v3, p0, p1, p2}, Lcom/fortumo/android/dk;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget v4, v0, Lcom/fortumo/android/ew;->a:I

    iget v0, v0, Lcom/fortumo/android/ew;->b:I

    invoke-virtual {v3, v4, v0}, Lcom/fortumo/android/dk;->a(II)Lcom/fortumo/android/cy;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, v2, Lcom/fortumo/android/ad;->a:Z
    :try_end_0
    .catch Lcom/fortumo/android/ed; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    new-instance v0, Lcom/fortumo/android/dp;

    invoke-direct {v0}, Lcom/fortumo/android/dp;-><init>()V

    new-instance v1, Lcom/fortumo/android/ac;

    invoke-direct {v1, v2}, Lcom/fortumo/android/ac;-><init>(Lcom/fortumo/android/ad;)V

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/ds;)V

    invoke-virtual {v0, p0, p1, p2}, Lcom/fortumo/android/dp;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    monitor-enter v2

    const-wide/16 v0, 0x1388

    :try_start_1
    invoke-virtual {v2, v0, v1}, Ljava/lang/Object;->wait(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    :try_start_2
    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-boolean v0, v2, Lcom/fortumo/android/ad;->a:Z

    return v0

    :cond_0
    move v0, v1

    goto :goto_0

    :catch_0
    move-exception v0

    iput-boolean v1, v2, Lcom/fortumo/android/ad;->a:Z

    goto :goto_1

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    :catch_1
    move-exception v0

    goto :goto_2
.end method

.method public static setFlurryEnabled(Z)V
    .locals 0

    invoke-static {p0}, Lcom/fortumo/android/aa;->a(Z)V

    return-void
.end method

.method public static setLoggingEnabled(Z)V
    .locals 0

    invoke-static {p0}, Lcom/fortumo/android/eo;->a(Z)V

    return-void
.end method
