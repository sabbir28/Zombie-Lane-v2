.class public final Lcom/fortumo/android/cj;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private a:Lcom/fortumo/android/cg;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/fortumo/android/cg;

    invoke-direct {v0}, Lcom/fortumo/android/cg;-><init>()V

    iput-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    return-void
.end method


# virtual methods
.method public final a()Lcom/fortumo/android/cg;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    return-object v0
.end method

.method public final a(Ljava/lang/String;)Lcom/fortumo/android/cj;
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    iget-object v0, v0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    new-instance v1, Lcom/fortumo/android/cq;

    invoke-direct {v1, p1}, Lcom/fortumo/android/cq;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)Lcom/fortumo/android/cj;
    .locals 9

    iget-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    iget-object v8, v0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    new-instance v0, Lcom/fortumo/android/cm;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move v6, p6

    move/from16 v7, p7

    invoke-direct/range {v0 .. v7}, Lcom/fortumo/android/cm;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IZ)V

    invoke-virtual {v8, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final a(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)Lcom/fortumo/android/cj;
    .locals 8

    iget-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    iget-object v7, v0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    new-instance v0, Lcom/fortumo/android/cf;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/fortumo/android/cf;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;Z)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final a(Ljava/lang/String;[Lcom/fortumo/android/ck;IILjava/lang/String;Z)Lcom/fortumo/android/cj;
    .locals 8

    iget-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    iget-object v7, v0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    new-instance v0, Lcom/fortumo/android/co;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/fortumo/android/co;-><init>(Ljava/lang/String;[Lcom/fortumo/android/ck;IILjava/lang/String;Z)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final b(Ljava/lang/String;)Lcom/fortumo/android/cj;
    .locals 2

    new-instance v0, Lcom/fortumo/android/cr;

    invoke-direct {v0, p1}, Lcom/fortumo/android/cr;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/cr;->a(Lcom/fortumo/android/cl;)V

    iget-object v1, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    iget-object v1, v1, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method public final b(Ljava/lang/String;[Lcom/fortumo/android/ck;IILjava/lang/String;Z)Lcom/fortumo/android/cj;
    .locals 8

    iget-object v0, p0, Lcom/fortumo/android/cj;->a:Lcom/fortumo/android/cg;

    iget-object v7, v0, Lcom/fortumo/android/cg;->a:Ljava/util/ArrayList;

    new-instance v0, Lcom/fortumo/android/cp;

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move-object v5, p5

    move v6, p6

    invoke-direct/range {v0 .. v6}, Lcom/fortumo/android/cp;-><init>(Ljava/lang/String;[Lcom/fortumo/android/ck;IILjava/lang/String;Z)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method
