.class public Lcom/dchoc/amagicbox/EventsQueue;
.super Ljava/lang/Object;
.source "EventsQueue.java"


# static fields
.field private static maxSize:I


# instance fields
.field private batchSize:I

.field private dbStore:Lcom/dchoc/amagicbox/DBStore;

.field private size:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x7530

    sput v0, Lcom/dchoc/amagicbox/EventsQueue;->maxSize:I

    return-void
.end method

.method protected constructor <init>(Landroid/content/Context;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lcom/dchoc/amagicbox/DBStore;->getInstance(Landroid/content/Context;)Lcom/dchoc/amagicbox/DBStore;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->dbStore:Lcom/dchoc/amagicbox/DBStore;

    iput p2, p0, Lcom/dchoc/amagicbox/EventsQueue;->batchSize:I

    return-void
.end method


# virtual methods
.method protected deleteAll()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->dbStore:Lcom/dchoc/amagicbox/DBStore;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/DBStore;->deleteAll()V

    return-void
.end method

.method protected deleteBatch()V
    .locals 2

    iget-object v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->dbStore:Lcom/dchoc/amagicbox/DBStore;

    iget v1, p0, Lcom/dchoc/amagicbox/EventsQueue;->batchSize:I

    invoke-virtual {v0, v1}, Lcom/dchoc/amagicbox/DBStore;->deleteEvents(I)V

    return-void
.end method

.method protected enqueue(Lcom/dchoc/amagicbox/Event;)V
    .locals 2

    iget v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->size:I

    sget v1, Lcom/dchoc/amagicbox/EventsQueue;->maxSize:I

    if-le v0, v1, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/amagicbox/EventsQueue;->deleteBatch()V

    :cond_0
    iget-object v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->dbStore:Lcom/dchoc/amagicbox/DBStore;

    invoke-virtual {v0, p1}, Lcom/dchoc/amagicbox/DBStore;->insertEvents(Lcom/dchoc/amagicbox/Event;)V

    return-void
.end method

.method protected peekBatch()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/dchoc/amagicbox/Event;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->dbStore:Lcom/dchoc/amagicbox/DBStore;

    iget v1, p0, Lcom/dchoc/amagicbox/EventsQueue;->batchSize:I

    invoke-virtual {v0, v1}, Lcom/dchoc/amagicbox/DBStore;->getEvents(I)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method protected size()I
    .locals 1

    iget-object v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->dbStore:Lcom/dchoc/amagicbox/DBStore;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/DBStore;->getAllEventsCount()I

    move-result v0

    iput v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->size:I

    iget v0, p0, Lcom/dchoc/amagicbox/EventsQueue;->size:I

    return v0
.end method
