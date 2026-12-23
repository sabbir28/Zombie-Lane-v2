.class final Lcom/fortumo/android/cw;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/df;

.field private synthetic b:Lcom/fortumo/android/cv;


# direct methods
.method constructor <init>(Lcom/fortumo/android/cv;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iput-object p2, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 11

    const/4 v1, 0x0

    const/4 v6, 0x1

    move v5, v1

    :goto_0
    invoke-virtual {p0}, Lcom/fortumo/android/cw;->isInterrupted()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    if-eqz v1, :cond_6

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->k()I

    move-result v1

    if-lez v1, :cond_6

    iget-object v2, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    monitor-enter v2

    :try_start_0
    iget-object v1, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/fortumo/android/df;->a(I)V

    iget-object v1, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    iget-object v3, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v3, v3, Lcom/fortumo/android/cv;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v1, v3}, Lcom/fortumo/android/df;->b(Landroid/database/sqlite/SQLiteDatabase;)Z

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->l()Lcom/fortumo/android/bx;

    move-result-object v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Acting upon "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v2}, Lcom/fortumo/android/bx;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->d:Landroid/content/Context;

    if-eqz v1, :cond_0

    invoke-interface {v2}, Lcom/fortumo/android/bx;->b()Ljava/lang/String;

    move-result-object v1

    const-string/jumbo v3, "start"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->d:Landroid/content/Context;

    invoke-static {v1}, Lcom/fortumo/android/eu;->c(Landroid/content/Context;)Lcom/fortumo/android/ew;

    move-result-object v1

    new-instance v3, Lcom/fortumo/android/cb;

    const-string v4, "mcc"

    iget v7, v1, Lcom/fortumo/android/ew;->a:I

    invoke-static {v7}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v3, v4, v7, v6}, Lcom/fortumo/android/cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v3}, Lcom/fortumo/android/bx;->a(Lcom/fortumo/android/cb;)V

    new-instance v3, Lcom/fortumo/android/cb;

    const-string v4, "mnc"

    iget v1, v1, Lcom/fortumo/android/ew;->b:I

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v4, v1, v6}, Lcom/fortumo/android/cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v2, v3}, Lcom/fortumo/android/bx;->a(Lcom/fortumo/android/cb;)V

    :cond_0
    instance-of v1, v2, Lcom/fortumo/android/ca;

    if-eqz v1, :cond_3

    iget-object v3, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    move-object v1, v2

    check-cast v1, Lcom/fortumo/android/ca;

    iput-object v1, v3, Lcom/fortumo/android/cv;->h:Lcom/fortumo/android/ca;

    move-object v1, v2

    check-cast v1, Lcom/fortumo/android/ca;

    iget-object v3, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v3}, Lcom/fortumo/android/cv;->a(Lcom/fortumo/android/cv;)Ljava/util/Map;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    iget-object v4, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v4}, Lcom/fortumo/android/cv;->a(Lcom/fortumo/android/cv;)Ljava/util/Map;

    move-result-object v7

    monitor-enter v7

    :try_start_1
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_1
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Lcom/fortumo/android/ca;->a(Ljava/lang/String;)Lcom/fortumo/android/cb;

    move-result-object v4

    if-eqz v4, :cond_1

    new-instance v9, Lcom/fortumo/android/cb;

    iget-object v4, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v4}, Lcom/fortumo/android/cv;->a(Lcom/fortumo/android/cv;)Ljava/util/Map;

    move-result-object v4

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v10, 0x1

    invoke-direct {v9, v3, v4, v10}, Lcom/fortumo/android/cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v1, v9}, Lcom/fortumo/android/ca;->a(Lcom/fortumo/android/cb;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    monitor-exit v7

    throw v1

    :catchall_1
    move-exception v1

    monitor-exit v2

    throw v1

    :cond_2
    :try_start_2
    monitor-exit v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :cond_3
    :try_start_3
    const-string v1, "confirm"

    invoke-interface {v2}, Lcom/fortumo/android/bx;->b()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    :try_end_3
    .catch Lcom/fortumo/android/ed; {:try_start_3 .. :try_end_3} :catch_2

    move-result v1

    if-eqz v1, :cond_a

    move v3, v6

    :goto_2
    :try_start_4
    instance-of v1, v2, Lcom/fortumo/android/cd;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->b(Lcom/fortumo/android/cv;)Lcom/fortumo/android/dt;

    move-result-object v1

    if-eqz v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Waiting for trigger["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-interface {v2}, Lcom/fortumo/android/bx;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "]["

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    move-object v0, v2

    check-cast v0, Lcom/fortumo/android/cd;

    move-object v1, v0

    invoke-virtual {v1}, Lcom/fortumo/android/cd;->e()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "]"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->c(Lcom/fortumo/android/cv;)Ljava/util/List;

    move-result-object v1

    check-cast v2, Lcom/fortumo/android/cd;

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->b(Lcom/fortumo/android/cv;)Lcom/fortumo/android/dt;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v2}, Lcom/fortumo/android/cv;->d(Lcom/fortumo/android/cv;)Lcom/fortumo/android/du;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fortumo/android/dt;->a(Lcom/fortumo/android/du;)V
    :try_end_4
    .catch Lcom/fortumo/android/ed; {:try_start_4 .. :try_end_4} :catch_0

    :goto_3
    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    if-eqz v1, :cond_9

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->k()I

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->c(Lcom/fortumo/android/cv;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->f(Lcom/fortumo/android/cv;)Ljava/lang/Object;

    move-result-object v2

    monitor-enter v2

    :try_start_5
    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->f(Lcom/fortumo/android/cv;)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->wait()V
    :try_end_5
    .catch Ljava/lang/InterruptedException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :goto_4
    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    move v5, v3

    goto/16 :goto_0

    :cond_4
    :try_start_7
    instance-of v1, v2, Lcom/fortumo/android/ce;

    if-nez v1, :cond_5

    instance-of v1, v2, Lcom/fortumo/android/by;

    if-eqz v1, :cond_8

    :cond_5
    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v1}, Lcom/fortumo/android/em;->c()V

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    iget-object v4, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    iget-object v5, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v5, v5, Lcom/fortumo/android/cv;->e:Lcom/fortumo/android/dm;

    invoke-interface {v2, v1, v4, v5}, Lcom/fortumo/android/bx;->a(Lcom/fortumo/android/cy;Lcom/fortumo/android/df;Lcom/fortumo/android/dm;)V

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v1}, Lcom/fortumo/android/em;->d()V
    :try_end_7
    .catch Lcom/fortumo/android/ed; {:try_start_7 .. :try_end_7} :catch_0

    goto :goto_3

    :catch_0
    move-exception v1

    move v5, v3

    :goto_5
    if-eqz v5, :cond_6

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->e(Lcom/fortumo/android/cv;)Z

    :cond_6
    iget-object v2, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    monitor-enter v2

    if-eqz v5, :cond_7

    :try_start_8
    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    invoke-static {v1}, Lcom/fortumo/android/cv;->g(Lcom/fortumo/android/cv;)Z

    move-result v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Lcom/fortumo/android/df;->a(I)V

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v3, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    iget-object v4, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v4, v4, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    new-instance v5, Ljava/lang/Thread;

    new-instance v6, Lcom/fortumo/android/cx;

    invoke-direct {v6, v1, v4, v3}, Lcom/fortumo/android/cx;-><init>(Lcom/fortumo/android/cv;Lcom/fortumo/android/cy;Lcom/fortumo/android/df;)V

    invoke-direct {v5, v6}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v5}, Ljava/lang/Thread;->start()V

    :cond_7
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v1}, Lcom/fortumo/android/em;->b()V

    return-void

    :cond_8
    :try_start_9
    iget-object v1, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v1, v1, Lcom/fortumo/android/cv;->f:Lcom/fortumo/android/cy;

    iget-object v4, p0, Lcom/fortumo/android/cw;->a:Lcom/fortumo/android/df;

    iget-object v5, p0, Lcom/fortumo/android/cw;->b:Lcom/fortumo/android/cv;

    iget-object v5, v5, Lcom/fortumo/android/cv;->e:Lcom/fortumo/android/dm;

    invoke-interface {v2, v1, v4, v5}, Lcom/fortumo/android/bx;->a(Lcom/fortumo/android/cy;Lcom/fortumo/android/df;Lcom/fortumo/android/dm;)V
    :try_end_9
    .catch Lcom/fortumo/android/ed; {:try_start_9 .. :try_end_9} :catch_0

    goto/16 :goto_3

    :catchall_2
    move-exception v1

    monitor-exit v2

    throw v1

    :cond_9
    move v5, v3

    goto/16 :goto_0

    :catchall_3
    move-exception v1

    monitor-exit v2

    throw v1

    :catch_1
    move-exception v1

    goto :goto_4

    :catch_2
    move-exception v1

    goto :goto_5

    :cond_a
    move v3, v5

    goto/16 :goto_2
.end method
