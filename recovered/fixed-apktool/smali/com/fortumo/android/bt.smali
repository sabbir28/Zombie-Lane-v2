.class final Lcom/fortumo/android/bt;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoService;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoService;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bt;->a:Lcom/fortumo/android/FortumoService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/bt;->a:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/bt;->a:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a([Lcom/fortumo/android/cz;)V

    :cond_0
    return-void
.end method
