.class public Lcom/dchoc/idead/Time;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static fromDays(J)J
    .locals 2

    const-wide/32 v0, 0x5265c00

    mul-long/2addr v0, p0

    return-wide v0
.end method

.method public static fromHours(I)J
    .locals 4

    int-to-long v0, p0

    const-wide/32 v2, 0x36ee80

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method public static fromMinutes(J)J
    .locals 2

    const-wide/32 v0, 0xea60

    mul-long/2addr v0, p0

    return-wide v0
.end method

.method public static fromSeconds(J)J
    .locals 2

    const-wide/16 v0, 0x3e8

    mul-long/2addr v0, p0

    return-wide v0
.end method

.method public static getCoundownLeft(J)J
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/Time;->getTimestamp()J

    move-result-wide v0

    sub-long v0, p0, v0

    return-wide v0
.end method

.method public static getDate(J)J
    .locals 2

    const-wide/32 v0, 0x5265c00

    div-long v0, p0, v0

    return-wide v0
.end method

.method public static getDateTime(J)J
    .locals 4

    const-wide/32 v2, 0x5265c00

    div-long v0, p0, v2

    mul-long/2addr v0, v2

    sub-long v0, p0, v0

    return-wide v0
.end method

.method public static getTimeZone()J
    .locals 2

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/TimeZone;->getRawOffset()I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method public static getTimestamp()J
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public static getTimestampAfter(J)J
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/Time;->getTimestamp()J

    move-result-wide v0

    add-long/2addr v0, p0

    return-wide v0
.end method

.method public static getTimestampDelta(J)J
    .locals 2

    invoke-static {}, Lcom/dchoc/idead/Time;->getTimestamp()J

    move-result-wide v0

    sub-long/2addr v0, p0

    return-wide v0
.end method

.method public static toDays(J)J
    .locals 2

    const-wide/32 v0, 0x5265c00

    div-long v0, p0, v0

    return-wide v0
.end method

.method public static toHours(J)J
    .locals 2

    const-wide/32 v0, 0x36ee80

    div-long v0, p0, v0

    return-wide v0
.end method

.method public static toMinutes(J)J
    .locals 2

    const-wide/32 v0, 0xea60

    div-long v0, p0, v0

    return-wide v0
.end method

.method public static toSeconds(J)J
    .locals 2

    const-wide/16 v0, 0x3e8

    div-long v0, p0, v0

    return-wide v0
.end method
