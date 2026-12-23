.class public Lcom/fortumo/android/StatusUpdateService;
.super Landroid/app/IntentService;
.source "SourceFile"


# static fields
.field private static final a:[J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x18

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/fortumo/android/StatusUpdateService;->a:[J

    return-void

    :array_0
    .array-data 8
        0xea60
        0xea60
        0xea60
        0xea60
        0xea60
        0xea60
        0x2bf20
        0x2bf20
        0x2bf20
        0x927c0
        0x927c0
        0x927c0
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
        0xa4cb80
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    const-string v0, "com.fortumo.android.StatusUpdateService"

    invoke-direct {p0, v0}, Landroid/app/IntentService;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/fortumo/android/StatusUpdateService;->a(Landroid/content/Context;I)V

    return-void
.end method

.method private static a(Landroid/content/Context;I)V
    .locals 5

    const/4 v4, 0x0

    if-ltz p1, :cond_0

    sget-object v0, Lcom/fortumo/android/StatusUpdateService;->a:[J

    array-length v0, v0

    if-lt p1, v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-object v2, Lcom/fortumo/android/StatusUpdateService;->a:[J

    aget-wide v2, v2, p1

    add-long v1, v0, v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "StatusUpdateService : billing status check scheduled to "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    new-instance v3, Ljava/sql/Time;

    invoke-direct {v3, v1, v2}, Ljava/sql/Time;-><init>(J)V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/eo;->a(Ljava/lang/String;)I

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-class v3, Lcom/fortumo/android/StatusUpdateService;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v3, "counter"

    invoke-virtual {v0, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/high16 v3, 0x8000000

    invoke-static {p0, v4, v0, v3}, Lcom/dchoc/compat/Compat;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v3

    const-string v0, "alarm"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AlarmManager;

    invoke-virtual {v0, v4, v1, v2, v3}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    goto :goto_0
.end method


# virtual methods
.method protected onHandleIntent(Landroid/content/Intent;)V
    .locals 13

    const/4 v2, 0x0

    const/4 v1, 0x1

    invoke-static {p0}, Lcom/fortumo/android/Fortumo;->isPaymentBroadcastEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Broadcast is disabled, there is no sense, to countinue."

    invoke-static {v0}, Lcom/fortumo/android/eo;->c(Ljava/lang/String;)I

    :cond_0
    :goto_0
    return-void

    :cond_1
    const-string v0, "counter"

    const v3, 0x7fffffff

    invoke-virtual {p1, v0, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "counter = "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    new-instance v6, Lcom/fortumo/android/dn;

    invoke-direct {v6, p0}, Lcom/fortumo/android/dn;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6}, Lcom/fortumo/android/dn;->a()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lcom/fortumo/android/StatusUpdateService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/bw;->a()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v7

    invoke-virtual {v6}, Lcom/fortumo/android/dn;->g()[Lcom/fortumo/android/df;

    move-result-object v8

    array-length v9, v8

    move v4, v2

    :goto_1
    if-ge v4, v9, :cond_7

    aget-object v10, v8, v4

    invoke-virtual {v10}, Lcom/fortumo/android/df;->f()I

    move-result v0

    if-ne v0, v1, :cond_4

    :try_start_0
    new-instance v0, Lcom/fortumo/android/eb;

    invoke-direct {v0, p0, v7}, Lcom/fortumo/android/eb;-><init>(Landroid/content/Context;Landroid/database/sqlite/SQLiteDatabase;)V

    invoke-virtual {v0}, Lcom/fortumo/android/eb;->a()V

    const/4 v3, 0x0

    const/4 v11, 0x1

    const/4 v12, 0x1

    invoke-virtual {v0, v10, v3, v11, v12}, Lcom/fortumo/android/eb;->a(Lcom/fortumo/android/df;Lcom/fortumo/android/ec;ZI)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_2
    invoke-virtual {v10}, Lcom/fortumo/android/df;->f()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_5

    move v0, v1

    :goto_3
    invoke-virtual {v10}, Lcom/fortumo/android/df;->f()I

    move-result v3

    const/4 v11, 0x3

    if-ne v3, v11, :cond_6

    move v3, v1

    :goto_4
    if-nez v0, :cond_2

    if-eqz v3, :cond_3

    :cond_2
    invoke-virtual {v10, v7}, Lcom/fortumo/android/df;->b(Landroid/database/sqlite/SQLiteDatabase;)Z

    invoke-virtual {v10, p0}, Lcom/fortumo/android/df;->a(Landroid/content/Context;)V

    :cond_3
    add-int/lit8 v0, v4, 0x1

    move v4, v0

    goto :goto_1

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Payment "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v10}, Lcom/fortumo/android/df;->n()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " is already in final state."

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    goto :goto_2

    :cond_5
    move v0, v2

    goto :goto_3

    :cond_6
    move v3, v2

    goto :goto_4

    :cond_7
    invoke-virtual {p0}, Lcom/fortumo/android/StatusUpdateService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/fortumo/android/bw;->a(Landroid/content/Context;)Lcom/fortumo/android/bw;

    move-result-object v0

    invoke-virtual {v0}, Lcom/fortumo/android/bw;->b()V

    invoke-virtual {v6}, Lcom/fortumo/android/dn;->h()V

    invoke-virtual {v6}, Lcom/fortumo/android/dn;->a()I

    move-result v0

    if-lez v0, :cond_0

    add-int/lit8 v0, v5, 0x1

    invoke-static {p0, v0}, Lcom/fortumo/android/StatusUpdateService;->a(Landroid/content/Context;I)V

    goto/16 :goto_0

    :catch_0
    move-exception v0

    goto :goto_2
.end method
