.class final Lcom/fortumo/android/bs;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoService;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoService;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bs;->a:Lcom/fortumo/android/FortumoService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/bs;->a:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/bs;->a:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bs;->a:Lcom/fortumo/android/FortumoService;

    invoke-static {v1}, Lcom/fortumo/android/FortumoService;->c(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/cy;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/cy;->s()[Lcom/fortumo/android/cz;

    move-result-object v1

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a([Lcom/fortumo/android/cz;)V

    :cond_0
    return-void
.end method
