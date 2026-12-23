.class final Lcom/fortumo/android/cx;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/cy;

.field private synthetic b:Lcom/fortumo/android/df;

.field private synthetic c:Lcom/fortumo/android/cv;


# direct methods
.method constructor <init>(Lcom/fortumo/android/cv;Lcom/fortumo/android/cy;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cx;->c:Lcom/fortumo/android/cv;

    iput-object p2, p0, Lcom/fortumo/android/cx;->a:Lcom/fortumo/android/cy;

    iput-object p3, p0, Lcom/fortumo/android/cx;->b:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lcom/fortumo/android/cx;->c:Lcom/fortumo/android/cv;

    invoke-static {v0}, Lcom/fortumo/android/cv;->g(Lcom/fortumo/android/cv;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cx;->a:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->A()Lcom/fortumo/android/bx;

    move-result-object v0

    :try_start_0
    iget-object v1, p0, Lcom/fortumo/android/cx;->a:Lcom/fortumo/android/cy;

    iget-object v2, p0, Lcom/fortumo/android/cx;->b:Lcom/fortumo/android/df;

    iget-object v3, p0, Lcom/fortumo/android/cx;->c:Lcom/fortumo/android/cv;

    iget-object v3, v3, Lcom/fortumo/android/cv;->e:Lcom/fortumo/android/dm;

    invoke-interface {v0, v1, v2, v3}, Lcom/fortumo/android/bx;->a(Lcom/fortumo/android/cy;Lcom/fortumo/android/df;Lcom/fortumo/android/dm;)V
    :try_end_0
    .catch Lcom/fortumo/android/ed; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
