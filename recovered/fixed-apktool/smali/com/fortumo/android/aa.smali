.class public final Lcom/fortumo/android/aa;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field private static a:Z

.field private static b:Z

.field private static c:J


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    sput-boolean v0, Lcom/fortumo/android/aa;->a:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/fortumo/android/aa;->b:Z

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/fortumo/android/aa;->c:J

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method protected static a()V
    .locals 1

    sget-boolean v0, Lcom/fortumo/android/aa;->a:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/fortumo/android/d;->b()V

    :cond_0
    return-void
.end method

.method protected static a(Landroid/content/Context;)V
    .locals 1

    sget-boolean v0, Lcom/fortumo/android/aa;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/fortumo/android/aa;->b:Z

    const-string v0, "7.2.330"

    invoke-static {v0}, Lcom/fortumo/android/d;->a(Ljava/lang/String;)V

    const-string v0, "NTG3FSKG5K3L2HKFID9G"

    invoke-static {p0, v0}, Lcom/fortumo/android/d;->a(Landroid/content/Context;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .locals 1

    sget-boolean v0, Lcom/fortumo/android/aa;->a:Z

    if-eqz v0, :cond_0

    new-instance v0, Ljava/util/Hashtable;

    invoke-direct {v0}, Ljava/util/Hashtable;-><init>()V

    invoke-static {p0, v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    return-void
.end method

.method public static a(Ljava/lang/String;Ljava/util/Map;)V
    .locals 5

    sget-boolean v0, Lcom/fortumo/android/aa;->a:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/fortumo/android/aa;->b:Z

    if-eqz v0, :cond_0

    const-string v0, "Fetching started"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/fortumo/android/aa;->c:J

    :goto_0
    const-string/jumbo v0, "version"

    const-string v1, "7.2.330"

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_2

    invoke-static {p0, p1}, Lcom/fortumo/android/d;->a(Ljava/lang/String;Ljava/util/Map;)V

    :cond_0
    :goto_1
    return-void

    :cond_1
    const-string v0, "performed at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/fortumo/android/aa;->c:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x2710

    div-long/2addr v1, v3

    const-wide/16 v3, 0xa

    mul-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/fortumo/android/d;->b(Ljava/lang/String;)V

    goto :goto_1
.end method

.method protected static a(Z)V
    .locals 0

    sput-boolean p0, Lcom/fortumo/android/aa;->a:Z

    return-void
.end method

.method protected static b()V
    .locals 1

    sget-boolean v0, Lcom/fortumo/android/aa;->a:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/fortumo/android/d;->a()V

    :cond_0
    return-void
.end method

.method protected static b(Landroid/content/Context;)V
    .locals 2

    sget-boolean v0, Lcom/fortumo/android/aa;->a:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/fortumo/android/aa;->b:Z

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/fortumo/android/ab;

    invoke-direct {v1, p0}, Lcom/fortumo/android/ab;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_0
    return-void
.end method
