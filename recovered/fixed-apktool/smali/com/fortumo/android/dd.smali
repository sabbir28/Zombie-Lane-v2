.class final Lcom/fortumo/android/dd;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field final synthetic a:Lcom/fortumo/android/dc;

.field private synthetic b:Lcom/fortumo/android/df;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dc;Lcom/fortumo/android/df;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    iput-object p2, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    const/4 v2, 0x0

    iget-object v0, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    invoke-virtual {v0}, Lcom/fortumo/android/df;->m()V

    iget-object v0, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    invoke-virtual {v0, v2}, Lcom/fortumo/android/df;->a(I)V

    iget-object v0, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    iget-object v1, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    iget-object v1, v1, Lcom/fortumo/android/dc;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->b(Landroid/database/sqlite/SQLiteDatabase;)Z

    iget-object v0, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v0}, Lcom/fortumo/android/dc;->a(Lcom/fortumo/android/dc;)Lcom/fortumo/android/cy;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->t()Lcom/fortumo/android/cd;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/fortumo/android/cd;->a(I)Lcom/fortumo/android/bx;

    move-result-object v0

    check-cast v0, Lcom/fortumo/android/ca;

    invoke-virtual {v0}, Lcom/fortumo/android/ca;->c()V

    if-eqz v0, :cond_0

    :try_start_0
    const-string v1, "Offers: notify server"

    invoke-static {v1}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v1}, Lcom/fortumo/android/dc;->a(Lcom/fortumo/android/dc;)Lcom/fortumo/android/cy;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    iget-object v3, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v3}, Lcom/fortumo/android/dc;->b(Lcom/fortumo/android/dc;)Lcom/fortumo/android/dm;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/fortumo/android/ca;->a(Lcom/fortumo/android/cy;Lcom/fortumo/android/df;Lcom/fortumo/android/dm;)V

    iget-object v0, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/fortumo/android/df;->a(I)V
    :try_end_0
    .catch Lcom/fortumo/android/ed; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    new-instance v0, Lcom/fortumo/android/eb;

    iget-object v1, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v1}, Lcom/fortumo/android/dc;->c(Lcom/fortumo/android/dc;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    iget-object v2, v2, Lcom/fortumo/android/dc;->a:Landroid/database/sqlite/SQLiteDatabase;

    invoke-direct {v0, v1, v2}, Lcom/fortumo/android/eb;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    iget-object v1, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    new-instance v2, Lcom/fortumo/android/de;

    invoke-direct {v2, p0}, Lcom/fortumo/android/de;-><init>(Lcom/fortumo/android/dd;)V

    const/4 v3, 0x1

    const/16 v4, 0x16

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/df;Lcom/fortumo/android/ec;ZI)V

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v0}, Lcom/fortumo/android/dc;->b(Lcom/fortumo/android/dc;)Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/dd;->a:Lcom/fortumo/android/dc;

    invoke-static {v0}, Lcom/fortumo/android/dc;->b(Lcom/fortumo/android/dc;)Lcom/fortumo/android/dm;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/dd;->b:Lcom/fortumo/android/df;

    invoke-interface {v0, v1}, Lcom/fortumo/android/dm;->a(Lcom/fortumo/android/df;)V

    :cond_1
    return-void

    :catch_0
    move-exception v0

    const-string v0, "Offers: notify failed"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    goto :goto_0
.end method
