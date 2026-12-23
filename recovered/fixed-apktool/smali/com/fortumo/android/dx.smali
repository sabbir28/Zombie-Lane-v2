.class final Lcom/fortumo/android/dx;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/ec;


# instance fields
.field private synthetic a:Lcom/fortumo/android/dw;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dw;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dx;->a:Lcom/fortumo/android/dw;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/df;)V
    .locals 2

    monitor-enter p1

    :try_start_0
    invoke-virtual {p1}, Lcom/fortumo/android/df;->f()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const-string v0, "purchase info from server"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/dx;->a:Lcom/fortumo/android/dw;

    iget-object v0, v0, Lcom/fortumo/android/dw;->a:Lcom/fortumo/android/dv;

    iget-object v0, v0, Lcom/fortumo/android/dv;->g:Lcom/fortumo/android/em;

    invoke-virtual {v0}, Lcom/fortumo/android/em;->b()V

    :cond_0
    monitor-exit p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p1

    throw v0
.end method
