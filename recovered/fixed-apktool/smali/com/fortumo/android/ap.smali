.class final Lcom/fortumo/android/ap;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field final synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 2

    instance-of v0, p2, Lcom/fortumo/android/bu;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    check-cast p2, Lcom/fortumo/android/bu;

    iget-object v1, p2, Lcom/fortumo/android/bu;->a:Lcom/fortumo/android/FortumoService;

    invoke-static {v0, v1}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/FortumoService;

    iget-object v0, p0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/FortumoService;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/dm;)V

    iget-object v0, p0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;)Lcom/fortumo/android/cy;

    move-result-object v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/ap;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0}, Lcom/fortumo/android/FortumoActivity;->c(Lcom/fortumo/android/FortumoActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fortumo/android/aq;

    invoke-direct {v1, p0}, Lcom/fortumo/android/aq;-><init>(Lcom/fortumo/android/ap;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method

.method public final onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 0

    return-void
.end method
