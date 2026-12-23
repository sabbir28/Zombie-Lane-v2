.class final Lcom/fortumo/android/de;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/ec;


# instance fields
.field private synthetic a:Lcom/fortumo/android/dd;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dd;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/de;->a:Lcom/fortumo/android/dd;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/df;)V
    .locals 3

    invoke-virtual {p1}, Lcom/fortumo/android/df;->f()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    const-string v1, "billing type"

    const-string v2, "offer"

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Purchase successful"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/de;->a:Lcom/fortumo/android/dd;

    iget-object v0, v0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v0}, Lcom/fortumo/android/dc;->c(Lcom/fortumo/android/dc;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/fortumo/android/df;->a(Landroid/content/Context;)V

    iget-object v0, p0, Lcom/fortumo/android/de;->a:Lcom/fortumo/android/dd;

    iget-object v0, v0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v0}, Lcom/fortumo/android/dc;->b(Lcom/fortumo/android/dc;)Lcom/fortumo/android/dm;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-virtual {p1}, Lcom/fortumo/android/df;->f()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/de;->a:Lcom/fortumo/android/dd;

    iget-object v0, v0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v0}, Lcom/fortumo/android/dc;->b(Lcom/fortumo/android/dc;)Lcom/fortumo/android/dm;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    goto :goto_0
.end method
