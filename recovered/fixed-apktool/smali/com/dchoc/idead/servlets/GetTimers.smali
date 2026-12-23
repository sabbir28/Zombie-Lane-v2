.class public Lcom/dchoc/idead/servlets/GetTimers;
.super Lcom/dchoc/idead/servlets/ServletRequestWithXml;


# static fields
.field public static final ELEMENT_ACTION4_COUNTDOWN:Ljava/lang/String; = "action4_countdown"

.field public static final ELEMENT_AVAILABLE_HIRE:Ljava/lang/String; = "available_hire"

.field public static final ELEMENT_COUNTDOWN:Ljava/lang/String; = "countdown"

.field public static final ELEMENT_GENERAL:Ljava/lang/String; = "general"

.field public static final ELEMENT_GIFT:Ljava/lang/String; = "gift"

.field public static final ELEMENT_GIFT_ID:Ljava/lang/String; = "itemId"

.field public static final ELEMENT_HIRED_NEIGHBOR:Ljava/lang/String; = "hired_neighbor"

.field public static final ELEMENT_ID:Ljava/lang/String; = "id"

.field public static final ELEMENT_ITEM_ID:Ljava/lang/String; = "item_id"

.field public static final ELEMENT_MAX_HIRE_PER_DAY:Ljava/lang/String; = "maxHiresPerDay"

.field public static final ELEMENT_NEIGHBOR_ID:Ljava/lang/String; = "neighbor_dcgid"

.field public static final ELEMENT_NEIGHBOR_ID2:Ljava/lang/String; = "neighbor_dcgId"

.field public static final ELEMENT_RECIEVER_ID:Ljava/lang/String; = "receiver_dcgId"

.field public static final ELEMENT_SENDER_ID:Ljava/lang/String; = "sender_dcgId"


# instance fields
.field private mCountdown:J

.field private mGeneral:Z

.field private mID:J

.field private mItemID:I

.field private mNeighborID:Ljava/lang/String;

.field private mRecieverID:Ljava/lang/String;

.field private mSenderID:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 2

    const-string v0, "GetTimers"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;-><init>(Ljava/lang/String;Z)V

    return-void
.end method

.method private getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowSocial;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public debug(Ljava/lang/String;)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GetTimersRequest: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public endDocument(Lcom/dchoc/parser/IParser;)V
    .locals 0

    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V

    const-string v0, "general"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mGeneral:Z

    :cond_0
    return-void
.end method

.method public endElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-wide/16 v3, 0x0

    const/4 v2, 0x0

    const-string v0, "neighbor_dcgid"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "neighbor_dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    :cond_0
    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetTimers;->mNeighborID:Ljava/lang/String;

    :cond_1
    :goto_0
    return-void

    :cond_2
    const-string/jumbo v0, "sender_dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetTimers;->mSenderID:Ljava/lang/String;

    goto :goto_0

    :cond_3
    const-string v0, "receiver_dcgId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-object p3, p0, Lcom/dchoc/idead/servlets/GetTimers;->mRecieverID:Ljava/lang/String;

    goto :goto_0

    :cond_4
    const-string v0, "id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {p3, v3, v4}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseLong(Ljava/lang/String;J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mID:J

    goto :goto_0

    :cond_5
    const-string v0, "countdown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {p3, v3, v4}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    iput-wide v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mCountdown:J

    iget-boolean v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mGeneral:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dchoc/idead/servlets/GetTimers;->mCountdown:J

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/dchoc/idead/player/PlayerProfile;->setHireCountdown(J)V

    goto :goto_0

    :cond_6
    const-string v0, "action4_countdown"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mNeighborID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/servlets/GetTimers;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getActionsLeft()I

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsLeft(I)V

    goto :goto_0

    :cond_7
    const-string v0, "available_hire"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {p3, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setHiresLeft(I)V

    goto :goto_0

    :cond_8
    const-string v0, "maxHiresPerDay"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-static {p3, v2}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->setHiresMax(I)V

    goto :goto_0

    :cond_9
    const-string v0, "item_id"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "itemId"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    :cond_a
    const/4 v0, -0x1

    invoke-static {p3, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->parseInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mItemID:I

    goto/16 :goto_0

    :cond_b
    const-string v0, "hired_neighbor"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mNeighborID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/servlets/GetTimers;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-eqz v0, :cond_1

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->setHired(Z)V

    goto/16 :goto_0

    :cond_c
    const-string v0, "gift"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mRecieverID:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/servlets/GetTimers;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v0

    if-nez v0, :cond_d

    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_1

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/dchoc/idead/servlets/GetTimers;->mCountdown:J

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/player/NeighborGift;->setCountdown(J)V

    goto/16 :goto_0

    :cond_d
    iget v1, p0, Lcom/dchoc/idead/servlets/GetTimers;->mItemID:I

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/player/NeighborProfile;->getGift(I)Lcom/dchoc/idead/player/NeighborGift;

    move-result-object v0

    goto :goto_1
.end method

.method public init()V
    .locals 0

    invoke-virtual {p0}, Lcom/dchoc/idead/servlets/GetTimers;->clearParameters()V

    return-void
.end method

.method public startDocument(Lcom/dchoc/parser/IParser;)V
    .locals 10

    const-wide/16 v8, 0x1

    const/4 v2, 0x0

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowSocial;->getNeighbors()Ljava/util/Vector;

    move-result-object v4

    move v1, v2

    :goto_0
    invoke-virtual {v4}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v4, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v3

    const/16 v5, 0x9d2

    if-ne v3, v5, :cond_1

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/NeighborProfile;->setHired(Z)V

    invoke-static {}, Lcom/dchoc/idead/GameEngineUtils;->getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v3

    if-eq v0, v3, :cond_2

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/player/NeighborProfile;->setActionsLeft(I)V

    :cond_2
    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getGifts()Ljava/util/Vector;

    move-result-object v5

    move v3, v2

    :goto_1
    invoke-virtual {v5}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_0

    invoke-virtual {v5, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/player/NeighborGift;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/player/NeighborGift;->setStatus(I)V

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v6

    sub-long/2addr v6, v8

    invoke-virtual {v0, v6, v7}, Lcom/dchoc/idead/player/NeighborGift;->setCountdown(J)V

    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    sub-long/2addr v0, v8

    invoke-static {v0, v1}, Lcom/dchoc/idead/player/PlayerProfile;->setHireCountdown(J)V

    iput-boolean v2, p0, Lcom/dchoc/idead/servlets/GetTimers;->mGeneral:Z

    return-void
.end method

.method public startElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V
    .locals 1

    invoke-super {p0, p1, p2}, Lcom/dchoc/idead/servlets/ServletRequestWithXml;->startElement(Lcom/dchoc/parser/IParser;Ljava/lang/String;)V

    const-string v0, "general"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/servlets/GetTimers;->mGeneral:Z

    :cond_0
    return-void
.end method
