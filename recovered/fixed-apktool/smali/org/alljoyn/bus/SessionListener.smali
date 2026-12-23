.class public Lorg/alljoyn/bus/SessionListener;
.super Ljava/lang/Object;
.source "SessionListener.java"


# instance fields
.field private handle:J


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lorg/alljoyn/bus/SessionListener;->handle:J

    invoke-direct {p0}, Lorg/alljoyn/bus/SessionListener;->create()V

    return-void
.end method

.method private native create()V
.end method

.method private native destroy()V
.end method


# virtual methods
.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    :try_start_0
    invoke-direct {p0}, Lorg/alljoyn/bus/SessionListener;->destroy()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    throw v0
.end method

.method public sessionLost(I)V
    .locals 0

    return-void
.end method

.method public sessionMemberAdded(ILjava/lang/String;)V
    .locals 0

    return-void
.end method

.method public sessionMemberRemoved(ILjava/lang/String;)V
    .locals 0

    return-void
.end method
