.class public abstract Lcom/fortumo/android/ct;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/dl;


# static fields
.field protected static b:Ljava/util/List;


# instance fields
.field protected a:Ljava/lang/Thread;

.field protected c:Landroid/database/sqlite/SQLiteDatabase;

.field protected d:Landroid/content/Context;

.field protected e:Lcom/fortumo/android/dm;

.field protected f:Lcom/fortumo/android/cy;

.field protected g:Lcom/fortumo/android/em;

.field protected volatile h:Lcom/fortumo/android/ca;

.field private i:Ljava/lang/Thread;

.field private j:Lcom/fortumo/android/bw;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    sput-object v0, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v0, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    iput-object v0, p0, Lcom/fortumo/android/ct;->a:Ljava/lang/Thread;

    iput-object v0, p0, Lcom/fortumo/android/ct;->e:Lcom/fortumo/android/dm;

    new-instance v0, Lcom/fortumo/android/em;

    const-wide/32 v1, 0x2bf20

    invoke-direct {v0, v1, v2}, Lcom/fortumo/android/em;-><init>(J)V

    iput-object v0, p0, Lcom/fortumo/android/ct;->g:Lcom/fortumo/android/em;

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/df;Lcom/fortumo/android/cy;)V
    .locals 10

    const/4 v1, 0x0

    new-instance v2, Ljava/util/Hashtable;

    invoke-direct {v2}, Ljava/util/Hashtable;-><init>()V

    invoke-virtual {p0}, Lcom/fortumo/android/df;->f()I

    move-result v3

    const-string/jumbo v0, "time"

    const-wide/16 v4, 0xa

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {p0}, Lcom/fortumo/android/df;->o()J

    move-result-wide v8

    sub-long/2addr v6, v8

    const-wide/16 v8, 0x2710

    div-long/2addr v6, v8

    mul-long/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Double opt-in"

    invoke-virtual {p0}, Lcom/fortumo/android/df;->k()I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string/jumbo v0, "service id"

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->b()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v0, v4}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0}, Lcom/fortumo/android/df;->k()I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    if-ne v3, v0, :cond_3

    invoke-virtual {p0}, Lcom/fortumo/android/df;->k()I

    move-result v0

    const/4 v4, 0x3

    if-ne v0, v4, :cond_3

    const-string v0, "Double opt-in status"

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    :goto_1
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :cond_1
    :goto_2
    packed-switch v3, :pswitch_data_1

    :goto_3
    return-void

    :cond_2
    move v0, v1

    goto :goto_0

    :cond_3
    const-string v0, "Double opt-in status"

    invoke-virtual {p0}, Lcom/fortumo/android/df;->k()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :pswitch_0
    const-string v0, "billing type"

    const-string v1, "cmcc"

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :pswitch_1
    const-string v0, "billing type"

    const-string v1, "mt"

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :pswitch_2
    const-string v0, "billing type"

    const-string v1, "dcb"

    invoke-virtual {v2, v0, v1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    :pswitch_3
    const-string v0, "Purchase pending"

    invoke-static {v0, v2}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    :pswitch_4
    const-string v0, "Purchase successful"

    invoke-static {v0, v2}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    :pswitch_5
    const-string v0, "Purchase failed"

    invoke-static {v0, v2}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method


# virtual methods
.method public final a()V
    .locals 3

    invoke-virtual {p0}, Lcom/fortumo/android/ct;->c()V

    iget-object v0, p0, Lcom/fortumo/android/ct;->h:Lcom/fortumo/android/ca;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ct;->h:Lcom/fortumo/android/ca;

    invoke-virtual {v0}, Lcom/fortumo/android/ca;->d()V

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/ct;->g:Lcom/fortumo/android/em;

    invoke-virtual {v0}, Lcom/fortumo/android/em;->b()V

    iget-object v0, p0, Lcom/fortumo/android/ct;->a:Ljava/lang/Thread;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/ct;->a:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_1
    iget-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    iget-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, v1, v2}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    iget-object v0, p0, Lcom/fortumo/android/ct;->j:Lcom/fortumo/android/bw;

    invoke-virtual {v0}, Lcom/fortumo/android/bw;->b()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/ct;->d:Landroid/content/Context;

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final a(Landroid/content/Context;Lcom/fortumo/android/bw;)V
    .locals 1

    iput-object p2, p0, Lcom/fortumo/android/ct;->j:Lcom/fortumo/android/bw;

    iput-object p1, p0, Lcom/fortumo/android/ct;->d:Landroid/content/Context;

    iget-object v0, p0, Lcom/fortumo/android/ct;->c:Landroid/database/sqlite/SQLiteDatabase;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ct;->c:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->isOpen()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    invoke-virtual {p2}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/ct;->c:Landroid/database/sqlite/SQLiteDatabase;

    :cond_1
    invoke-virtual {p0}, Lcom/fortumo/android/ct;->b()V

    return-void
.end method

.method public final a(Lcom/fortumo/android/cy;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BasePaymentProcessor.setService "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    if-nez p1, :cond_0

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iput-object p1, p0, Lcom/fortumo/android/ct;->f:Lcom/fortumo/android/cy;

    return-void

    :cond_0
    invoke-virtual {p1}, Lcom/fortumo/android/cy;->b()Ljava/lang/String;

    move-result-object v0

    goto :goto_0
.end method

.method public a(Lcom/fortumo/android/df;)V
    .locals 5

    sget-object v1, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    iget-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/ct;->f:Lcom/fortumo/android/cy;

    if-eqz v0, :cond_1

    new-instance v0, Lcom/fortumo/android/em;

    iget-object v1, p0, Lcom/fortumo/android/ct;->f:Lcom/fortumo/android/cy;

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->x()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    invoke-direct {v0, v1, v2}, Lcom/fortumo/android/em;-><init>(J)V

    iput-object v0, p0, Lcom/fortumo/android/ct;->g:Lcom/fortumo/android/em;

    :goto_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fortumo/android/cu;

    invoke-direct {v1, p0, p1}, Lcom/fortumo/android/cu;-><init>(Lcom/fortumo/android/ct;Lcom/fortumo/android/df;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/fortumo/android/ct;->i:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :cond_1
    new-instance v0, Lcom/fortumo/android/em;

    const-wide/32 v1, 0x2bf20

    invoke-direct {v0, v1, v2}, Lcom/fortumo/android/em;-><init>(J)V

    iput-object v0, p0, Lcom/fortumo/android/ct;->g:Lcom/fortumo/android/em;

    goto :goto_0
.end method

.method public final a(Lcom/fortumo/android/dm;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ct;->e:Lcom/fortumo/android/dm;

    return-void
.end method

.method protected abstract b()V
.end method

.method protected abstract c()V
.end method
