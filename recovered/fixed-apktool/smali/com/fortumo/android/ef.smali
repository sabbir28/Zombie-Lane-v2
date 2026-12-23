.class final Lcom/fortumo/android/ef;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/fortumo/android/ee;

.field private synthetic b:Lcom/fortumo/android/eh;

.field private synthetic c:Landroid/os/Handler;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ee;Lcom/fortumo/android/eh;Landroid/os/Handler;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ef;->a:Lcom/fortumo/android/ee;

    iput-object p2, p0, Lcom/fortumo/android/ef;->b:Lcom/fortumo/android/eh;

    iput-object p3, p0, Lcom/fortumo/android/ef;->c:Landroid/os/Handler;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/ef;->a:Lcom/fortumo/android/ee;

    iget-object v1, p0, Lcom/fortumo/android/ef;->b:Lcom/fortumo/android/eh;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/ee;->a(Lcom/fortumo/android/eh;)Lcom/fortumo/android/ez;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/ef;->c:Landroid/os/Handler;

    new-instance v2, Lcom/fortumo/android/eg;

    invoke-direct {v2, p0, v0}, Lcom/fortumo/android/eg;-><init>(Lcom/fortumo/android/ef;Lcom/fortumo/android/ez;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
