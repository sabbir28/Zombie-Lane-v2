.class public Lcom/dchoc/idead/Timing;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getCoundownLeft(J)J
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    sub-long v0, p0, v0

    return-wide v0
.end method

.method public static getTimestamp()J
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getTimestampDelta(J)J
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v0

    sub-long/2addr v0, p0

    return-wide v0
.end method
