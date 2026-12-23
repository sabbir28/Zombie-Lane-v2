.class final Lcom/fortumo/android/dy;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/dv;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dv;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dy;->a:Lcom/fortumo/android/dv;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 13

    const/4 v12, 0x3

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_0
    new-instance v6, Ljava/util/LinkedList;

    invoke-direct {v6}, Ljava/util/LinkedList;-><init>()V

    sget-object v1, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    sget-object v0, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    invoke-interface {v6, v0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {p2}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "pdus"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    array-length v7, v0

    move v5, v3

    :goto_0
    if-ge v5, v7, :cond_2

    aget-object v1, v0, v5

    check-cast v1, [B

    invoke-static {v1}, Landroid/telephony/SmsMessage;->createFromPdu([B)Landroid/telephony/SmsMessage;

    move-result-object v8

    invoke-virtual {v8}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_b

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_0
    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/fortumo/android/df;

    invoke-virtual {v1}, Lcom/fortumo/android/df;->f()I

    move-result v2

    if-ne v2, v4, :cond_0

    invoke-virtual {v8}, Landroid/telephony/SmsMessage;->getMessageBody()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1}, Lcom/fortumo/android/df;->v()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    invoke-virtual {v1}, Lcom/fortumo/android/df;->y()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1}, Lcom/fortumo/android/df;->y()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    move v2, v4

    :goto_2
    if-nez v11, :cond_1

    if-eqz v2, :cond_4

    :cond_1
    move v2, v4

    :goto_3
    if-eqz v2, :cond_5

    const-string v2, "purchase sms received"

    invoke-static {v2}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const/4 v2, 0x2

    :try_start_3
    invoke-virtual {v1, v2}, Lcom/fortumo/android/df;->a(I)V

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :try_start_4
    new-instance v2, Lcom/fortumo/android/ea;

    iget-object v10, p0, Lcom/fortumo/android/dy;->a:Lcom/fortumo/android/dv;

    iget-object v10, v10, Lcom/fortumo/android/dv;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {v2, v1, v10}, Lcom/fortumo/android/ea;-><init>(Lcom/fortumo/android/df;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v2}, Lcom/fortumo/android/ea;->start()V

    iget-object v2, p0, Lcom/fortumo/android/dy;->a:Lcom/fortumo/android/dv;

    iget-object v2, v2, Lcom/fortumo/android/dv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v2}, Lcom/fortumo/android/em;->b()V

    sget-object v2, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    monitor-enter v2
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :try_start_5
    sget-object v10, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_6
    monitor-exit v2

    throw v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    :cond_2
    return-void

    :catchall_1
    move-exception v0

    :try_start_7
    monitor-exit v1

    throw v0

    :cond_3
    move v2, v3

    goto :goto_2

    :cond_4
    move v2, v3

    goto :goto_3

    :catchall_2
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_5
    invoke-virtual {v1}, Lcom/fortumo/android/df;->k()I

    move-result v2

    if-eq v2, v4, :cond_6

    invoke-virtual {v1}, Lcom/fortumo/android/df;->k()I

    move-result v2

    if-ne v2, v12, :cond_7

    :cond_6
    invoke-virtual {v1}, Lcom/fortumo/android/df;->l()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_7

    invoke-virtual {v1}, Lcom/fortumo/android/df;->l()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_7

    monitor-enter v1
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_0

    :try_start_8
    invoke-virtual {v1, v10}, Lcom/fortumo/android/df;->a(Ljava/lang/String;)V

    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    :try_start_9
    new-instance v2, Lcom/fortumo/android/ea;

    iget-object v10, p0, Lcom/fortumo/android/dy;->a:Lcom/fortumo/android/dv;

    iget-object v10, v10, Lcom/fortumo/android/dv;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {v2, v1, v10}, Lcom/fortumo/android/ea;-><init>(Lcom/fortumo/android/df;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v2}, Lcom/fortumo/android/ea;->start()V

    goto/16 :goto_1

    :catchall_3
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_7
    invoke-virtual {v1}, Lcom/fortumo/android/df;->w()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    invoke-virtual {v1}, Lcom/fortumo/android/df;->z()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9

    invoke-virtual {v1}, Lcom/fortumo/android/df;->z()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_9

    move v2, v4

    :goto_4
    if-nez v11, :cond_8

    if-eqz v2, :cond_a

    :cond_8
    move v2, v4

    :goto_5
    if-eqz v2, :cond_0

    monitor-enter v1
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0

    const/4 v2, 0x3

    :try_start_a
    invoke-virtual {v1, v2}, Lcom/fortumo/android/df;->a(I)V

    monitor-exit v1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    :try_start_b
    new-instance v2, Lcom/fortumo/android/ea;

    iget-object v10, p0, Lcom/fortumo/android/dy;->a:Lcom/fortumo/android/dv;

    iget-object v10, v10, Lcom/fortumo/android/dv;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {v2, v1, v10}, Lcom/fortumo/android/ea;-><init>(Lcom/fortumo/android/df;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v2}, Lcom/fortumo/android/ea;->start()V

    new-instance v2, Lcom/fortumo/android/dk;

    invoke-virtual {v1}, Lcom/fortumo/android/df;->g()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1}, Lcom/fortumo/android/df;->j()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v2, p1, v10, v11}, Lcom/fortumo/android/dk;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Lcom/fortumo/android/dk;->a()Z

    sget-object v2, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    monitor-enter v2
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_b} :catch_0

    :try_start_c
    sget-object v10, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    invoke-interface {v10, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v2
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :try_start_d
    iget-object v1, p0, Lcom/fortumo/android/dy;->a:Lcom/fortumo/android/dv;

    iget-object v1, v1, Lcom/fortumo/android/dv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v1}, Lcom/fortumo/android/em;->b()V

    goto/16 :goto_1

    :cond_9
    move v2, v3

    goto :goto_4

    :cond_a
    move v2, v3

    goto :goto_5

    :catchall_4
    move-exception v0

    monitor-exit v1

    throw v0

    :catchall_5
    move-exception v0

    monitor-exit v2

    throw v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_d .. :try_end_d} :catch_0

    :cond_b
    add-int/lit8 v1, v5, 0x1

    move v5, v1

    goto/16 :goto_0
.end method
