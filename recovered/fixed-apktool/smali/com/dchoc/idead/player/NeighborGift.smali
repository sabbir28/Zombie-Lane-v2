.class public Lcom/dchoc/idead/player/NeighborGift;
.super Ljava/lang/Object;


# static fields
.field public static final ID_INVALID:J = -0x1L

.field public static final STATUS_ACCEPTED:I = 0x1

.field public static final STATUS_CANCELLED:I = 0x3

.field public static final STATUS_INVALID:I = -0x1

.field public static final STATUS_NAMES:[Ljava/lang/String;

.field public static final STATUS_NONE:I = 0x0

.field public static final STATUS_RECEIVED:I = 0x2

.field public static final STATUS_SENT:I = 0x4


# instance fields
.field private mAcceptGift:Lcom/dchoc/idead/servlets/AcceptGift;

.field private mAmount:I

.field private mCountdown:J

.field private mGift:Lcom/dchoc/idead/items/GiftItem;

.field private mID:J

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mSendGift:Lcom/dchoc/idead/servlets/SendGift;

.field private mStatus:I

.field private mTracking:Lcom/dchoc/idead/tracking/GiftSendEvent;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x5

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "none"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "accepted"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "received"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "cancelled"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string/jumbo v2, "sent"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/player/NeighborGift;->STATUS_NAMES:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iput-object p2, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    iput-wide p3, p0, Lcom/dchoc/idead/player/NeighborGift;->mID:J

    iput p5, p0, Lcom/dchoc/idead/player/NeighborGift;->mAmount:I

    new-instance v0, Lcom/dchoc/idead/servlets/AcceptGift;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/AcceptGift;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mAcceptGift:Lcom/dchoc/idead/servlets/AcceptGift;

    new-instance v0, Lcom/dchoc/idead/servlets/SendGift;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/SendGift;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mSendGift:Lcom/dchoc/idead/servlets/SendGift;

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mStatus:I

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mCountdown:J

    new-instance v0, Lcom/dchoc/idead/tracking/GiftSendEvent;

    invoke-virtual {p2}, Lcom/dchoc/idead/items/GiftItem;->getID()I

    move-result v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/dchoc/idead/tracking/GiftSendEvent;-><init>(ILjava/lang/String;)V

    iput-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mTracking:Lcom/dchoc/idead/tracking/GiftSendEvent;

    return-void
.end method


# virtual methods
.method public accept(Z)V
    .locals 4

    iget v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mStatus:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mAcceptGift:Lcom/dchoc/idead/servlets/AcceptGift;

    invoke-virtual {v0, p0, p1}, Lcom/dchoc/idead/servlets/AcceptGift;->init(Lcom/dchoc/idead/player/NeighborGift;Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mAcceptGift:Lcom/dchoc/idead/servlets/AcceptGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AcceptGift;->execute()V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mTracking:Lcom/dchoc/idead/tracking/GiftSendEvent;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/tracking/GiftSendEvent;->trackAccept(Z)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : Gift - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Accept Gift AllJoyn"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    :goto_2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Accept Gift AllJoyn"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    goto/16 :goto_2

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    :goto_3
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : Gift - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Accept Gift"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    :goto_4
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CLICKED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Accept Gift"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    goto/16 :goto_4
.end method

.method public canSend()Z
    .locals 4

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mSendGift:Lcom/dchoc/idead/servlets/SendGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SendGift;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getCountdownLeft()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->isLockedByLevel()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getAmount()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mAmount:I

    return v0
.end method

.method public getCountdownLeft()J
    .locals 4

    const-wide/16 v0, 0x0

    iget-wide v2, p0, Lcom/dchoc/idead/player/NeighborGift;->mCountdown:J

    cmp-long v2, v2, v0

    if-nez v2, :cond_0

    :goto_0
    return-wide v0

    :cond_0
    iget-wide v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mCountdown:J

    invoke-static {v0, v1}, Lcom/dchoc/idead/Timing;->getCoundownLeft(J)J

    move-result-wide v0

    goto :goto_0
.end method

.method public getGiftItem()Lcom/dchoc/idead/items/GiftItem;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    return-object v0
.end method

.method public getID()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mID:J

    return-wide v0
.end method

.method public getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public getStatus()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mStatus:I

    return v0
.end method

.method public isAccepted()Z
    .locals 2

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mStatus:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isAccepting()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mAcceptGift:Lcom/dchoc/idead/servlets/AcceptGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/AcceptGift;->isWaitingForResponse()Z

    move-result v0

    return v0
.end method

.method public isSending()Z
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mSendGift:Lcom/dchoc/idead/servlets/SendGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SendGift;->isWaitingForResponse()Z

    move-result v0

    return v0
.end method

.method public isSent()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mStatus:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public send()V
    .locals 4

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->canSend()Z

    move-result v0

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mSendGift:Lcom/dchoc/idead/servlets/SendGift;

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/servlets/SendGift;->init(Lcom/dchoc/idead/player/NeighborGift;)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mSendGift:Lcom/dchoc/idead/servlets/SendGift;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SendGift;->execute()V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mTracking:Lcom/dchoc/idead/tracking/GiftSendEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/GiftSendEvent;->trackSend()V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : Gift - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Send Gift AllJoyn"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    :goto_2
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Send Gift AllJoyn"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Recipient PUid"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_1
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_1

    :cond_2
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    goto/16 :goto_2

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    :goto_3
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Neighbor Id - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, p0, Lcom/dchoc/idead/player/NeighborGift;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v3}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " : Gift - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Send Gift"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesType()I

    move-result v0

    iget-object v1, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v1}, Lcom/dchoc/idead/items/GiftItem;->getCreatesID()I

    move-result v1

    invoke-static {v0, v1}, Lcom/dchoc/idead/items/ItemManager;->getItem(II)Lcom/dchoc/idead/items/Item;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/items/Item;->getTitle()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    :goto_4
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Send Gift"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "1"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "90"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Recipient PUid"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->GIFT:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_4
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_3

    :cond_5
    iget-object v0, p0, Lcom/dchoc/idead/player/NeighborGift;->mGift:Lcom/dchoc/idead/items/GiftItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/GiftItem;->getCreatesAmount()I

    move-result v0

    invoke-virtual {p0}, Lcom/dchoc/idead/player/NeighborGift;->getAmount()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    goto/16 :goto_4
.end method

.method public setCountdown(J)V
    .locals 0

    iput-wide p1, p0, Lcom/dchoc/idead/player/NeighborGift;->mCountdown:J

    return-void
.end method

.method public setStatus(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/idead/player/NeighborGift;->mStatus:I

    return-void
.end method
