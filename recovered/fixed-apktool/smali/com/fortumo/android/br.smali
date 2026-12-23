.class final Lcom/fortumo/android/br;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/cg;

.field private synthetic b:Lcom/fortumo/android/FortumoService;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoService;Lcom/fortumo/android/cg;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/br;->b:Lcom/fortumo/android/FortumoService;

    iput-object p2, p0, Lcom/fortumo/android/br;->a:Lcom/fortumo/android/cg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/br;->b:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/br;->b:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/br;->a:Lcom/fortumo/android/cg;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/cg;)V

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/br;->b:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->b(Lcom/fortumo/android/FortumoService;)Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1

    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/br;->b:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->b(Lcom/fortumo/android/FortumoService;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->notify()V

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method
