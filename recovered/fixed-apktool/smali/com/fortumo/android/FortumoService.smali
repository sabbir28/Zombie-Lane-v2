.class public Lcom/fortumo/android/FortumoService;
.super Landroid/app/Service;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/dj;
.implements Lcom/fortumo/android/dm;


# instance fields
.field private final a:Landroid/os/Binder;

.field private final b:Landroid/os/Handler;

.field private c:Lcom/fortumo/android/dl;

.field private d:Lcom/fortumo/android/dm;

.field private e:Lcom/fortumo/android/cy;

.field private f:Ljava/lang/Object;

.field private g:Ljava/lang/Object;

.field private volatile h:Z

.field private i:Lcom/fortumo/android/dh;


# direct methods
.method public constructor <init>()V
    .locals 3

    const/4 v2, 0x0

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Lcom/fortumo/android/bu;

    invoke-direct {v0, p0}, Lcom/fortumo/android/bu;-><init>(Lcom/fortumo/android/FortumoService;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->a:Landroid/os/Binder;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    iput-object v2, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    iput-object v2, p0, Lcom/fortumo/android/FortumoService;->d:Lcom/fortumo/android/dm;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->g:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/FortumoService;->h:Z

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->d:Lcom/fortumo/android/dm;

    return-object v0
.end method

.method private a(Lcom/fortumo/android/bw;Lcom/fortumo/android/df;)Z
    .locals 6

    const/4 v5, 0x2

    const/4 v0, 0x1

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Lcom/fortumo/android/df;->f()I

    move-result v1

    if-ne v1, v5, :cond_0

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v2, Lcom/fortumo/android/bp;

    invoke-direct {v2, p0, p2}, Lcom/fortumo/android/bp;-><init>(Lcom/fortumo/android/FortumoService;Lcom/fortumo/android/df;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Lcom/fortumo/android/bw;->b()V

    :goto_0
    return v0

    :cond_0
    invoke-virtual {p2}, Lcom/fortumo/android/df;->f()I

    move-result v1

    if-ne v1, v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2}, Lcom/fortumo/android/df;->o()J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/32 v3, 0x2932e00

    cmp-long v1, v1, v3

    if-gez v1, :cond_2

    new-instance v1, Lcom/fortumo/android/eb;

    invoke-virtual {p1}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    invoke-direct {v1, p0, v2}, Lcom/fortumo/android/eb;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v1, p2}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/df;)V

    invoke-virtual {p2}, Lcom/fortumo/android/df;->f()I

    move-result v1

    if-eq v1, v0, :cond_1

    invoke-virtual {p2}, Lcom/fortumo/android/df;->f()I

    move-result v1

    if-ne v1, v5, :cond_2

    :cond_1
    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v2, Lcom/fortumo/android/bq;

    invoke-direct {v2, p0, p2}, Lcom/fortumo/android/bq;-><init>(Lcom/fortumo/android/FortumoService;Lcom/fortumo/android/df;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p1}, Lcom/fortumo/android/bw;->b()V

    goto :goto_0

    :cond_2
    invoke-virtual {p1}, Lcom/fortumo/android/bw;->b()V

    const/4 v0, 0x0

    goto :goto_0
.end method

.method static synthetic b(Lcom/fortumo/android/FortumoService;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic c(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/cy;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    return-object v0
.end method

.method private d()V
    .locals 2

    const/4 v1, 0x0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0}, Lcom/fortumo/android/dl;->a()V

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/dm;)V

    iput-object v1, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    :cond_0
    return-void
.end method


# virtual methods
.method public final a()Lcom/fortumo/android/dm;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->d:Lcom/fortumo/android/dm;

    return-object v0
.end method

.method public final a(Lcom/fortumo/android/cg;)V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v1, Lcom/fortumo/android/br;

    invoke-direct {v1, p0, p1}, Lcom/fortumo/android/br;-><init>(Lcom/fortumo/android/FortumoService;Lcom/fortumo/android/cg;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final a(Lcom/fortumo/android/cz;Ljava/lang/String;)V
    .locals 6

    :try_start_0
    invoke-direct {p0}, Lcom/fortumo/android/FortumoService;->d()V

    new-instance v0, Lcom/fortumo/android/dc;

    invoke-direct {v0}, Lcom/fortumo/android/dc;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0, p0}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/dm;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/cy;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-static {p0}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Lcom/fortumo/android/dl;->a(Landroid/content/Context;Lcom/fortumo/android/bw;)V

    new-instance v0, Lcom/fortumo/android/do;

    invoke-direct {v0}, Lcom/fortumo/android/do;-><init>()V

    invoke-virtual {p1}, Lcom/fortumo/android/cz;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->c(Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/fortumo/android/cz;->h()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->g(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->w()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->h(Ljava/lang/String;)V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->a(Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->a(Z)V

    const-string v1, "GETJAR"

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->f(Ljava/lang/String;)V

    const-string v1, "0000"

    invoke-virtual {v0, v1}, Lcom/fortumo/android/do;->e(Ljava/lang/String;)V

    new-instance v1, Lcom/fortumo/android/dg;

    iget-object v2, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-direct {v1, v2}, Lcom/fortumo/android/dg;-><init>(Lcom/fortumo/android/cy;)V

    invoke-static {p0}, Lcom/fortumo/android/eu;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/fortumo/android/dg;->a(Ljava/lang/String;)Lcom/fortumo/android/dg;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/fortumo/android/dg;->a(Lcom/fortumo/android/do;)Lcom/fortumo/android/dg;

    const/4 v0, 0x2

    invoke-virtual {v1, p2, v0}, Lcom/fortumo/android/dg;->a(Ljava/lang/String;I)Lcom/fortumo/android/dg;

    invoke-virtual {v1}, Lcom/fortumo/android/dg;->a()Lcom/fortumo/android/df;

    move-result-object v1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->t()Lcom/fortumo/android/cd;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Lcom/fortumo/android/cd;->a(I)Lcom/fortumo/android/bx;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/ca;

    new-instance v2, Lcom/fortumo/android/cb;

    const-string v3, "app_id"

    invoke-virtual {p1}, Lcom/fortumo/android/cz;->b()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    invoke-direct {v2, v3, v4, v5}, Lcom/fortumo/android/cb;-><init>(Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-virtual {v0, v2}, Lcom/fortumo/android/ca;->a(Lcom/fortumo/android/cb;)V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Amount: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v1}, Lcom/fortumo/android/df;->s()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/df;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    goto :goto_0
.end method

.method public final a(Lcom/fortumo/android/df;)V
    .locals 2

    invoke-virtual {p1, p0}, Lcom/fortumo/android/df;->a(Landroid/content/Context;)V

    new-instance v0, Lcom/fortumo/android/dn;

    invoke-direct {v0, p0}, Lcom/fortumo/android/dn;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/fortumo/android/dn;->h()V

    invoke-virtual {v0}, Lcom/fortumo/android/dn;->a()I

    move-result v0

    if-lez v0, :cond_0

    invoke-static {p0}, Lcom/fortumo/android/StatusUpdateService;->a(Landroid/content/Context;)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v1, Lcom/fortumo/android/bn;

    invoke-direct {v1, p0, p1}, Lcom/fortumo/android/bn;-><init>(Lcom/fortumo/android/FortumoService;Lcom/fortumo/android/df;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final a(Lcom/fortumo/android/dm;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/FortumoService;->d:Lcom/fortumo/android/dm;

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 10

    iget-object v9, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v0, Lcom/fortumo/android/bo;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    move/from16 v7, p6

    move/from16 v8, p7

    invoke-direct/range {v0 .. v8}, Lcom/fortumo/android/bo;-><init>(Lcom/fortumo/android/FortumoService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    invoke-virtual {v9, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final a(Ljava/util/Map;)V
    .locals 4

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v3, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-interface {v3, v0, v1}, Lcom/fortumo/android/dl;->a(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->f:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final a([Lcom/fortumo/android/cz;)V
    .locals 0

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    invoke-static {v1, p2, p1}, Lcom/fortumo/android/df;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Lcom/fortumo/android/df;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-direct {p0, v0, v2}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/bw;Lcom/fortumo/android/df;)Z

    move-result v0

    :goto_0
    return v0

    :cond_0
    new-instance v2, Lcom/fortumo/android/ek;

    invoke-direct {v2, p0, v1}, Lcom/fortumo/android/ek;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v2, p2, p3, p1}, Lcom/fortumo/android/ek;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v1, p2, p1}, Lcom/fortumo/android/df;->a(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Lcom/fortumo/android/df;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/bw;Lcom/fortumo/android/df;)Z

    move-result v0

    goto :goto_0
.end method

.method public final b()V
    .locals 5

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->g:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/fortumo/android/FortumoService;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->i:Lcom/fortumo/android/dh;

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Lcom/fortumo/android/dh;

    iget-object v2, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    new-instance v3, Ljava/net/URI;

    iget-object v4, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v4}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, p0, v2, v3, p0}, Lcom/fortumo/android/dh;-><init>(Landroid/content/Context;Lcom/fortumo/android/cy;Ljava/net/URI;Lcom/fortumo/android/dj;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->i:Lcom/fortumo/android/dh;
    :try_end_1
    .catch Ljava/net/URISyntaxException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_0
    :goto_0
    :try_start_2
    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->i:Lcom/fortumo/android/dh;

    invoke-virtual {v0}, Lcom/fortumo/android/dh;->a()V

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final b(Lcom/fortumo/android/df;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0, p1}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/df;)V

    return-void
.end method

.method public final b([Lcom/fortumo/android/cz;)V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0, p1}, Lcom/fortumo/android/cy;->a([Lcom/fortumo/android/cz;)V

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->g:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, p0, Lcom/fortumo/android/FortumoService;->h:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v2, Lcom/fortumo/android/bs;

    invoke-direct {v2, p0}, Lcom/fortumo/android/bs;-><init>(Lcom/fortumo/android/FortumoService;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final c()V
    .locals 3

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->g:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, p0, Lcom/fortumo/android/FortumoService;->h:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->b:Landroid/os/Handler;

    new-instance v2, Lcom/fortumo/android/bt;

    invoke-direct {v2, p0}, Lcom/fortumo/android/bt;-><init>(Lcom/fortumo/android/FortumoService;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final c(Lcom/fortumo/android/df;)V
    .locals 2

    monitor-enter p1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/df;->a(I)V

    :cond_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    instance-of v0, v0, Lcom/fortumo/android/cv;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    check-cast v0, Lcom/fortumo/android/cv;

    invoke-virtual {v0}, Lcom/fortumo/android/cv;->d()V

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0}, Lcom/fortumo/android/dl;->a()V

    :cond_2
    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1

    throw v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->a:Landroid/os/Binder;

    return-object v0
.end method

.method public onCreate()V
    .locals 0

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    return-void
.end method

.method public onDestroy()V
    .locals 0

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    invoke-direct {p0}, Lcom/fortumo/android/FortumoService;->d()V

    return-void
.end method

.method public onStart(Landroid/content/Intent;I)V
    .locals 4

    const/4 v1, 0x1

    invoke-super {p0, p1, p2}, Landroid/app/Service;->onStart(Landroid/content/Intent;I)V

    const-string v0, "com.fortumo.android.extra.SERVICE"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_2

    new-instance v2, Lcom/fortumo/android/cy;

    invoke-direct {v2, p0, v0}, Lcom/fortumo/android/cy;-><init>(Landroid/content/Context;Landroid/os/Bundle;)V

    iput-object v2, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->j()I

    move-result v0

    if-lez v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Service is DCB? "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    if-ne v0, v1, :cond_3

    move v0, v1

    :goto_0
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/fortumo/android/FortumoService;->d()V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    if-ne v0, v1, :cond_4

    new-instance v0, Lcom/fortumo/android/cv;

    invoke-direct {v0}, Lcom/fortumo/android/cv;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    :goto_1
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v1

    invoke-interface {v0, p0, v1}, Lcom/fortumo/android/dl;->a(Landroid/content/Context;Lcom/fortumo/android/bw;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/cy;)V

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    invoke-interface {v0, p0}, Lcom/fortumo/android/dl;->a(Lcom/fortumo/android/dm;)V

    :cond_1
    invoke-static {p0}, Lcom/fortumo/android/eu;->c(Landroid/content/Context;)Lcom/fortumo/android/ew;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    const-string v2, "mcc"

    iget v3, v0, Lcom/fortumo/android/ew;->a:I

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Lcom/fortumo/android/dl;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    const-string v2, "mnc"

    iget v0, v0, Lcom/fortumo/android/ew;->b:I

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Lcom/fortumo/android/dl;->a(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->i:Lcom/fortumo/android/dh;

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Lcom/fortumo/android/dh;

    iget-object v1, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    new-instance v2, Ljava/net/URI;

    iget-object v3, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v3}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/net/URI;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, p0, v1, v2, p0}, Lcom/fortumo/android/dh;-><init>(Landroid/content/Context;Lcom/fortumo/android/cy;Ljava/net/URI;Lcom/fortumo/android/dj;)V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->i:Lcom/fortumo/android/dh;

    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->i:Lcom/fortumo/android/dh;

    invoke-virtual {v0}, Lcom/fortumo/android/dh;->a()V
    :try_end_0
    .catch Ljava/net/URISyntaxException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_2
    return-void

    :cond_3
    const/4 v0, 0x0

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    const-string v0, "CMCC SDK is not included!"

    invoke-static {v0}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    goto :goto_1

    :cond_5
    new-instance v0, Lcom/fortumo/android/dv;

    invoke-direct {v0}, Lcom/fortumo/android/dv;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/FortumoService;->c:Lcom/fortumo/android/dl;

    goto :goto_1

    :cond_6
    iget-object v0, p0, Lcom/fortumo/android/FortumoService;->e:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->q()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/fortumo/android/FortumoService;->b()V

    goto :goto_2

    :catch_0
    move-exception v0

    goto :goto_2
.end method
