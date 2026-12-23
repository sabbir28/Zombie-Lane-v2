.class public Lcom/dchoc/idead/tracking/TrackingEvents;
.super Ljava/lang/Object;


# static fields
.field private static final ACTIONS:[Ljava/lang/String;

.field public static final EVENT_ACCEPT:I = 0x1e

.field public static final EVENT_APP_INSTALLED:I = 0x0

.field public static final EVENT_ATTACK_ZOMBIE:I = 0x15

.field public static final EVENT_BUILD_OBJECT:I = 0x19

.field public static final EVENT_BUY:I = 0xf

.field public static final EVENT_BUY_MISSION_STEP:I = 0xc

.field public static final EVENT_CANCELLED:I = 0x4

.field public static final EVENT_CLEAR_OBJECT:I = 0x18

.field public static final EVENT_CLOSED:I = 0x10

.field public static final EVENT_COMPLETED:I = 0x8

.field public static final EVENT_CONFIRMED:I = 0x3

.field public static final EVENT_DECLINE:I = 0x1f

.field public static final EVENT_DEFAULT:I = 0x1d

.field public static final EVENT_ERROR:I = 0xa

.field public static final EVENT_EXPIRED:I = 0xb

.field public static final EVENT_FENCE_REPAIR:I = 0x17

.field public static final EVENT_FRIEND:I = 0x6

.field public static final EVENT_GET_APPFRIENDS:I = 0x1b

.field public static final EVENT_GET_FRIENDS:I = 0x1a

.field public static final EVENT_HARVEST_CROPS:I = 0x16

.field public static final EVENT_LOADED:I = 0x21

.field public static final EVENT_NONE:I = -0x1

.field public static final EVENT_OBJECTIVE_COMPLETED:I = 0x11

.field public static final EVENT_OPENED:I = 0x9

.field public static final EVENT_POST_TO_FEED:I = 0x1c

.field public static final EVENT_PRESSED:I = 0x12

.field public static final EVENT_SELL_ITEM:I = 0x14

.field public static final EVENT_SENT:I = 0x5

.field public static final EVENT_SESSION_STARTED:I = 0x1

.field public static final EVENT_SHOWN:I = 0xd

.field public static final EVENT_SKIPPED:I = 0xe

.field public static final EVENT_STARTED:I = 0x2

.field public static final EVENT_SWITCH_TAB:I = 0x13

.field public static final EVENT_TUTOR:I = 0x20

.field public static final EVENT_VISIT:I = 0x7

.field private static final GROUPS:[Ljava/lang/String;

.field public static final GROUP_ECONOMY:I = 0x2

.field public static final GROUP_GAME:I = 0x0

.field public static final GROUP_LEVEL:I = 0x1

.field public static final GROUP_SOCIAL:I = 0x3

.field private static final TYPES:[Ljava/lang/String;

.field public static final TYPE_BUTTON:I = 0x14

.field public static final TYPE_CONSUME:I = 0x11

.field public static final TYPE_EARN_GC:I = 0x4

.field public static final TYPE_EARN_PC:I = 0x5

.field public static final TYPE_FEED:I = 0x7

.field public static final TYPE_FRIEND_ACTION:I = 0x18

.field public static final TYPE_GIFT:I = 0x8

.field public static final TYPE_HIRE_FRIEND:I = 0x9

.field public static final TYPE_INSTALLED:I = 0x0

.field public static final TYPE_LEVEL_UP:I = 0x6

.field public static final TYPE_MENU:I = 0xb

.field public static final TYPE_MISSION:I = 0xa

.field public static final TYPE_POPUP:I = 0xf

.field public static final TYPE_PURCHASE_GC:I = 0xe

.field public static final TYPE_PURCHASE_PC:I = 0xd

.field public static final TYPE_SESSION_STARTED:I = 0x1

.field public static final TYPE_SNS_FEED_POST:I = 0x17

.field public static final TYPE_SNS_LOGIN:I = 0x16

.field public static final TYPE_SPEND_ENERGY:I = 0x15

.field public static final TYPE_SPEND_FOOD:I = 0x10

.field public static final TYPE_SPEND_GC:I = 0x2

.field public static final TYPE_SPEND_PC:I = 0x3

.field public static final TYPE_SURVIVAL:I = 0x12

.field public static final TYPE_TUTORIAL:I = 0xc

.field public static final TYPE_VISIT_NEIGHBOR:I = 0x19

.field public static final TYPE_VISIT_TUTOR:I = 0x1a

.field public static final TYPE_WINDOW:I = 0x13


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x4

    const/4 v6, 0x3

    const/4 v5, 0x2

    const/4 v4, 0x1

    const/4 v3, 0x0

    new-array v0, v7, [Ljava/lang/String;

    const-string v1, "Game"

    aput-object v1, v0, v3

    const-string v1, "Level"

    aput-object v1, v0, v4

    const-string v1, "Economy"

    aput-object v1, v0, v5

    const-string v1, "Social"

    aput-object v1, v0, v6

    sput-object v0, Lcom/dchoc/idead/tracking/TrackingEvents;->GROUPS:[Ljava/lang/String;

    const/16 v0, 0x1b

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "App Installed"

    aput-object v1, v0, v3

    const-string v1, "Session Started"

    aput-object v1, v0, v4

    const-string v1, "Spend GC"

    aput-object v1, v0, v5

    const-string v1, "Spend PC"

    aput-object v1, v0, v6

    const-string v1, "Earn GC"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Earn PC"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Level Up"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Feed"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Gift"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Hire Friend"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Mission"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Menu"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Play Tutorial"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Purchase PC"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "Purchase GC"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Pop Up"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "Spend Food"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Consume"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "Survival Tip"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Window"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "Button"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "Spend Energy"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "SNS Login"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "SNS Feed Post"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "Friend Action"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Visit Friend"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "Visit Neighbor"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/tracking/TrackingEvents;->TYPES:[Ljava/lang/String;

    const/16 v0, 0x22

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "Installed"

    aput-object v1, v0, v3

    const-string v1, "OnClient"

    aput-object v1, v0, v4

    const-string v1, "Started"

    aput-object v1, v0, v5

    const-string v1, "Confirmed"

    aput-object v1, v0, v6

    const-string v1, "Cancelled"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "Sent"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Friend"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Visit"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Completed"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Opened"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Error"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Expired"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Buy Mission Step"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Shown"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "Skipped"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Buy"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "Closed"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Objective Completed"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "Pressed"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Switched Tab"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "Sell item"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "Attack Zombie"

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "Harvest Crop"

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "Fence Repair"

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "Clear Object"

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Build Object"

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "Get Friends"

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "Get App Friends"

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "Post to Feed"

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "Default"

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "Accept"

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "Decline"

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "Tutor"

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "Loaded"

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/tracking/TrackingEvents;->ACTIONS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getEventGroup(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/tracking/TrackingEvents;->GROUPS:[Ljava/lang/String;

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static getEventType(I)Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/tracking/TrackingEvents;->TYPES:[Ljava/lang/String;

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static getUserAction(I)Ljava/lang/String;
    .locals 1

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/tracking/TrackingEvents;->ACTIONS:[Ljava/lang/String;

    aget-object v0, v0, p0

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
