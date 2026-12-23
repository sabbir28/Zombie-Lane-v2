.class final Lcom/fortumo/android/dq;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/fortumo/android/ds;


# instance fields
.field final synthetic a:Lcom/fortumo/android/dk;

.field private synthetic b:Lcom/fortumo/android/ew;

.field private synthetic c:Lcom/fortumo/android/dp;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dp;Lcom/fortumo/android/dk;Lcom/fortumo/android/ew;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    iput-object p2, p0, Lcom/fortumo/android/dq;->a:Lcom/fortumo/android/dk;

    iput-object p3, p0, Lcom/fortumo/android/dq;->b:Lcom/fortumo/android/ew;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Lcom/fortumo/android/cy;)V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/fortumo/android/ds;->a(Lcom/fortumo/android/cy;)V

    new-instance v0, Lcom/fortumo/android/dr;

    invoke-direct {v0, p0}, Lcom/fortumo/android/dr;-><init>(Lcom/fortumo/android/dq;)V

    invoke-virtual {v0}, Lcom/fortumo/android/dr;->start()V

    :cond_0
    return-void
.end method

.method public final a(Ljava/io/IOException;)V
    .locals 5

    instance-of v0, p1, Lcom/fortumo/android/ed;

    if-eqz v0, :cond_0

    move-object v0, p1

    check-cast v0, Lcom/fortumo/android/ed;

    invoke-virtual {v0}, Lcom/fortumo/android/ed;->c()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/fortumo/android/dq;->a:Lcom/fortumo/android/dk;

    iget-object v1, p0, Lcom/fortumo/android/dq;->b:Lcom/fortumo/android/ew;

    iget v1, v1, Lcom/fortumo/android/ew;->a:I

    iget-object v2, p0, Lcom/fortumo/android/dq;->b:Lcom/fortumo/android/ew;

    iget v2, v2, Lcom/fortumo/android/ew;->b:I

    invoke-virtual {v0, v1, v2}, Lcom/fortumo/android/dk;->a(II)Lcom/fortumo/android/cy;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v1, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v1}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v1}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/fortumo/android/ds;->a(Lcom/fortumo/android/cy;)V
    :try_end_0
    .catch Lcom/fortumo/android/ed; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    return-void

    :sswitch_0
    iget-object v0, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V

    goto :goto_0

    :cond_2
    :try_start_1
    iget-object v0, p0, Lcom/fortumo/android/dq;->a:Lcom/fortumo/android/dk;

    invoke-virtual {v0}, Lcom/fortumo/android/dk;->a()Z

    iget-object v0, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v0}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v0

    new-instance v1, Lcom/fortumo/android/ed;

    const/4 v2, 0x1

    const/4 v3, -0x2

    const-string v4, "Offline xml is not valid or is not exist."

    invoke-direct {v1, v2, v3, v4}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    invoke-interface {v0, v1}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V
    :try_end_1
    .catch Lcom/fortumo/android/ed; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v1}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lcom/fortumo/android/dq;->c:Lcom/fortumo/android/dp;

    invoke-static {v1}, Lcom/fortumo/android/dp;->a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;

    move-result-object v1

    invoke-interface {v1, v0}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x9 -> :sswitch_0
        0x2 -> :sswitch_0
        0x3 -> :sswitch_0
        0x5 -> :sswitch_0
        0x6 -> :sswitch_0
        0x7 -> :sswitch_0
        0x1f -> :sswitch_0
        0x20 -> :sswitch_0
        0x33 -> :sswitch_0
        0x47 -> :sswitch_0
        0x48 -> :sswitch_0
    .end sparse-switch
.end method
