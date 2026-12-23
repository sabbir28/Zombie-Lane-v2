.class final Lcom/fortumo/android/dw;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/fortumo/android/dv;

.field private synthetic b:Lcom/fortumo/android/df;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dv;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iput-object p2, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method

.method private a()V
    .locals 3

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    const/4 v2, 0x3

    invoke-virtual {v0, v2}, Lcom/fortumo/android/df;->a(I)V

    iget-object v0, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v0, v0, Lcom/fortumo/android/dv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v0}, Lcom/fortumo/android/em;->b()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method


# virtual methods
.method public final run()V
    .locals 5

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "confirmation pattern:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    invoke-virtual {v1}, Lcom/fortumo/android/df;->y()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "failed pattern:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    invoke-virtual {v1}, Lcom/fortumo/android/df;->z()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->a(I)V

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    iget-object v0, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->a()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/fortumo/android/dw;->a()V

    monitor-exit v1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    iget-object v2, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v2, v2, Lcom/fortumo/android/dv;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, v2}, Lcom/fortumo/android/df;->b(Landroid/database/sqlite/SQLiteDatabase;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lcom/fortumo/android/dw;->a()V

    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit v1

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catch_0
    move-exception v0

    instance-of v1, v0, Ljava/lang/InterruptedException;

    if-nez v1, :cond_2

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/Throwable;)V

    :cond_2
    iget-object v0, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v0, v0, Lcom/fortumo/android/dv;->e:Lcom/fortumo/android/dm;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v0, v0, Lcom/fortumo/android/dv;->e:Lcom/fortumo/android/dm;

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    goto :goto_0

    :cond_3
    :try_start_3
    monitor-exit v1

    iget-object v0, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    iget-object v1, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v1, v1, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/dv;->b(Lcom/fortumo/android/df;)V

    new-instance v0, Lcom/fortumo/android/eb;

    iget-object v1, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v1, v1, Lcom/fortumo/android/dv;->d:Landroid/content/Context;

    iget-object v2, p0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v2, v2, Lcom/fortumo/android/dv;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {v0, v1, v2}, Lcom/fortumo/android/eb;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v0}, Lcom/fortumo/android/eb;->a()V

    iget-object v1, p0, Lcom/fortumo/android/dw;->b:Lcom/fortumo/android/df;

    new-instance v2, Lcom/fortumo/android/dx;

    invoke-direct {v2, p0}, Lcom/fortumo/android/dx;-><init>(Lcom/fortumo/android/dw;)V

    const/4 v3, 0x0

    const/16 v4, 0x12

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/df;Lcom/fortumo/android/ec;ZI)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_0
.end method
