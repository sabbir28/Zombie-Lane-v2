.class public Lorg/alljoyn/bus/BusListener;
.super Ljava/lang/Object;
.source "BusListener.java"


# instance fields
.field private handle:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/alljoyn/bus/BusListener;->handle:J

    invoke-direct {p0}, Lorg/alljoyn/bus/BusListener;->create()V

    return-void
.end method

.method private native create()V
.end method

.method private native destroy()V
.end method


# virtual methods
.method public busStopping()V
    .locals 0

    return-void
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    invoke-direct {p0}, Lorg/alljoyn/bus/BusListener;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method

.method public foundAdvertisedName(Ljava/lang/String;SLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public lostAdvertisedName(Ljava/lang/String;SLjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public nameOwnerChanged(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    return-void
.end method
