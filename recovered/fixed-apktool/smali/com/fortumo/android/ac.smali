.class final Lcom/fortumo/android/ac;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/ds;


# instance fields
.field private synthetic a:Lcom/fortumo/android/ad;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ad;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/cy;)V
    .locals 3

    iget-object v1, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :goto_0
    iput-boolean v0, v2, Lcom/fortumo/android/ad;->a:Z

    iget-object v0, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method public final a(Ljava/io/IOException;)V
    .locals 3

    iget-object v1, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    monitor-enter v1

    :try_start_0
    instance-of v0, p1, Lcom/fortumo/android/ed;

    if-eqz v0, :cond_0

    check-cast p1, Lcom/fortumo/android/ed;

    invoke-virtual {p1}, Lcom/fortumo/android/ed;->c()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    :goto_0
    iget-object v0, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1

    return-void

    :sswitch_0
    iget-object v0, p0, Lcom/fortumo/android/ac;->a:Lcom/fortumo/android/ad;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/fortumo/android/ad;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0

    :sswitch_data_0
    .sparse-switch
        -0x47 -> :sswitch_0
        0x2 -> :sswitch_0
        0x3 -> :sswitch_0
        0x5 -> :sswitch_0
        0x6 -> :sswitch_0
        0x7 -> :sswitch_0
        0x1f -> :sswitch_0
        0x20 -> :sswitch_0
        0x33 -> :sswitch_0
    .end sparse-switch
.end method
