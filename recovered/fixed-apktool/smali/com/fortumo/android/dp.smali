.class public Lcom/fortumo/android/dp;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/ds;

.field private b:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic a(Lcom/fortumo/android/dp;)Lcom/fortumo/android/ds;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dp;->a:Lcom/fortumo/android/ds;

    return-object v0
.end method


# virtual methods
.method public final a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    const/4 v3, -0x1

    const/4 v0, 0x1

    :try_start_0
    invoke-static {p1}, Lcom/fortumo/android/eu;->f(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance v0, Lcom/fortumo/android/ed;

    const/4 v1, 0x1

    const/16 v2, -0x48

    const-string v3, "Airplane mode is enabled."

    invoke-direct {v0, v1, v2, v3}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0
    :try_end_0
    .catch Lcom/fortumo/android/ed; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    move-exception v0

    iget-object v1, p0, Lcom/fortumo/android/dp;->a:Lcom/fortumo/android/ds;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/fortumo/android/dp;->a:Lcom/fortumo/android/ds;

    invoke-interface {v1, v0}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    :try_start_1
    invoke-static {p1}, Lcom/fortumo/android/eu;->b(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v0, Lcom/fortumo/android/ed;

    const/4 v1, 0x1

    const/16 v2, -0x47

    const-string v3, "No SIM card installed or SIM card isn\'t ready."

    invoke-direct {v0, v1, v2, v3}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {}, Lcom/fortumo/android/eu;->a()Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v0, Lcom/fortumo/android/ed;

    const/4 v1, 0x1

    const/16 v2, -0x49

    const-string v3, "Device isn\'t registered to a network."

    invoke-direct {v0, v1, v2, v3}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    throw v0
    :try_end_1
    .catch Lcom/fortumo/android/ed; {:try_start_1 .. :try_end_1} :catch_0

    :cond_3
    invoke-static {p1}, Lcom/fortumo/android/eu;->c(Landroid/content/Context;)Lcom/fortumo/android/ew;

    move-result-object v2

    iget v1, v2, Lcom/fortumo/android/ew;->a:I

    if-eq v1, v3, :cond_4

    iget v1, v2, Lcom/fortumo/android/ew;->b:I

    if-ne v1, v3, :cond_5

    :cond_4
    iget-object v1, p0, Lcom/fortumo/android/dp;->a:Lcom/fortumo/android/ds;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/fortumo/android/dp;->a:Lcom/fortumo/android/ds;

    new-instance v2, Lcom/fortumo/android/ed;

    const/4 v3, -0x7

    const-string v4, "Couldn\'t detect mcc and/or mnc"

    invoke-direct {v2, v0, v3, v4}, Lcom/fortumo/android/ed;-><init>(ZILjava/lang/String;)V

    invoke-interface {v1, v2}, Lcom/fortumo/android/ds;->a(Ljava/io/IOException;)V

    goto :goto_0

    :cond_5
    new-instance v3, Lcom/fortumo/android/dk;

    invoke-direct {v3, p1, p2, p3}, Lcom/fortumo/android/dk;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fortumo/android/dp;->b:Ljava/lang/String;

    invoke-virtual {v3, v1}, Lcom/fortumo/android/dk;->a(Ljava/lang/String;)V

    :try_start_2
    iget v1, v2, Lcom/fortumo/android/ew;->a:I

    iget v4, v2, Lcom/fortumo/android/ew;->b:I

    invoke-virtual {v3, v1, v4}, Lcom/fortumo/android/dk;->a(II)Lcom/fortumo/android/cy;
    :try_end_2
    .catch Lcom/fortumo/android/ed; {:try_start_2 .. :try_end_2} :catch_1

    move-result-object v1

    if-nez v1, :cond_6

    :goto_1
    move v1, v0

    :goto_2
    new-instance v0, Lcom/fortumo/android/el;

    invoke-direct {v0, p1, v1}, Lcom/fortumo/android/el;-><init>(Landroid/content/Context;Z)V

    new-instance v1, Lcom/fortumo/android/dq;

    invoke-direct {v1, p0, v3, v2}, Lcom/fortumo/android/dq;-><init>(Lcom/fortumo/android/dp;Lcom/fortumo/android/dk;Lcom/fortumo/android/ew;)V

    iget v4, v2, Lcom/fortumo/android/ew;->a:I

    iget v5, v2, Lcom/fortumo/android/ew;->b:I

    iget-object v6, p0, Lcom/fortumo/android/dp;->b:Ljava/lang/String;

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v6}, Lcom/fortumo/android/el;->a(Lcom/fortumo/android/ds;Ljava/lang/String;Ljava/lang/String;IILjava/lang/String;)V

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    goto :goto_1

    :catch_1
    move-exception v1

    move v1, v0

    goto :goto_2
.end method

.method public final a(Lcom/fortumo/android/ds;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dp;->a:Lcom/fortumo/android/ds;

    return-void
.end method

.method public final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dp;->b:Ljava/lang/String;

    return-void
.end method
