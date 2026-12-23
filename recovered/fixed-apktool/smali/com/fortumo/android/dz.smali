.class final Lcom/fortumo/android/dz;
.super Landroid/content/BroadcastReceiver;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/dv;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dv;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dz;->a:Lcom/fortumo/android/dv;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 8

    const-wide/16 v4, -0x1

    const-string v0, "com.fortumo.android.extra.MESSAGE_ID"

    invoke-virtual {p2, v0, v4, v5}, Landroid/content/Intent;->getLongExtra(Ljava/lang/String;J)J

    move-result-wide v2

    cmp-long v0, v2, v4

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p0}, Lcom/fortumo/android/dz;->getResultCode()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    :goto_1
    :pswitch_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x0

    sget-object v4, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    monitor-enter v4

    :try_start_0
    sget-object v0, Lcom/fortumo/android/ct;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->b()J

    move-result-wide v6

    cmp-long v6, v6, v2

    if-nez v6, :cond_2

    monitor-enter v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x3

    :try_start_1
    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->a(I)V

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v0, 0x1

    :goto_2
    :try_start_2
    monitor-exit v4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dz;->a:Lcom/fortumo/android/dv;

    iget-object v0, v0, Lcom/fortumo/android/dv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v0}, Lcom/fortumo/android/em;->b()V

    goto :goto_0

    :pswitch_1
    const-string v1, "SMS sent"

    invoke-static {v1}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;)I

    goto :goto_1

    :pswitch_2
    const-string v1, "SMS not sent - generic failure"

    invoke-static {v1}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    goto :goto_1

    :pswitch_3
    const-string v1, "SMS not sent - no service"

    invoke-static {v1}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    goto :goto_1

    :pswitch_4
    const-string v1, "SMS not sent - null pdu"

    invoke-static {v1}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    goto :goto_1

    :pswitch_5
    const-string v1, "SMS not sent - radio off"

    invoke-static {v1}, Lcom/fortumo/android/eo;->b(Ljava/lang/String;)I

    goto :goto_1

    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0

    throw v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :catchall_1
    move-exception v0

    monitor-exit v4

    throw v0

    :cond_3
    move v0, v1

    goto :goto_2

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_5
        :pswitch_4
        :pswitch_3
    .end packed-switch
.end method
