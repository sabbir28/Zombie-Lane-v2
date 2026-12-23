.class public Ljavax/microedition/sensor/AccelerometerConnection;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/sensor/SensorConnection;
.implements Landroid/hardware/SensorListener;
.implements Ljavax/microedition/io/Connection;


# static fields
.field private static JSR256_MAX_CHANNEL_VALUE:I

.field private static androidSensorManager:Landroid/hardware/SensorManager;


# instance fields
.field private aBufferSize:I

.field private aDataListener:Ljavax/microedition/sensor/DataListener;

.field private dataSet:[Ljavax/microedition/sensor/Data;

.field private sensorInfo:Ljavax/microedition/sensor/SensorInfo;

.field state:I

.field private xCartesianValue:[D

.field private yCartesianValue:[D

.field private zCartesianValue:[D


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0x3e8

    sput v0, Ljavax/microedition/sensor/AccelerometerConnection;->JSR256_MAX_CHANNEL_VALUE:I

    return-void
.end method

.method public constructor <init>()V
    .locals 7

    const/4 v6, 0x2

    const/4 v5, 0x0

    const/4 v4, 0x1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-array v0, v4, [D

    iput-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->xCartesianValue:[D

    new-array v0, v4, [D

    iput-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->yCartesianValue:[D

    new-array v0, v4, [D

    iput-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->zCartesianValue:[D

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string/jumbo v1, "sensor"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/SensorManager;

    sput-object v0, Ljavax/microedition/sensor/AccelerometerConnection;->androidSensorManager:Landroid/hardware/SensorManager;

    new-instance v0, Ljavax/microedition/sensor/AccelerometerInfo;

    invoke-direct {v0}, Ljavax/microedition/sensor/AccelerometerInfo;-><init>()V

    iput-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->sensorInfo:Ljavax/microedition/sensor/SensorInfo;

    new-instance v0, Ljavax/microedition/sensor/AccelerometerData;

    iget-object v1, p0, Ljavax/microedition/sensor/AccelerometerConnection;->sensorInfo:Ljavax/microedition/sensor/SensorInfo;

    invoke-interface {v1}, Ljavax/microedition/sensor/SensorInfo;->getChannelInfos()[Ljavax/microedition/sensor/ChannelInfo;

    move-result-object v1

    aget-object v1, v1, v5

    invoke-direct {v0, v1}, Ljavax/microedition/sensor/AccelerometerData;-><init>(Ljavax/microedition/sensor/ChannelInfo;)V

    new-instance v1, Ljavax/microedition/sensor/AccelerometerData;

    iget-object v2, p0, Ljavax/microedition/sensor/AccelerometerConnection;->sensorInfo:Ljavax/microedition/sensor/SensorInfo;

    invoke-interface {v2}, Ljavax/microedition/sensor/SensorInfo;->getChannelInfos()[Ljavax/microedition/sensor/ChannelInfo;

    move-result-object v2

    aget-object v2, v2, v4

    invoke-direct {v1, v2}, Ljavax/microedition/sensor/AccelerometerData;-><init>(Ljavax/microedition/sensor/ChannelInfo;)V

    new-instance v2, Ljavax/microedition/sensor/AccelerometerData;

    iget-object v3, p0, Ljavax/microedition/sensor/AccelerometerConnection;->sensorInfo:Ljavax/microedition/sensor/SensorInfo;

    invoke-interface {v3}, Ljavax/microedition/sensor/SensorInfo;->getChannelInfos()[Ljavax/microedition/sensor/ChannelInfo;

    move-result-object v3

    aget-object v3, v3, v6

    invoke-direct {v2, v3}, Ljavax/microedition/sensor/AccelerometerData;-><init>(Ljavax/microedition/sensor/ChannelInfo;)V

    const/4 v3, 0x3

    new-array v3, v3, [Ljavax/microedition/sensor/Data;

    aput-object v0, v3, v5

    aput-object v1, v3, v4

    aput-object v2, v3, v6

    iput-object v3, p0, Ljavax/microedition/sensor/AccelerometerConnection;->dataSet:[Ljavax/microedition/sensor/Data;

    iput v4, p0, Ljavax/microedition/sensor/AccelerometerConnection;->state:I

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ljavax/microedition/sensor/AccelerometerConnection;->androidSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorListener;)V

    const/4 v0, 0x4

    iput v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->state:I

    return-void
.end method

.method public getChannel(Ljavax/microedition/sensor/ChannelInfo;)Ljavax/microedition/sensor/Channel;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getData(I)[Ljavax/microedition/sensor/Data;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getData(IJZZZ)[Ljavax/microedition/sensor/Data;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDataListener()Ljavax/microedition/sensor/DataListener;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->aDataListener:Ljavax/microedition/sensor/DataListener;

    return-object v0
.end method

.method public getSensorInfo()Ljavax/microedition/sensor/SensorInfo;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->sensorInfo:Ljavax/microedition/sensor/SensorInfo;

    return-object v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->state:I

    return v0
.end method

.method public onAccuracyChanged(II)V
    .locals 0

    return-void
.end method

.method public onSensorChanged(I[F)V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, 0x2

    const v4, 0x411ce80a

    const/4 v3, 0x0

    if-ne p1, v5, :cond_0

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->aDataListener:Ljavax/microedition/sensor/DataListener;

    if-eqz v0, :cond_0

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->xCartesianValue:[D

    aget v1, p2, v3

    sget v2, Ljavax/microedition/sensor/AccelerometerConnection;->JSR256_MAX_CHANNEL_VALUE:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    neg-float v1, v1

    float-to-double v1, v1

    aput-wide v1, v0, v3

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->yCartesianValue:[D

    aget v1, p2, v6

    sget v2, Ljavax/microedition/sensor/AccelerometerConnection;->JSR256_MAX_CHANNEL_VALUE:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    neg-float v1, v1

    float-to-double v1, v1

    aput-wide v1, v0, v3

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->zCartesianValue:[D

    aget v1, p2, v5

    sget v2, Ljavax/microedition/sensor/AccelerometerConnection;->JSR256_MAX_CHANNEL_VALUE:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    div-float/2addr v1, v4

    neg-float v1, v1

    float-to-double v1, v1

    aput-wide v1, v0, v3

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->dataSet:[Ljavax/microedition/sensor/Data;

    aget-object v0, v0, v3

    iget-object v1, p0, Ljavax/microedition/sensor/AccelerometerConnection;->xCartesianValue:[D

    invoke-interface {v0, v1}, Ljavax/microedition/sensor/Data;->setData([D)V

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->dataSet:[Ljavax/microedition/sensor/Data;

    aget-object v0, v0, v6

    iget-object v1, p0, Ljavax/microedition/sensor/AccelerometerConnection;->yCartesianValue:[D

    invoke-interface {v0, v1}, Ljavax/microedition/sensor/Data;->setData([D)V

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->dataSet:[Ljavax/microedition/sensor/Data;

    aget-object v0, v0, v5

    iget-object v1, p0, Ljavax/microedition/sensor/AccelerometerConnection;->zCartesianValue:[D

    invoke-interface {v0, v1}, Ljavax/microedition/sensor/Data;->setData([D)V

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->aDataListener:Ljavax/microedition/sensor/DataListener;

    iget-object v1, p0, Ljavax/microedition/sensor/AccelerometerConnection;->dataSet:[Ljavax/microedition/sensor/Data;

    invoke-interface {v0, p0, v1, v3}, Ljavax/microedition/sensor/DataListener;->dataReceived(Ljavax/microedition/sensor/SensorConnection;[Ljavax/microedition/sensor/Data;Z)V

    :cond_0
    return-void
.end method

.method public removeDataListener()V
    .locals 2

    iget v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->state:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    sget-object v0, Ljavax/microedition/sensor/AccelerometerConnection;->androidSensorManager:Landroid/hardware/SensorManager;

    invoke-virtual {v0, p0}, Landroid/hardware/SensorManager;->unregisterListener(Landroid/hardware/SensorListener;)V

    const/4 v0, 0x1

    iput v0, p0, Ljavax/microedition/sensor/AccelerometerConnection;->state:I

    :cond_0
    return-void
.end method

.method public setDataListener(Ljavax/microedition/sensor/DataListener;I)V
    .locals 3

    const/4 v2, 0x2

    iput-object p1, p0, Ljavax/microedition/sensor/AccelerometerConnection;->aDataListener:Ljavax/microedition/sensor/DataListener;

    iput p2, p0, Ljavax/microedition/sensor/AccelerometerConnection;->aBufferSize:I

    sget-object v0, Ljavax/microedition/sensor/AccelerometerConnection;->androidSensorManager:Landroid/hardware/SensorManager;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v2, v1}, Landroid/hardware/SensorManager;->registerListener(Landroid/hardware/SensorListener;II)Z

    iput v2, p0, Ljavax/microedition/sensor/AccelerometerConnection;->state:I

    return-void
.end method

.method public setDataListener(Ljavax/microedition/sensor/DataListener;IJZZZ)V
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
