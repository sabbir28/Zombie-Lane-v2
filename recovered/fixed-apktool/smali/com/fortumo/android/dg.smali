.class public final Lcom/fortumo/android/dg;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/df;

.field private b:Lcom/fortumo/android/cy;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lcom/fortumo/android/cy;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fortumo/android/dg;->b:Lcom/fortumo/android/cy;

    new-instance v0, Lcom/fortumo/android/df;

    invoke-direct {v0}, Lcom/fortumo/android/df;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;J)J

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->d()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->b(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->c(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const-string/jumbo v1, "unknown"

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->d(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const-string/jumbo v1, "unknown"

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->e(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    :cond_0
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;J)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/fortumo/android/df;

    invoke-direct {v0}, Lcom/fortumo/android/df;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {v0, p3, p4}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;J)J

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {v0, p1}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {v0, p2}, Lcom/fortumo/android/df;->c(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const-string/jumbo v1, "unknown"

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->d(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const-string/jumbo v1, "unknown"

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->e(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public static b(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_0

    const-string v0, "[^A-Z_a-z0-9\\-]"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const/16 v3, 0x20

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method


# virtual methods
.method public final a()Lcom/fortumo/android/df;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    return-object v0
.end method

.method public final a(I)Lcom/fortumo/android/dg;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dg;->b:Lcom/fortumo/android/cy;

    invoke-virtual {v0, p1}, Lcom/fortumo/android/cy;->a(I)Lcom/fortumo/android/do;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/fortumo/android/dg;->a(Lcom/fortumo/android/do;)Lcom/fortumo/android/dg;

    return-object p0
.end method

.method public final a(Lcom/fortumo/android/do;)Lcom/fortumo/android/dg;
    .locals 3

    iget-object v0, p0, Lcom/fortumo/android/dg;->b:Lcom/fortumo/android/cy;

    invoke-virtual {v0}, Lcom/fortumo/android/cy;->m()I

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const-string/jumbo v1, "unknown"

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->d(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const-string/jumbo v1, "unknown"

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->e(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "SKU from price: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p1}, Lcom/fortumo/android/do;->u()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->u()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->f(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->g(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->a()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->h(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->b()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->i(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->t()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->j(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->r()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->q()D

    move-result-wide v1

    invoke-static {v0, v1, v2}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;D)D

    :cond_0
    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->h()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->k(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->o()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->l(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->n()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->m(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->j()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/fortumo/android/do;->k()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p1}, Lcom/fortumo/android/do;->i()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->j()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->n(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->i()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->o(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->k()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->p(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->m()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->q(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->l()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;I)I

    :cond_1
    :goto_1
    return-object p0

    :cond_2
    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->g()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->d(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-virtual {p1}, Lcom/fortumo/android/do;->f()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->e(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    goto/16 :goto_0

    :cond_3
    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->a(Lcom/fortumo/android/df;I)I

    goto :goto_1
.end method

.method public final a(Ljava/lang/String;)Lcom/fortumo/android/dg;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {v0, p1}, Lcom/fortumo/android/df;->s(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    return-object p0
.end method

.method public final a(Ljava/lang/String;I)Lcom/fortumo/android/dg;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {p1}, Lcom/fortumo/android/dg;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/fortumo/android/df;->r(Lcom/fortumo/android/df;Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lcom/fortumo/android/dg;->a:Lcom/fortumo/android/df;

    invoke-static {v0, p2}, Lcom/fortumo/android/df;->b(Lcom/fortumo/android/df;I)I

    return-object p0
.end method
