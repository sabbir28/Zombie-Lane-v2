.class public final Lcom/fortumo/android/em;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static final a:Ljava/lang/Object;


# instance fields
.field private volatile b:Z

.field private volatile c:Z

.field private volatile d:J

.field private volatile e:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/em;->c:Z

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/fortumo/android/em;->e:J

    iput-wide p1, p0, Lcom/fortumo/android/em;->d:J

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/fortumo/android/em;->e:J

    sget-object v1, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    monitor-enter v1

    :goto_0
    :try_start_0
    iget-boolean v0, p0, Lcom/fortumo/android/em;->c:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/em;->c:Z

    sget-object v0, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    const-wide/16 v2, 0x1

    iget-wide v4, p0, Lcom/fortumo/android/em;->d:J

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/lang/Object;->wait(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_0
    :try_start_1
    sget-object v0, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V

    goto :goto_0

    :cond_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    return-void
.end method

.method public final b()V
    .locals 2

    sget-object v1, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    monitor-enter v1

    const/4 v0, 0x1

    :try_start_0
    iput-boolean v0, p0, Lcom/fortumo/android/em;->c:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    sget-object v0, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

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
    .locals 8

    sget-object v1, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/em;->c:Z

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lcom/fortumo/android/em;->e:J

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-lez v0, :cond_0

    iget-wide v4, p0, Lcom/fortumo/android/em;->d:J

    iget-wide v6, p0, Lcom/fortumo/android/em;->e:J

    sub-long v6, v2, v6

    sub-long/2addr v4, v6

    iput-wide v4, p0, Lcom/fortumo/android/em;->d:J

    :cond_0
    iput-wide v2, p0, Lcom/fortumo/android/em;->e:J

    sget-object v0, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final d()V
    .locals 4

    sget-object v1, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/fortumo/android/em;->e:J

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/em;->b:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/em;->c:Z

    sget-object v0, Lcom/fortumo/android/em;->a:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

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
