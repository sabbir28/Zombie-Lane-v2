.class final Lcom/fortumo/android/m;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field final synthetic a:Lcom/fortumo/android/d;

.field private synthetic b:Z


# direct methods
.method constructor <init>(Lcom/fortumo/android/d;Z)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/m;->a:Lcom/fortumo/android/d;

    iput-boolean p2, p0, Lcom/fortumo/android/m;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/m;->a:Lcom/fortumo/android/d;

    invoke-static {v0}, Lcom/fortumo/android/d;->b(Lcom/fortumo/android/d;)V

    iget-object v0, p0, Lcom/fortumo/android/m;->a:Lcom/fortumo/android/d;

    invoke-static {v0}, Lcom/fortumo/android/d;->c(Lcom/fortumo/android/d;)V

    iget-boolean v0, p0, Lcom/fortumo/android/m;->b:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/m;->a:Lcom/fortumo/android/d;

    invoke-static {v0}, Lcom/fortumo/android/d;->e(Lcom/fortumo/android/d;)Landroid/os/Handler;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/t;

    invoke-direct {v1, p0}, Lcom/fortumo/android/t;-><init>(Lcom/fortumo/android/m;)V

    invoke-static {}, Lcom/fortumo/android/d;->d()J

    move-result-wide v2

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method
