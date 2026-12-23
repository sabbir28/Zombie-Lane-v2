.class final Lcom/fortumo/android/cu;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/df;

.field private synthetic b:Lcom/fortumo/android/ct;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ct;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iput-object p2, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    const/4 v4, 0x3

    const/4 v0, 0x0

    const/4 v1, 0x1

    :try_start_0
    iget-object v2, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v2}, Lcom/fortumo/android/df;->f()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_5

    move v2, v1

    :goto_0
    iget-object v3, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v3}, Lcom/fortumo/android/df;->f()I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    if-ne v3, v4, :cond_0

    move v0, v1

    :cond_0
    if-nez v2, :cond_1

    if-nez v0, :cond_1

    :try_start_1
    iget-object v0, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v0, v0, Lcom/fortumo/android/ct;->g:Lcom/fortumo/android/em;

    invoke-virtual {v0}, Lcom/fortumo/android/em;->a()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_1
    :goto_1
    :try_start_2
    iget-object v0, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->k()I

    move-result v0

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->f()I

    move-result v0

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v0, v0, Lcom/fortumo/android/ct;->d:Landroid/content/Context;

    invoke-static {v0}, Lcom/fortumo/android/Fortumo;->isPaymentBroadcastEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v0, v0, Lcom/fortumo/android/ct;->f:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "Double optin message was not sent, payment status overridden to MESSAGE_STATUS_FAILED"

    invoke-static {v0}, Lcom/fortumo/android/eo;->c(Ljava/lang/String;)I

    iget-object v0, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->a(I)V

    :cond_2
    sget-object v1, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    monitor-enter v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :try_start_3
    sget-object v0, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    iget-object v2, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-interface {v0, v2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    iget-object v0, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v0, v0, Lcom/fortumo/android/ct;->e:Lcom/fortumo/android/dm;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v0, v0, Lcom/fortumo/android/ct;->e:Lcom/fortumo/android/dm;

    iget-object v1, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Payment completed with billingstatus: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v1}, Lcom/fortumo/android/df;->f()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Time taken: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v3}, Lcom/fortumo/android/df;->o()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "ms"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->u()Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    iget-object v1, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v1, v1, Lcom/fortumo/android/ct;->f:Lcom/fortumo/android/cy;

    invoke-static {v0, v1}, Lcom/fortumo/android/ct;->a(Lcom/fortumo/android/df;Lcom/fortumo/android/cy;)V

    :cond_4
    :goto_2
    return-void

    :cond_5
    move v2, v0

    goto/16 :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v1, v1, Lcom/fortumo/android/ct;->e:Lcom/fortumo/android/dm;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/fortumo/android/cu;->b:Lcom/fortumo/android/ct;

    iget-object v1, v1, Lcom/fortumo/android/ct;->e:Lcom/fortumo/android/dm;

    iget-object v2, p0, Lcom/fortumo/android/cu;->a:Lcom/fortumo/android/df;

    invoke-interface {v1, v2}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    :cond_6
    instance-of v1, v0, Ljava/lang/InterruptedException;

    if-nez v1, :cond_4

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    goto :goto_2

    :catch_1
    move-exception v0

    goto/16 :goto_1
.end method
