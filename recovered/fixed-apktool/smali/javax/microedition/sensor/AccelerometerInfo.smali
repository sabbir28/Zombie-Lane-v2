.class public Ljavax/microedition/sensor/AccelerometerInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/sensor/SensorInfo;


# static fields
.field public static ACCELEROMETER_URL:Ljava/lang/String;

.field private static accChannelInfos:[Ljavax/microedition/sensor/AccelerometerChannelInfo;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string/jumbo v0, "sensor:android_accelerometer"

    sput-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->ACCELEROMETER_URL:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    new-array v0, v0, [Ljavax/microedition/sensor/AccelerometerChannelInfo;

    sput-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->accChannelInfos:[Ljavax/microedition/sensor/AccelerometerChannelInfo;

    sget-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->accChannelInfos:[Ljavax/microedition/sensor/AccelerometerChannelInfo;

    const/4 v1, 0x0

    new-instance v2, Ljavax/microedition/sensor/AccelerometerChannelInfo;

    const-string/jumbo v3, "x"

    invoke-direct {v2, v3}, Ljavax/microedition/sensor/AccelerometerChannelInfo;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    sget-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->accChannelInfos:[Ljavax/microedition/sensor/AccelerometerChannelInfo;

    const/4 v1, 0x1

    new-instance v2, Ljavax/microedition/sensor/AccelerometerChannelInfo;

    const-string/jumbo v3, "y"

    invoke-direct {v2, v3}, Ljavax/microedition/sensor/AccelerometerChannelInfo;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    sget-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->accChannelInfos:[Ljavax/microedition/sensor/AccelerometerChannelInfo;

    const/4 v1, 0x2

    new-instance v2, Ljavax/microedition/sensor/AccelerometerChannelInfo;

    const-string/jumbo v3, "z"

    invoke-direct {v2, v3}, Ljavax/microedition/sensor/AccelerometerChannelInfo;-><init>(Ljava/lang/String;)V

    aput-object v2, v0, v1

    return-void
.end method


# virtual methods
.method public getChannelInfos()[Ljavax/microedition/sensor/ChannelInfo;
    .locals 1

    sget-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->accChannelInfos:[Ljavax/microedition/sensor/AccelerometerChannelInfo;

    return-object v0
.end method

.method public getConnectionType()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public getContextType()Ljava/lang/String;
    .locals 1

    sget-object v0, Ljavax/microedition/sensor/SensorManager;->CONTEXT_ACCELERATION:Ljava/lang/String;

    return-object v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    const-string v0, "Description is not available."

    return-object v0
.end method

.method public getMaxBufferSize()I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getModel()Ljava/lang/String;
    .locals 1

    const-string v0, "android_accelerometer"

    return-object v0
.end method

.method public getProperty(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getPropertyNames()[Ljava/lang/String;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getQuantity()Ljava/lang/String;
    .locals 1

    sget-object v0, Ljavax/microedition/sensor/SensorManager;->CONTEXT_ACCELERATION:Ljava/lang/String;

    return-object v0
.end method

.method public getUrl()Ljava/lang/String;
    .locals 1

    sget-object v0, Ljavax/microedition/sensor/AccelerometerInfo;->ACCELEROMETER_URL:Ljava/lang/String;

    return-object v0
.end method

.method public isAvailabilityPushSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public isAvailable()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isConditionPushSupported()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
