.class final Lcom/fortumo/android/bq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/df;

.field private synthetic b:Lcom/fortumo/android/FortumoService;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoService;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bq;->b:Lcom/fortumo/android/FortumoService;

    iput-object p2, p0, Lcom/fortumo/android/bq;->a:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/bq;->b:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/bq;->b:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bq;->a:Lcom/fortumo/android/df;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    :cond_0
    return-void
.end method
