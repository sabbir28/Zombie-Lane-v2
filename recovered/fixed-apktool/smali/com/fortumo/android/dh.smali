.class public final Lcom/fortumo/android/dh;
.super Lcom/fortumo/android/ee;
.source "SourceFile"


# instance fields
.field private c:Lcom/fortumo/android/dj;

.field private d:[Lcom/fortumo/android/cz;

.field private e:Lcom/fortumo/android/cy;

.field private f:Ljava/net/URI;

.field private g:Ljava/lang/Object;

.field private volatile h:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/fortumo/android/cy;Ljava/net/URI;Lcom/fortumo/android/dj;)V
    .locals 1

    invoke-direct {p0, p1}, Lcom/fortumo/android/ee;-><init>(Landroid/content/Context;)V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/dh;->g:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/dh;->h:Z

    iput-object p2, p0, Lcom/fortumo/android/dh;->e:Lcom/fortumo/android/cy;

    iput-object p3, p0, Lcom/fortumo/android/dh;->f:Ljava/net/URI;

    iput-object p4, p0, Lcom/fortumo/android/dh;->c:Lcom/fortumo/android/dj;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/dh;->d:[Lcom/fortumo/android/cz;

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/dh;)V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/dh;->b()V

    return-void
.end method

.method private b()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/dh;->c:Lcom/fortumo/android/dj;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dh;->d:[Lcom/fortumo/android/cz;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/dh;->c:Lcom/fortumo/android/dj;

    iget-object v1, p0, Lcom/fortumo/android/dh;->d:[Lcom/fortumo/android/cz;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dj;->b([Lcom/fortumo/android/cz;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/dh;->c:Lcom/fortumo/android/dj;

    invoke-interface {v0}, Lcom/fortumo/android/dj;->c()V

    goto :goto_0
.end method


# virtual methods
.method public final a()V
    .locals 7

    iget-object v6, p0, Lcom/fortumo/android/dh;->g:Ljava/lang/Object;

    monitor-enter v6

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/dh;->d:[Lcom/fortumo/android/cz;

    if-eqz v0, :cond_1

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lcom/fortumo/android/di;

    invoke-direct {v1, p0}, Lcom/fortumo/android/di;-><init>(Lcom/fortumo/android/dh;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    :goto_0
    monitor-exit v6

    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/fortumo/android/dh;->h:Z

    if-nez v0, :cond_0

    new-instance v0, Lcom/fortumo/android/eh;

    iget-object v1, p0, Lcom/fortumo/android/dh;->f:Ljava/net/URI;

    const/16 v2, 0xd

    const/16 v3, 0x9c4

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/fortumo/android/eh;-><init>(Ljava/net/URI;IIIB)V

    invoke-virtual {p0, v0}, Lcom/fortumo/android/dh;->b(Lcom/fortumo/android/eh;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/dh;->h:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v6

    throw v0
.end method

.method protected final a(Lcom/fortumo/android/ez;)V
    .locals 3

    invoke-super {p0, p1}, Lcom/fortumo/android/ee;->a(Lcom/fortumo/android/ez;)V

    new-instance v0, Lcom/fortumo/android/ep;

    iget-object v1, p0, Lcom/fortumo/android/dh;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/fortumo/android/dh;->e:Lcom/fortumo/android/cy;

    invoke-direct {v0, v1, v2}, Lcom/fortumo/android/ep;-><init>(Landroid/content/Context;Lcom/fortumo/android/cy;)V

    iget-object v1, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/ep;->a(Ljava/io/InputStream;)[Lcom/fortumo/android/cz;

    move-result-object v0

    iget-object v1, p1, Lcom/fortumo/android/ez;->b:Ljava/io/InputStream;

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    iget-object v1, p0, Lcom/fortumo/android/dh;->g:Ljava/lang/Object;

    monitor-enter v1

    if-eqz v0, :cond_0

    :try_start_0
    iput-object v0, p0, Lcom/fortumo/android/dh;->d:[Lcom/fortumo/android/cz;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/fortumo/android/dh;->h:Z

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

.method protected final b(Lcom/fortumo/android/ez;)V
    .locals 0

    invoke-direct {p0}, Lcom/fortumo/android/dh;->b()V

    return-void
.end method
