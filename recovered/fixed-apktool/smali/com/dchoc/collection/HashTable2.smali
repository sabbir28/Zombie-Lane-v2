.class public Lcom/dchoc/collection/HashTable2;
.super Lcom/dchoc/collection/HashTable;


# direct methods
.method public constructor <init>(I)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/dchoc/collection/HashTable;-><init>(I)V

    return-void
.end method


# virtual methods
.method protected createNode(IILjava/lang/Object;)Lcom/dchoc/collection/HashTableNode;
    .locals 1

    new-instance v0, Lcom/dchoc/collection/HashTableNode2;

    invoke-direct {v0, p1, p2, p3}, Lcom/dchoc/collection/HashTableNode2;-><init>(IILjava/lang/Object;)V

    return-object v0
.end method
