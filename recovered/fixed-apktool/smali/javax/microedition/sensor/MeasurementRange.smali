.class public Ljavax/microedition/sensor/MeasurementRange;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getLargestValue()D
    .locals 2

    const-wide v0, 0x408f400000000000L    # 1000.0

    return-wide v0
.end method

.method public getResolution()D
    .locals 2

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public getSmallestValue()D
    .locals 2

    const-wide v0, -0x3f70c00000000000L    # -1000.0

    return-wide v0
.end method
