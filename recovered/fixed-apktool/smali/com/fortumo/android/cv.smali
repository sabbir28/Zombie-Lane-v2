.class public final Lcom/fortumo/android/cv;
.super Lcom/fortumo/android/ct;
.source "SourceFile"


# instance fields
.field private final i:Ljava/lang/Object;

.field private j:Ljava/util/List;

.field private k:Lcom/fortumo/android/dt;

.field private l:Ljava/util/Map;

.field private volatile m:Z

.field private n:Lcom/fortumo/android/du;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/fortumo/android/ct;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cv;->i:Ljava/lang/Object;

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cv;->j:Ljava/util/List;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Ljava/util/Collections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Lcom/fortumo/android/cv;->l:Ljava/util/Map;

    new-instance v0, Lcom/fortumo/android/du;

    invoke-direct {v0, p0}, Lcom/fortumo/android/du;-><init>(Lcom/fortumo/android/cv;)V

    iput-object v0, p0, Lcom/fortumo/android/cv;->n:Lcom/fortumo/android/du;

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/cv;)Ljava/util/Map;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cv;->l:Ljava/util/Map;

    return-object v0
.end method

.method static synthetic b(Lcom/fortumo/android/cv;)Lcom/fortumo/android/dt;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    return-object v0
.end method

.method static synthetic c(Lcom/fortumo/android/cv;)Ljava/util/List;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cv;->j:Ljava/util/List;

    return-object v0
.end method

.method static synthetic d(Lcom/fortumo/android/cv;)Lcom/fortumo/android/du;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cv;->n:Lcom/fortumo/android/du;

    return-object v0
.end method

.method static synthetic e(Lcom/fortumo/android/cv;)Z
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/cv;->m:Z

    return v0
.end method

.method static synthetic f(Lcom/fortumo/android/cv;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cv;->i:Ljava/lang/Object;

    return-object v0
.end method

.method static synthetic g(Lcom/fortumo/android/cv;)Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/cv;->m:Z

    return v0
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/df;)V
    .locals 1

    invoke-super {p0, p1}, Lcom/fortumo/android/ct;->a(Lcom/fortumo/android/df;)V

    new-instance v0, Lcom/fortumo/android/cw;

    invoke-direct {v0, p0, p1}, Lcom/fortumo/android/cw;-><init>(Lcom/fortumo/android/cv;Lcom/fortumo/android/df;)V

    iput-object v0, p0, Lcom/fortumo/android/cv;->a:Ljava/lang/Thread;

    iget-object v0, p0, Lcom/fortumo/android/cv;->a:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cv;->l:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/fortumo/android/dt;

    invoke-direct {v0}, Lcom/fortumo/android/dt;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    iget-object v0, p0, Lcom/fortumo/android/cv;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "android.provider.Telephony.SMS_RECEIVED"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-static {v0, v1, v2}, Lcom/dchoc/compat/Compat;->registerReceiver(Landroid/content/Context;Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    goto :goto_0
.end method

.method public final c()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/cv;->d:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/fortumo/android/cv;->k:Lcom/fortumo/android/dt;

    :cond_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public final d()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/cv;->m:Z

    return-void
.end method
