.class final Lcom/fortumo/android/o;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Landroid/content/Context;

.field private synthetic b:Z

.field private synthetic c:Lcom/fortumo/android/d;


# direct methods
.method constructor <init>(Lcom/fortumo/android/d;Landroid/content/Context;Z)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/o;->c:Lcom/fortumo/android/d;

    iput-object p2, p0, Lcom/fortumo/android/o;->a:Landroid/content/Context;

    iput-boolean p3, p0, Lcom/fortumo/android/o;->b:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/o;->c:Lcom/fortumo/android/d;

    invoke-static {v0}, Lcom/fortumo/android/d;->a(Lcom/fortumo/android/d;)Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/o;->c:Lcom/fortumo/android/d;

    iget-object v1, p0, Lcom/fortumo/android/o;->a:Landroid/content/Context;

    invoke-static {v0, v1}, Lcom/fortumo/android/d;->a(Lcom/fortumo/android/d;Landroid/content/Context;)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/o;->c:Lcom/fortumo/android/d;

    iget-object v1, p0, Lcom/fortumo/android/o;->a:Landroid/content/Context;

    iget-boolean v2, p0, Lcom/fortumo/android/o;->b:Z

    invoke-static {v0, v1, v2}, Lcom/fortumo/android/d;->a(Lcom/fortumo/android/d;Landroid/content/Context;Z)V

    return-void
.end method
