.class public Ljavax/microedition/sensor/AccelerometerChannelInfo;
.super Ljava/lang/Object;

# interfaces
.implements Ljavax/microedition/sensor/ChannelInfo;


# instance fields
.field private mRange:[Ljavax/microedition/sensor/MeasurementRange;

.field private name:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .locals 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljavax/microedition/sensor/AccelerometerChannelInfo;->name:Ljava/lang/String;

    const/4 v0, 0x1

    new-array v0, v0, [Ljavax/microedition/sensor/MeasurementRange;

    iput-object v0, p0, Ljavax/microedition/sensor/AccelerometerChannelInfo;->mRange:[Ljavax/microedition/sensor/MeasurementRange;

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerChannelInfo;->mRange:[Ljavax/microedition/sensor/MeasurementRange;

    const/4 v1, 0x0

    new-instance v2, Ljavax/microedition/sensor/MeasurementRange;

    invoke-direct {v2}, Ljavax/microedition/sensor/MeasurementRange;-><init>()V

    aput-object v2, v0, v1

    return-void
.end method


# virtual methods
.method public getAccuracy()F
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getDataType()I
    .locals 1

    const/4 v0, 0x2

    return v0
.end method

.method public getMeasurementRanges()[Ljavax/microedition/sensor/MeasurementRange;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerChannelInfo;->mRange:[Ljavax/microedition/sensor/MeasurementRange;

    return-object v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Ljavax/microedition/sensor/AccelerometerChannelInfo;->name:Ljava/lang/String;

    return-object v0
.end method

.method public getScale()I
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public getUnit()Ljavax/microedition/sensor/Unit;
    .locals 2

    new-instance v0, Ljava/lang/RuntimeException;

    const-string/jumbo v1, "unsupported method"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
