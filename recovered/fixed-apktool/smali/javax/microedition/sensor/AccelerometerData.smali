.class public Ljavax/microedition/sensor/AccelerometerData;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/sensor/Data;


# instance fields
.field channelInfo:Ljavax/microedition/sensor/ChannelInfo;

.field private dataSet:[D

.field private dataSetInt:[I


# direct methods
.method public constructor <init>(Ljavax/microedition/sensor/ChannelInfo;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljavax/microedition/sensor/AccelerometerData;->channelInfo:Ljavax/microedition/sensor/ChannelInfo;

    const/4 v0, 0x1

    new-array v0, v0, [I

    iput-object v0, p0, Ljavax/microedition/sensor/AccelerometerData;->dataSetInt:[I

    return-void
.end method


# virtual methods
.method public getChannelInfo()Ljavax/microedition/sensor/ChannelInfo;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerData;->channelInfo:Ljavax/microedition/sensor/ChannelInfo;

    return-object v0
.end method

.method public getDoubleValues()[D
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getIntValues()[I
    .locals 1

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerData;->dataSetInt:[I

    return-object v0
.end method

.method public getObjectValues()[Ljava/lang/Object;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getTimestamp(I)J
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUncertainty(I)F
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isValid(I)Z
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public setData([D)V
    .locals 4

    const/4 v3, 0x0

    iput-object p1, p0, Ljavax/microedition/sensor/AccelerometerData;->dataSet:[D

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerData;->dataSetInt:[I

    aget-wide v1, p1, v3

    double-to-int v1, v1

    aput v1, v0, v3

    return-void
.end method
