.class public Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;
.super Ljava/lang/Object;
.source "WeakIdentityHashMap.java"

# interfaces
.implements Ljava/util/Map;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Map",
        "<TK;TV;>;"
    }
.end annotation


# instance fields
.field private backingStore:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map",
            "<",
            "Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap",
            "<TK;TV;>.IdentityWeakReference;TV;>;"
        }
    .end annotation
.end field

.field private final queue:Ljava/lang/ref/ReferenceQueue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/ReferenceQueue",
            "<TK;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/ref/ReferenceQueue;

    invoke-direct {v0}, Ljava/lang/ref/ReferenceQueue;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->queue:Ljava/lang/ref/ReferenceQueue;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    return-void
.end method

.method static synthetic access$000(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;)Ljava/lang/ref/ReferenceQueue;
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->queue:Ljava/lang/ref/ReferenceQueue;

    return-object v0
.end method

.method private declared-synchronized reap()V
    .locals 4

    monitor-enter p0

    :try_start_0
    iget-object v3, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->queue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v3}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_0

    move-object v0, v2

    check-cast v0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    move-object v1, v0

    iget-object v3, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->queue:Ljava/lang/ref/ReferenceQueue;

    invoke-virtual {v3}, Ljava/lang/ref/ReferenceQueue;->poll()Ljava/lang/ref/Reference;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v2

    goto :goto_0

    :cond_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v3

    monitor-exit p0

    throw v3
.end method


# virtual methods
.method public clear()V
    .locals 1

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 2

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    new-instance v1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-direct {v1, p0, p1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;-><init>(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public containsValue(Ljava/lang/Object;)Z
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public entrySet()Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<",
            "Ljava/util/Map$Entry",
            "<TK;TV;>;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    iget-object v6, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-virtual {v6}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    new-instance v0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$1;

    invoke-direct {v0, p0, v2, v5}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$1;-><init>(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v4, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v4}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v6

    return-object v6
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 2

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    check-cast p1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;

    iget-object v1, p1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    new-instance v1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-direct {v1, p0, p1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;-><init>(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->hashCode()I

    move-result v0

    return v0
.end method

.method public isEmpty()Z
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set",
            "<TK;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iget-object v3, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-virtual {v1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-static {v2}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    return-object v3
.end method

.method public put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    new-instance v1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-direct {v1, p0, p1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;-><init>(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;Ljava/lang/Object;)V

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public putAll(Ljava/util/Map;)V
    .locals 1

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public remove(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    new-instance v1, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;

    invoke-direct {v1, p0, p1}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap$IdentityWeakReference;-><init>(Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public size()I
    .locals 1

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    return v0
.end method

.method public values()Ljava/util/Collection;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection",
            "<TV;>;"
        }
    .end annotation

    invoke-direct {p0}, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->reap()V

    iget-object v0, p0, Lcom/flurry/org/apache/avro/util/WeakIdentityHashMap;->backingStore:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    return-object v0
.end method
