.class public Lcom/dchoc/idead/events/EventManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_EVENT_CAPACITY:I = 0x18

.field private static smEvents:Ljava/util/Vector;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addEvent(Lcom/dchoc/idead/events/TimedEvent;)V
    .locals 1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/events/TimedEvent;->setActive(Z)V

    invoke-virtual {p0}, Lcom/dchoc/idead/events/TimedEvent;->getDelay()I

    move-result v0

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/events/EventManager;->smEvents:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/dchoc/idead/events/TimedEvent;->execute()V

    goto :goto_0
.end method

.method public static init()V
    .locals 2

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0x18

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/events/EventManager;->smEvents:Ljava/util/Vector;

    return-void
.end method

.method public static logicUpdate(I)I
    .locals 6

    const/4 v3, 0x0

    const/4 v1, 0x0

    move v2, v3

    :goto_0
    sget-object v0, Lcom/dchoc/idead/events/EventManager;->smEvents:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v2, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/events/EventManager;->smEvents:Ljava/util/Vector;

    invoke-virtual {v0, v2}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/events/TimedEvent;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/events/TimedEvent;->logicUpdate(I)I

    move-result v4

    const/4 v5, 0x2

    if-ne v4, v5, :cond_3

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/events/TimedEvent;->getTimeLeft()I

    move-result v4

    invoke-virtual {v1}, Lcom/dchoc/idead/events/TimedEvent;->getTimeLeft()I

    move-result v5

    if-ge v4, v5, :cond_3

    :cond_0
    :goto_1
    add-int/lit8 v1, v2, 0x1

    move v2, v1

    move-object v1, v0

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Lcom/dchoc/idead/events/TimedEvent;->execute()V

    sget-object v0, Lcom/dchoc/idead/events/EventManager;->smEvents:Ljava/util/Vector;

    invoke-static {v1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->fastRemove(Ljava/lang/Object;Ljava/util/Vector;)V

    :cond_2
    return v3

    :cond_3
    move-object v0, v1

    goto :goto_1
.end method

.method public static removeEvent(Lcom/dchoc/idead/events/TimedEvent;)V
    .locals 1

    if-nez p0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/idead/events/EventManager;->smEvents:Ljava/util/Vector;

    invoke-virtual {v0, p0}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    goto :goto_0
.end method
