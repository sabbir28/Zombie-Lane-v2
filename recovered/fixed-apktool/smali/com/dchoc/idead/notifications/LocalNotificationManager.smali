.class public Lcom/dchoc/idead/notifications/LocalNotificationManager;
.super Ljava/lang/Object;


# static fields
.field public static final INITIAL_NOTIFICATION_CAPACITY:I = 0xa

.field public static TOTAL_NOTIFICATIONS:I

.field private static smDeviceToken:Ljava/lang/String;

.field private static smNotifications:Ljava/util/Vector;

.field private static smUpdateDeviceToken:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x8

    sput v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->TOTAL_NOTIFICATIONS:I

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static add(ILjava/lang/String;J)V
    .locals 6

    new-instance v0, Lcom/dchoc/idead/notifications/LocalNotification;

    invoke-direct {v0, p0, p2, p3}, Lcom/dchoc/idead/notifications/LocalNotification;-><init>(IJ)V

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/notifications/LocalNotification;->setDescription(Ljava/lang/String;)V

    sget-object v1, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    invoke-virtual {v1, v0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v1

    sub-long v1, p2, v1

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v4, 0xe

    long-to-int v1, v1

    invoke-virtual {v3, v4, v1}, Ljava/util/Calendar;->add(II)V

    new-instance v1, Landroid/content/Intent;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    const-class v4, Lcom/dchoc/idead/notifications/LocalNotificationReceiver;

    invoke-direct {v1, v2, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "ID"

    invoke-virtual {v1, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "Title"

    const-string v4, "Zombie Lane"

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "Description"

    invoke-virtual {v0}, Lcom/dchoc/idead/notifications/LocalNotification;->getDescription()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-virtual {v0}, Lcom/dchoc/idead/notifications/LocalNotification;->getID()I

    move-result v0

    const v4, 0x8000002

    invoke-static {v2, v0, v1, v4}, Lcom/dchoc/compat/Compat;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v2, "alarm"

    invoke-virtual {v0, v2}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/4 v2, 0x0

    invoke-virtual {v3}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    return-void
.end method

.method public static init()V
    .locals 2

    new-instance v0, Ljava/util/Vector;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Ljava/util/Vector;-><init>(I)V

    sput-object v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smUpdateDeviceToken:Z

    invoke-static {}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->removeAll()V

    return-void
.end method

.method public static isTriggereable(I)Z
    .locals 3

    const/4 v2, 0x0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/notifications/LocalNotification;

    invoke-virtual {v0}, Lcom/dchoc/idead/notifications/LocalNotification;->getID()I

    move-result v0

    if-ne v0, p0, :cond_0

    :goto_1
    return v2

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_1
.end method

.method public static isTriggereable(IJJ)Z
    .locals 5

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    cmp-long v0, p1, v0

    if-gez v0, :cond_1

    :cond_0
    :goto_0
    return v2

    :cond_1
    move v1, v2

    :goto_1
    sget-object v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    sget-object v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/notifications/LocalNotification;

    invoke-virtual {v0}, Lcom/dchoc/idead/notifications/LocalNotification;->getID()I

    move-result v3

    if-ne v3, p0, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/notifications/LocalNotification;->getActivationTime()J

    move-result-wide v3

    sub-long/2addr v3, p1

    invoke-static {v3, v4}, Ljava/lang/Math;->abs(J)J

    move-result-wide v3

    cmp-long v0, v3, p3

    if-ltz v0, :cond_0

    :cond_2
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    const/4 v2, 0x1

    goto :goto_0
.end method

.method public static logicUpdate(I)I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static registeredForNotifications(Ljava/lang/String;)V
    .locals 1

    sput-object p0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smDeviceToken:Ljava/lang/String;

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smUpdateDeviceToken:Z

    return-void
.end method

.method public static removeAll()V
    .locals 5

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->cancelAll()V

    new-instance v2, Landroid/content/Intent;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-class v1, Lcom/dchoc/idead/notifications/LocalNotificationReceiver;

    invoke-direct {v2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "alarm"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    const/4 v1, 0x0

    :goto_0
    sget v3, Lcom/dchoc/idead/notifications/LocalNotificationManager;->TOTAL_NOTIFICATIONS:I

    if-ge v1, v3, :cond_0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    const v4, 0x8000002

    invoke-static {v3, v1, v2, v4}, Lcom/dchoc/compat/Compat;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/idead/notifications/LocalNotificationManager;->smNotifications:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    return-void
.end method
