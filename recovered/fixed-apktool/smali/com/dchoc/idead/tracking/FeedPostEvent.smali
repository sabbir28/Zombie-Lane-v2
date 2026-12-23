.class public Lcom/dchoc/idead/tracking/FeedPostEvent;
.super Lcom/dchoc/idead/tracking/Event;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x3

    const/4 v1, 0x7

    const/4 v2, 0x5

    invoke-direct {p0, v0, v1, v2}, Lcom/dchoc/idead/tracking/Event;-><init>(III)V

    const/16 v0, 0x11

    invoke-virtual {p0, v0, p1}, Lcom/dchoc/idead/tracking/FeedPostEvent;->setParameter(ILjava/lang/String;)V

    if-eqz p2, :cond_0

    const/16 v0, 0x23

    invoke-virtual {p0, v0, p2}, Lcom/dchoc/idead/tracking/FeedPostEvent;->setParameter(ILjava/lang/String;)V

    :cond_0
    return-void
.end method
